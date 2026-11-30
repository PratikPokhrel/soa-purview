<#
.SYNOPSIS
  Creates the Meridian Partners sensitivity labels and label policies.

.DESCRIPTION
  Two label families, in ascending sensitivity order (creation order = label priority):

    Public < General < OFFICIAL
      < Confidential { Client, Regulated Client (APRA), Engagement Restricted }
      < Highly Restricted { Deal - Inside Information, AML-SMR }
      < OFFICIAL: Sensitive { base, Personal Privacy, Legal Privilege, Legislative Secrecy }

  The firm's systems are authorised for government information up to OFFICIAL: Sensitive only, so there
  are no PROTECTED / SECRET / TOP SECRET labels (ISM-0272). Email carrying those markings is blocked by
  DLP on the header/subject text (02-New-GovMarkingDLP.ps1, SoA-14). UNOFFICIAL is not used: the firm's
  own non-business content is covered by Public / General.

  Label policies (created lowest -> highest priority):
    LP1 Firm - All Staff        all users       default General, mandatory, downgrade justification
    LP2 Highly Restricted Deals lbl-deal-insiders
    LP3 Highly Restricted AML   lbl-aml-compliance
    LP5 Government - Cleared    lbl-gov-cleared  OFFICIAL + OFFICIAL: Sensitive; NO default label (ISM-0271)

  Safe to re-run: existing labels are updated, existing policies are skipped, and labels retired by
  earlier versions (UNOFFICIAL, PROTECTED, SECRET, TOP SECRET) are unpublished and deleted.
  Labels can take up to 24 h to appear in Office apps.

.EXAMPLE
  .\01-New-SensitivityLabels.ps1 -Domain pratik2.onmicrosoft.com
#>
[CmdletBinding()]
param([Parameter(Mandatory)][string]$Domain)

$ErrorActionPreference = 'Stop'
# Install-Module ExchangeOnlineManagement -Scope CurrentUser   (once)
Import-Module ExchangeOnlineManagement
Connect-IPPSSession -ShowBanner:$false

function Get-LabLabel([string]$Name) {
    try { Get-Label -Identity $Name -ErrorAction Stop } catch { $null }
}

function Set-LabLabel {
    param(
        [string]$Name, [string]$DisplayName, [string]$Tooltip, [string]$Parent,
        [string]$Marking,          # header + footer text
        [string]$MarkColour = '#000000',
        [string]$Colour,           # label colour in Office apps
        [hashtable]$Encryption,
        [switch]$Group             # modern label scheme: a parent with sub-labels must be a label group
    )
    $p = @{ DisplayName = $DisplayName; Tooltip = $Tooltip }
    if ($Marking) {
        $p.ApplyContentMarkingHeaderEnabled   = $true
        $p.ApplyContentMarkingHeaderText      = $Marking
        $p.ApplyContentMarkingHeaderAlignment = 'Center'
        $p.ApplyContentMarkingHeaderFontColor = $MarkColour
        $p.ApplyContentMarkingHeaderFontSize  = 10
        $p.ApplyContentMarkingFooterEnabled   = $true
        $p.ApplyContentMarkingFooterText      = $Marking
        $p.ApplyContentMarkingFooterAlignment = 'Center'
        $p.ApplyContentMarkingFooterFontColor = $MarkColour
        $p.ApplyContentMarkingFooterFontSize  = 10
    }
    if ($Encryption) { $p += $Encryption }
    if ($Colour)     { $p.AdvancedSettings = @{ color = $Colour } }

    if (Get-LabLabel $Name) {
        Set-Label -Identity $Name @p -ErrorAction Stop
        Write-Host "updated $Name"
    } else {
        if ($Parent) {
            $parentLabel = Get-LabLabel $Parent
            if (-not $parentLabel) { throw "Parent label group '$Parent' not found - cannot create '$Name'." }
            $p.ParentId = $parentLabel.ImmutableId.ToString()
        }
        if ($Group) { $p.IsLabelGroup = $true }
        New-Label -Name $Name @p -ErrorAction Stop | Out-Null
        Write-Host "created $Name" -ForegroundColor Green
    }
}

# First run (before the fix) created these two parents as ordinary labels, which cannot hold sub-labels.
# They are unpublished, so delete them; the label groups below use new names to avoid pending-deletion clashes.
foreach ($old in 'FIRM-Confidential','FIRM-HighlyRestricted') {
    if (Get-LabLabel $old) {
        Remove-Label -Identity $old -Confirm:$false -ErrorAction Stop
        Write-Host "removed $old (ordinary label, replaced by a label group)" -ForegroundColor Yellow
    }
}

# Encryption presets
$userDefined = @{   # author chooses who can open (the engagement team) at the time of labelling
    EncryptionEnabled = $true; EncryptionProtectionType = 'UserDefined'
    EncryptionPromptUser = $true; EncryptionDoNotForward = $true
}
function New-GroupOnlyEncryption([string]$GroupAlias) {
    # View/edit/reply only - no PRINT, EXTRACT (copy, incl. Copilot), FORWARD or EXPORT
    @{
        EncryptionEnabled = $true; EncryptionProtectionType = 'Template'
        EncryptionRightsDefinitions = "$($GroupAlias)@$($Domain):VIEW,VIEWRIGHTSDATA,DOCEDIT,EDIT,REPLY,REPLYALL,OBJMODEL"
        EncryptionContentExpiredOnDateInDaysOrNever = 'Never'
        EncryptionOfflineAccessDays = 7
    }
}

$red = '#C00000'

# ---------------- Labels (ascending sensitivity) ----------------
Set-LabLabel FIRM-Public      'Public'      'Approved for public release (website, marketing).' -Colour '#3A96DD'
Set-LabLabel FIRM-General     'General'     'Internal firm information. Not for clients or the public.' -Marking 'INTERNAL' -Colour '#13A10E'
Set-LabLabel GOV-OFFICIAL     'OFFICIAL'    'Government: routine official information (PSPF).' -Marking 'OFFICIAL'

# Label names (DisplayName) cannot contain : ; / \ % & | ?  -> 'OFFICIAL Sensitive' in the name,
# but the visual marking (and the X-Protective-Marking header) keeps the PSPF colon form.
Set-LabLabel FIRM-Conf 'Confidential' 'Client information. Choose a sub-label.' -Colour '#FFB900' -Group
Set-LabLabel FIRM-Conf-Client     'Client'                  'Client data and deliverables. Do not share outside the firm without client consent.' -Parent FIRM-Conf -Marking 'CONFIDENTIAL - CLIENT' -MarkColour $red
Set-LabLabel FIRM-Conf-APRA       'Regulated Client (APRA)' 'Data of an APRA-regulated client (bank, insurer, super fund). Reported separately for CPS 234.' -Parent FIRM-Conf -Marking 'CONFIDENTIAL - REGULATED CLIENT' -MarkColour $red
Set-LabLabel FIRM-Conf-Engagement 'Engagement Restricted'   'Encrypted: only the people you choose (the engagement team) can open it.' -Parent FIRM-Conf -Marking 'CONFIDENTIAL - ENGAGEMENT RESTRICTED' -MarkColour $red -Encryption $userDefined

Set-LabLabel FIRM-HR 'Highly Restricted' 'Legally restricted information. Choose a sub-label.' -Colour '#E81123' -Group
Set-LabLabel FIRM-HR-Deal 'Deal - Inside Information' 'Price-sensitive deal information. Deal insiders only; no print, copy or forward.' -Parent FIRM-HR -Marking 'HIGHLY RESTRICTED - INSIDE INFORMATION' -MarkColour $red -Encryption (New-GroupOnlyEncryption 'lbl-deal-insiders')
Set-LabLabel FIRM-HR-AML  'AML-SMR'                   'AML/CTF suspicious matter material. Tipping-off offence applies. AML team only.' -Parent FIRM-HR -Marking 'HIGHLY RESTRICTED - AML/CTF' -MarkColour $red -Encryption (New-GroupOnlyEncryption 'lbl-aml-compliance')

Set-LabLabel GOV-OS 'OFFICIAL Sensitive' 'Government: OFFICIAL: Sensitive. Choose a sub-label.' -Colour '#FFB900' -Group
Set-LabLabel GOV-OS-Base 'OFFICIAL Sensitive'                     'Government OFFICIAL: Sensitive information.'               -Parent GOV-OS -Marking 'OFFICIAL: Sensitive' -MarkColour $red
Set-LabLabel GOV-OS-PP   'OFFICIAL Sensitive Personal Privacy'    'OFFICIAL: Sensitive - personal information (IMM).'       -Parent GOV-OS -Marking 'OFFICIAL: Sensitive Personal Privacy' -MarkColour $red
Set-LabLabel GOV-OS-LP   'OFFICIAL Sensitive Legal Privilege'     'OFFICIAL: Sensitive - legal privilege (IMM).'            -Parent GOV-OS -Marking 'OFFICIAL: Sensitive Legal Privilege' -MarkColour $red
Set-LabLabel GOV-OS-LS   'OFFICIAL Sensitive Legislative Secrecy' 'OFFICIAL: Sensitive - legislative secrecy (IMM).'        -Parent GOV-OS -Marking 'OFFICIAL: Sensitive Legislative Secrecy' -MarkColour $red

# ---------------- Clean-up of labels from earlier versions of this script ----------------
# The firm is authorised for OFFICIAL: Sensitive only, so markings above that are not created (ISM-0272);
# DLP blocks email carrying them (02-New-GovMarkingDLP.ps1). UNOFFICIAL is redundant with Public/General.
# Labels must be taken out of label policies before they can be deleted; sub-labels before their group.
$retired = 'GOV-UNOFFICIAL','GOV-P-Base','GOV-P-PP','GOV-P-LP','GOV-P-LS','GOV-P-CABINET','GOV-P','GOV-SECRET','GOV-TOPSECRET'

$oldPolicy = try { Get-LabelPolicy -Identity 'LP4 Classified Detection' -ErrorAction Stop } catch { $null }
if ($oldPolicy) { Remove-LabelPolicy -Identity 'LP4 Classified Detection' -Confirm:$false -ErrorAction Stop; Write-Host 'removed policy LP4 Classified Detection' -ForegroundColor Yellow }

foreach ($polName in 'LP1 Firm - All Staff','LP2 Highly Restricted - Deals','LP3 Highly Restricted - AML','LP5 Government - Cleared') {
    $pol = try { Get-LabelPolicy -Identity $polName -ErrorAction Stop } catch { $null }
    if (-not $pol) { continue }
    foreach ($old in $retired) {
        if (-not (Get-LabLabel $old)) { continue }
        try {
            Set-LabelPolicy -Identity $polName -RemoveLabels $old -ErrorAction Stop
            Write-Host "unpublished $old from $polName (if it was published there)" -ForegroundColor Yellow
        } catch { }   # label was not in this policy
    }
}
foreach ($old in $retired) {
    if (-not (Get-LabLabel $old)) { continue }
    try {
        Remove-Label -Identity $old -Confirm:$false -ErrorAction Stop
        Write-Host "removed $old" -ForegroundColor Yellow
    } catch {
        # Deletion is asynchronous: a label group can't go until its sub-labels have finished deleting.
        Write-Warning "Could not remove $old yet ($($_.Exception.Message.Split([Environment]::NewLine)[0])). Re-run this script in ~30 minutes."
    }
}

# ---------------- Label policies ----------------
# Label groups (FIRM-Conf, FIRM-HR, GOV-OS) cannot be published - publish the sub-labels and
# the group appears automatically in Office apps.
$firm   = 'FIRM-Public','FIRM-General','FIRM-Conf-Client','FIRM-Conf-APRA','FIRM-Conf-Engagement'
$gov    = 'GOV-OFFICIAL','GOV-OS-Base','GOV-OS-PP','GOV-OS-LP','GOV-OS-LS'
$generalId = (Get-LabLabel 'FIRM-General').ImmutableId.ToString()

# Firm-style settings: General is the default for documents AND email (firm data is not PSPF-marked)
$firmSettings = @{ mandatory = 'true'; requiredowngradejustification = 'true'; defaultlabelid = $generalId }
# Government settings: mandatory, justification, NO default label anywhere (ISM-0271)
$govSettings  = @{ mandatory = 'true'; requiredowngradejustification = 'true' }

$policies = @(
    @{ Name='LP1 Firm - All Staff';          Labels=$firm;                  Group=$null;                 Settings=$firmSettings }
    @{ Name='LP2 Highly Restricted - Deals'; Labels=$firm + 'FIRM-HR-Deal'; Group='lbl-deal-insiders';   Settings=$firmSettings }
    @{ Name='LP3 Highly Restricted - AML';   Labels=$firm + 'FIRM-HR-AML';  Group='lbl-aml-compliance';  Settings=$firmSettings }
    @{ Name='LP5 Government - Cleared';      Labels=$firm + $gov;           Group='lbl-gov-cleared';     Settings=$govSettings; Advanced=@{ OutlookDefaultLabel = 'None' } }
)

# Security & Compliance PowerShell sometimes can't resolve a dynamic Microsoft 365 group by its email address
# ("The specified recipient ... couldn't be found") even when Exchange has it. Its Entra object ID resolves
# differently, so look that up with Microsoft Graph and try it first, then fall back to the email address.
$graphReady = $false
function Get-GroupScopes([string]$GroupName) {
    if (-not $script:graphReady) {
        Import-Module Microsoft.Graph.Groups -ErrorAction Stop
        Connect-MgGraph -Scopes 'Group.Read.All' -NoWelcome -ErrorAction Stop
        $script:graphReady = $true
    }
    $g = Get-MgGroup -Filter "displayName eq '$GroupName'" -Property Id,Mail -ErrorAction Stop | Select-Object -First 1
    if (-not $g) { throw "Group '$GroupName' not found in Entra ID - run entra\02-New-LabGroups.ps1 first." }
    @($g.Id, $g.Mail) | Where-Object { $_ }
}

$failed = @()
foreach ($pol in $policies) {
    $exists = try { Get-LabelPolicy -Identity $pol.Name -ErrorAction Stop } catch { $null }
    if ($exists) { Write-Host "exists  $($pol.Name)"; continue }

    $scopes = if ($pol.Group) { Get-GroupScopes $pol.Group } else { @('All') }
    $created = $false
    foreach ($scope in $scopes) {
        $args2 = @{ Name = $pol.Name; Labels = $pol.Labels; ExchangeLocation = $scope }
        if ($pol.Settings.Count) { $args2.Settings = $pol.Settings }
        if ($pol.Advanced)       { $args2.AdvancedSettings = $pol.Advanced }
        try {
            New-LabelPolicy @args2 -ErrorAction Stop | Out-Null
            $target = if ($pol.Group) { $pol.Group } else { 'All' }
            Write-Host "created $($pol.Name) -> $target ($scope)" -ForegroundColor Green
            $created = $true
            break
        } catch {
            Write-Warning "$($pol.Name): scope '$scope' refused - $($_.Exception.Message.Split([Environment]::NewLine)[0])"
        }
    }
    if (-not $created) { $failed += $pol.Name }
}
if ($failed) {
    Write-Host "`nNot created: $($failed -join ', '). Paste the warnings above to troubleshoot; the other policies are fine." -ForegroundColor Red
}

Write-Host "`nCheck in the Purview portal > Information Protection > Publishing policies:" -ForegroundColor Cyan
Write-Host "  - 'LP5 Government - Cleared' must have the HIGHEST priority (it removes the default email label for cleared staff)."
Write-Host "  - Labels can take up to 24 h to appear in Outlook / Word / Excel."
