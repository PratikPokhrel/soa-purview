<#
.SYNOPSIS
  Creates the dynamic groups that Purview, Conditional Access and licensing will target.

.DESCRIPTION
  Security groups (dynamic)  -> licensing, Conditional Access, Endpoint DLP, IRM scoping
  Microsoft 365 groups (dynamic, mail-enabled) -> sensitivity label policy scoping
      (label policies need mail-enabled groups; plain security groups can't be selected)
  Assigned security group    -> break-glass exclusion from Conditional Access

  Dynamic membership needs Entra ID P1 (included in Business Premium). Rules can take
  from a few minutes to a few hours to populate on first evaluation.
  Run with -WhatIf first.

.EXAMPLE
  .\02-New-LabGroups.ps1 -WhatIf
  .\02-New-LabGroups.ps1 -LicenceSkuPartNumbers SPE_E5
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    # Assign licences through the grp-lic-* groups (map is in $licenceMap below).
    # Run with -ListSkus first to confirm the tenant has these SKUs and enough seats.
    [switch]$AssignLicences,
    [switch]$ListSkus
)
$ErrorActionPreference = 'Stop'
Import-Module Microsoft.Graph.Groups, Microsoft.Graph.Identity.DirectoryManagement
Connect-MgGraph -Scopes 'Group.ReadWrite.All','Directory.ReadWrite.All','Organization.Read.All' -NoWelcome

if ($ListSkus) {
    Get-MgSubscribedSku | Select-Object SkuPartNumber, SkuId,
        @{n='Enabled';e={$_.PrepaidUnits.Enabled}}, ConsumedUnits | Format-Table -AutoSize
    return
}

$staff = '(user.extensionAttribute3 -in ["Full-time","Part-time","Casual","Contractor"]) -and (user.accountEnabled -eq true)'

$groups = @(
    # ---- Licensing / all staff ----
    @{ Name='grp-all-staff';           Kind='Security'; Rule=$staff; Desc='All employees and contractors' }

    # ---- Licensing (tenant has 25 x E5, 25 x E3, 25 x E5 Compliance) ----
    @{ Name='grp-lic-e5';              Kind='Security'; Rule="$staff -and (user.department -in [`"Firm Leadership`",`"Audit & Assurance`",`"Tax`",`"Advisory - Deals`",`"Risk Advisory`",`"Risk & Compliance`",`"IT & Security`"])"; Desc='Licensing: Microsoft 365 E5 (24 users)' }
    @{ Name='grp-lic-e3-compliance';   Kind='Security'; Rule="$staff -and (user.department -in [`"Finance`",`"Human Resources`",`"Business Services & Outsourcing`"])";    Desc='Licensing: Office 365 E3 + Microsoft 365 E5 Compliance (6 users)' }

    # ---- Employment type ----
    @{ Name='grp-emp-fulltime';        Kind='Security'; Rule='(user.extensionAttribute3 -eq "Full-time")';  Desc='Full-time staff' }
    @{ Name='grp-emp-parttime';        Kind='Security'; Rule='(user.extensionAttribute3 -eq "Part-time")';  Desc='Part-time staff' }
    @{ Name='grp-emp-casual';          Kind='Security'; Rule='(user.extensionAttribute3 -eq "Casual")';     Desc='Casual / seasonal staff - tighter DLP, no Highly Restricted labels' }
    @{ Name='grp-emp-contractor';      Kind='Security'; Rule='(user.extensionAttribute3 -eq "Contractor")'; Desc='Contractors - tighter DLP, no Highly Restricted labels' }
    @{ Name='grp-emp-nonpermanent';    Kind='Security'; Rule='(user.extensionAttribute3 -in ["Casual","Contractor"])'; Desc='Casuals + contractors combined' }

    # ---- Departments ----
    @{ Name='grp-dept-audit';          Kind='Security'; Rule='(user.department -eq "Audit & Assurance")';               Desc='Audit & Assurance' }
    @{ Name='grp-dept-tax';            Kind='Security'; Rule='(user.department -eq "Tax")';                             Desc='Tax' }
    @{ Name='grp-dept-deals';          Kind='Security'; Rule='(user.department -eq "Advisory - Deals")';                Desc='Corporate Finance / Deals' }
    @{ Name='grp-dept-riskadvisory';   Kind='Security'; Rule='(user.department -eq "Risk Advisory")';                   Desc='Risk & Government Advisory' }
    @{ Name='grp-dept-bso';            Kind='Security'; Rule='(user.department -eq "Business Services & Outsourcing")'; Desc='Business Services & Outsourcing' }
    @{ Name='grp-dept-firmservices';   Kind='Security'; Rule='(user.department -in ["Firm Leadership","Risk & Compliance","IT & Security","Human Resources","Finance"])'; Desc='Firm services (non-client-facing)' }

    # ---- Label policy scopes (mail-enabled Microsoft 365 groups) ----
    @{ Name='lbl-gov-cleared';         Kind='M365'; Rule='(user.extensionAttribute2 -in ["Baseline","NV1","NV2"])'; Desc='Label scope: OFFICIAL / OFFICIAL: Sensitive (government-engagement staff)' }
    @{ Name='lbl-aml-compliance';      Kind='M365'; Rule='(user.jobTitle -eq "AML/CTF Compliance Officer") -or (user.jobTitle -eq "General Counsel & Privacy Officer")'; Desc='Label scope: Highly Restricted \ AML-SMR' }
    @{ Name='lbl-deal-insiders';       Kind='M365'; Rule='(user.department -eq "Advisory - Deals") -and (user.extensionAttribute3 -in ["Full-time","Part-time"])'; Desc='Label scope: Highly Restricted \ Deal (Inside Information)' }
)

function Get-LabGroup([string]$Name) {
    Get-MgGroup -Filter "displayName eq '$Name'" -ErrorAction SilentlyContinue | Select-Object -First 1
}

foreach ($g in $groups) {
    if (Get-LabGroup $g.Name) { Write-Host "exists  $($g.Name)"; continue }
    $nick = $g.Name -replace '[^a-zA-Z0-9-]', ''
    $body = @{
        displayName = $g.Name; description = $g.Desc; mailNickname = $nick
        membershipRule = $g.Rule; membershipRuleProcessingState = 'On'
    }
    if ($g.Kind -eq 'M365') {
        $body.groupTypes = @('Unified','DynamicMembership'); $body.mailEnabled = $true
        $body.securityEnabled = $true; $body.visibility = 'Private'
    } else {
        $body.groupTypes = @('DynamicMembership'); $body.mailEnabled = $false; $body.securityEnabled = $true
    }
    if ($PSCmdlet.ShouldProcess($g.Name, "Create $($g.Kind) dynamic group: $($g.Rule)")) {
        New-MgGroup -BodyParameter $body | Out-Null
        Write-Host "created $($g.Name)" -ForegroundColor Green
    }
}

# ---- Break-glass exclusion group (assigned) ----
if (-not (Get-LabGroup 'grp-breakglass') -and $PSCmdlet.ShouldProcess('grp-breakglass', 'Create assigned security group')) {
    $bgGroup = New-MgGroup -DisplayName 'grp-breakglass' -MailEnabled:$false -MailNickname 'grp-breakglass' -SecurityEnabled `
        -Description 'Emergency access accounts - exclude from ALL Conditional Access policies'
    Get-MgUser -Filter "startswith(userPrincipalName,'breakglass')" | ForEach-Object {
        New-MgGroupMember -GroupId $bgGroup.Id -DirectoryObjectId $_.Id
    }
}

# ---- Group-based licensing ----
$licenceMap = [ordered]@{
    'grp-lic-e5'            = @('SPE_E5')
    'grp-lic-e3-compliance' = @('ENTERPRISEPACK','INFORMATION_PROTECTION_COMPLIANCE')
}
if ($AssignLicences) {
    $skus = Get-MgSubscribedSku
    foreach ($groupName in $licenceMap.Keys) {
        $grp = Get-LabGroup $groupName
        if (-not $grp) { Write-Warning "$groupName not found - run without -AssignLicences first"; continue }
        $add = foreach ($p in $licenceMap[$groupName]) {
            $s = $skus | Where-Object SkuPartNumber -eq $p
            if (-not $s) { throw "SKU '$p' not found. Run with -ListSkus." }
            Write-Host ("{0,-35} {1} seats free" -f $p, ($s.PrepaidUnits.Enabled - $s.ConsumedUnits))
            @{ SkuId = $s.SkuId; DisabledPlans = @() }
        }
        if ($PSCmdlet.ShouldProcess($groupName, "Assign $($licenceMap[$groupName] -join ' + ')")) {
            Set-MgGroupLicense -GroupId $grp.Id -AddLicenses $add -RemoveLicenses @()
            Write-Host "Licences assigned to $groupName" -ForegroundColor Green
        }
    }
    Write-Host 'Check Entra > Groups > grp-lic-* > Licenses for any errors once membership has populated.'
}
