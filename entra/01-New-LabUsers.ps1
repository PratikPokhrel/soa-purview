<#
.SYNOPSIS
  Creates or updates the Meridian Partners lab users in Entra ID from users.csv.

.DESCRIPTION
  - Cloud-only users with department, job title, employeeType, hire/leave dates,
    usage location AU (needed before any licence can be assigned) and manager.
  - extensionAttribute1 = Information Barrier segment, extensionAttribute2 = security
    clearance (Baseline/NV1) for government-engagement staff. Both are used by dynamic
    groups, Information Barriers and Purview adaptive scopes.
  - Creates 2 break-glass accounts (unlicensed, no employeeType, so they stay out of all
    dynamic groups).
  - Safe to re-run: existing users are updated, not duplicated.
  - Run with -WhatIf first to preview.

.EXAMPLE
  .\01-New-LabUsers.ps1 -Domain contoso.onmicrosoft.com -WhatIf
  .\01-New-LabUsers.ps1 -Domain contoso.onmicrosoft.com
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)][string]$Domain,
    [string]$CsvPath = (Join-Path $PSScriptRoot 'users.csv'),
    [string]$CompanyName = 'Meridian Partners Australia',
    [string]$PasswordFile = (Join-Path $PSScriptRoot 'out\initial-passwords.csv')
)

$ErrorActionPreference = 'Stop'

# Modules: Install-Module Microsoft.Graph.Users, Microsoft.Graph.Groups -Scope CurrentUser
Import-Module Microsoft.Graph.Users
Connect-MgGraph -Scopes 'User.ReadWrite.All','User-LifeCycleInfo.ReadWrite.All','Directory.ReadWrite.All' -NoWelcome

function New-LabPassword {
    $chars = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789!@#$%*-_'.ToCharArray()
    $bytes = New-Object byte[] 20
    [System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
    -join ($bytes | ForEach-Object { $chars[$_ % $chars.Length] })
}

function Get-LabUser([string]$Upn) {
    Get-MgUser -Filter "userPrincipalName eq '$($Upn -replace "'","''")'" -ErrorAction SilentlyContinue
}

$rows      = Import-Csv $CsvPath
$passwords = New-Object System.Collections.Generic.List[object]

# ---------- Pass 1: create / update users ----------
foreach ($r in $rows) {
    $upn = "$($r.Alias)@$Domain"
    $body = @{
        displayName      = "$($r.GivenName) $($r.Surname)"
        givenName        = $r.GivenName
        surname          = $r.Surname
        jobTitle         = $r.JobTitle
        department       = $r.Department
        employeeType     = $r.EmployeeType
        companyName      = $CompanyName
        officeLocation   = $r.City
        city             = $r.City
        state            = $r.State
        country          = 'Australia'
        usageLocation    = 'AU'
        employeeHireDate = ([datetime]$r.HireDate).ToString('yyyy-MM-ddT00:00:00Z')
    }

    $existing = Get-LabUser $upn
    if ($existing) {
        if ($PSCmdlet.ShouldProcess($upn, 'Update user')) {
            Update-MgUser -UserId $existing.Id -BodyParameter $body
        }
        $id = $existing.Id
    }
    else {
        $pw = New-LabPassword
        $body.userPrincipalName = $upn
        $body.mailNickname      = ($r.Alias -replace '[^a-zA-Z0-9]', '')
        $body.accountEnabled    = $true
        $body.passwordProfile   = @{ password = $pw; forceChangePasswordNextSignIn = $true }
        if ($PSCmdlet.ShouldProcess($upn, 'Create user')) {
            $id = (New-MgUser -BodyParameter $body).Id
            $passwords.Add([pscustomobject]@{ UserPrincipalName = $upn; InitialPassword = $pw })
        }
    }
    if (-not $id) { continue }   # -WhatIf on a new user

    # Extension attributes (writable via Graph for cloud-only users; surface in Exchange as CustomAttribute1/2)
    if ($PSCmdlet.ShouldProcess($upn, "Set extensionAttribute1='$($r.IBSegment)', extensionAttribute2='$($r.Clearance)'")) {
        # extensionAttribute3 mirrors employeeType, because dynamic group rules can't filter on employeeType
        $ext = @{ extensionAttribute1 = $r.IBSegment
                  extensionAttribute2 = $(if ($r.Clearance) { $r.Clearance } else { $null })
                  extensionAttribute3 = $r.EmployeeType }
        Update-MgUser -UserId $id -BodyParameter @{ onPremisesExtensionAttributes = $ext }
    }

    # Leave date for casuals/contractors (used later by Lifecycle Workflows and the IRM departing-user policy)
    if ($r.LeaveDate -and $PSCmdlet.ShouldProcess($upn, "Set employeeLeaveDateTime $($r.LeaveDate)")) {
        try {
            Update-MgUser -UserId $id -BodyParameter @{ employeeLeaveDateTime = ([datetime]$r.LeaveDate).ToString('yyyy-MM-ddT00:00:00Z') }
        } catch { Write-Warning "$upn - could not set leave date (needs User-LifeCycleInfo.ReadWrite.All + Entra ID Governance): $($_.Exception.Message)" }
    }
}

# ---------- Pass 2: managers ----------
foreach ($r in $rows | Where-Object ManagerAlias) {
    $u = Get-LabUser "$($r.Alias)@$Domain"
    $m = Get-LabUser "$($r.ManagerAlias)@$Domain"
    if ($u -and $m -and $PSCmdlet.ShouldProcess($u.UserPrincipalName, "Set manager $($m.UserPrincipalName)")) {
        Set-MgUserManagerByRef -UserId $u.Id -BodyParameter @{ '@odata.id' = "https://graph.microsoft.com/v1.0/users/$($m.Id)" }
    }
}

# ---------- Break-glass accounts ----------
foreach ($bg in 'breakglass01','breakglass02') {
    $upn = "$bg@$Domain"
    if (Get-LabUser $upn) { continue }
    $pw = New-LabPassword
    if ($PSCmdlet.ShouldProcess($upn, 'Create break-glass account')) {
        New-MgUser -BodyParameter @{
            displayName = "Emergency Access $($bg.Substring(10))"; userPrincipalName = $upn
            mailNickname = $bg; accountEnabled = $true; usageLocation = 'AU'
            passwordProfile = @{ password = $pw; forceChangePasswordNextSignIn = $false }
        } | Out-Null
        $passwords.Add([pscustomobject]@{ UserPrincipalName = $upn; InitialPassword = $pw })
        Write-Warning "$upn created WITHOUT a role. Assign Global Administrator manually, store the password offline, and register a FIDO2 key."
    }
}

if ($passwords.Count) {
    New-Item -ItemType Directory -Force (Split-Path $PasswordFile) | Out-Null
    $passwords | Export-Csv $PasswordFile -NoTypeInformation
    Write-Warning "Initial passwords written to $PasswordFile - move break-glass passwords offline and DELETE this file."
}
Write-Host "Done. $($rows.Count) staff processed." -ForegroundColor Green
