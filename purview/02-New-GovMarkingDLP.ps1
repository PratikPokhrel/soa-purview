<#
.SYNOPSIS
  DLP policy: Australian Government protective markings in Exchange email.

.DESCRIPTION
  The firm is authorised for government information up to OFFICIAL: Sensitive only.

  Policy "EXO - Government protective markings" (Exchange), four rules:

  R1  OFFICIAL: Sensitive (label) sent internally to a non-cleared person
        -> WARN: policy tip to sender, warning banner prepended for the recipient,
           incident report to Security + Privacy Officer (medium severity)
  R2  Unauthorised marking in the X-Protective-Marking header (SEC=PROTECTED / SECRET / TOP SECRET),
      any direction
        -> BLOCK (no override), NDR to sender, incident report (high severity)
  R3  Inbound email from outside the firm with X-Protective-Marking SEC=OFFICIAL:Sensitive,
      addressed to a non-cleared person
        -> WARN banner + incident report (a government client mis-addressed it)
  R4  Unauthorised marking in the subject ([SEC=PROTECTED] / [SEC=SECRET] / [SEC=TOP SECRET]),
      any direction - catches senders whose systems add the subject marking but not the header
        -> BLOCK, NDR, incident report (high severity)

  "Cleared" = member of lbl-gov-cleared (extensionAttribute2 = Baseline / NV1).

  ISM-1023 asks that intended recipients of blocked inbound email are notified as well as senders.
  Senders get the NDR; the incident report goes to Security, who contact the intended recipient and
  run the data-spill procedure (ISM-0133, SoA-32).

  The policy is created in SIMULATION mode with notifications (TestWithNotifications).
  Review matches in Purview > DLP > Policies > Simulation, then switch it on with:
     Set-DlpCompliancePolicy -Identity "EXO - Government protective markings" -Mode Enable

  Run 01-New-SensitivityLabels.ps1 first - this script needs the label IDs.

  Supports: ISM-0565, ISM-1023, ISM-0133 (data spill), ISM-0272, PSPF need-to-know;
            NIST AC-04, AC-21; SoA-14, SoA-46.

.EXAMPLE
  .\02-New-GovMarkingDLP.ps1 -Domain pratik2.onmicrosoft.com
#>
[CmdletBinding()]
param([Parameter(Mandatory)][string]$Domain)

$ErrorActionPreference = 'Stop'
Import-Module ExchangeOnlineManagement
Connect-IPPSSession -ShowBanner:$false

$policyName = 'EXO - Government protective markings'
$cleared    = "lbl-gov-cleared@$Domain"
$reportTo   = @("it.baker@$Domain", "risk.lee@$Domain")   # Security Analyst + Privacy Officer

function Get-LabelIds([string[]]$Names) {
    foreach ($n in $Names) {
        $l = try { Get-Label -Identity $n -ErrorAction Stop } catch { throw "Label '$n' not found - run 01-New-SensitivityLabels.ps1 first." }
        $l.ImmutableId.ToString()
    }
}
function New-LabelCondition([string[]]$LabelIds) {
    @(@{
        operator = 'And'
        groups   = @(@{
            operator = 'Or'; name = 'Default'
            labels   = @($LabelIds | ForEach-Object { @{ name = $_; type = 'Sensitivity' } })
        })
    })
}

$osIds = Get-LabelIds 'GOV-OS-Base','GOV-OS-PP','GOV-OS-LP','GOV-OS-LS'

# Markings the firm is NOT authorised to handle. Patterns are regular expressions.
# Header form: "VER=2024.1, NS=gov.au, SEC=PROTECTED, ..."   Subject form: "[SEC=PROTECTED]"
$unauthHeader  = @('SEC=PROTECTED', 'SEC=SECRET', 'SEC=TOP SECRET')
$unauthSubject = @('\[SEC=PROTECTED', '\[SEC=SECRET', '\[SEC=TOP SECRET')

$banner = @'
<div style="border:2px solid #C00000;padding:8px;font-family:Segoe UI,Arial;font-size:13px;color:#C00000">
<b>WARNING - Government security-classified information.</b><br>
This email carries an Australian Government protective marking and you are not recorded as government-cleared.
Do not forward, print or save it. Contact the Security team (Security Analyst) or the Privacy Officer, who have been notified.
</div>
'@
$unauthTip = 'Blocked: this email carries a PROTECTED, SECRET or TOP SECRET marking. Meridian systems are not authorised for that classification. Security has been notified.'

# ---------------- Policy ----------------
$existing = try { Get-DlpCompliancePolicy -Identity $policyName -ErrorAction Stop } catch { $null }
if (-not $existing) {
    New-DlpCompliancePolicy -Name $policyName -ExchangeLocation All -Mode TestWithNotifications `
        -Comment 'Government protective markings: OFFICIAL: Sensitive need-to-know, block unauthorised markings. SoA-14, SoA-46. Simulation first.' -ErrorAction Stop | Out-Null
    Write-Host "created policy $policyName (simulation mode)" -ForegroundColor Green
} else { Write-Host "exists  policy $policyName" }

function New-LabRule([hashtable]$Rule) {
    $exists = try { Get-DlpComplianceRule -Identity $Rule.Name -ErrorAction Stop } catch { $null }
    if ($exists) { Write-Host "exists  rule $($Rule.Name)"; return }
    New-DlpComplianceRule -Policy $policyName @Rule -ErrorAction Stop | Out-Null
    Write-Host "created rule $($Rule.Name)" -ForegroundColor Green
}

# R1 - OFFICIAL: Sensitive internally to non-cleared -> warn
New-LabRule @{
    Name                                = 'R1 OFFICIAL Sensitive to uncleared - warn'
    ContentContainsSensitiveInformation = (New-LabelCondition $osIds)
    SentToScope                         = 'InOrganization'
    ExceptIfSentToMemberOf              = $cleared
    NotifyUser                          = 'Owner'
    NotifyPolicyTipCustomText           = 'One or more recipients are not government-cleared. OFFICIAL: Sensitive information should only go to people with a need to know.'
    ApplyHtmlDisclaimerLocation         = 'Prepend'
    ApplyHtmlDisclaimerText             = $banner
    ApplyHtmlDisclaimerFallbackAction   = 'Wrap'
    GenerateIncidentReport              = $reportTo
    IncidentReportContent               = 'All'
    ReportSeverityLevel                 = 'Medium'
}

# R2 - Unauthorised marking in header, any direction -> block
New-LabRule @{
    Name                      = 'R2 Unauthorised marking (header) - block'
    HeaderMatchesPatterns     = @{ 'X-Protective-Marking' = $unauthHeader }
    BlockAccess               = $true
    NotifyUser                = 'Owner'
    NotifyPolicyTipCustomText = $unauthTip
    GenerateIncidentReport    = $reportTo
    IncidentReportContent     = 'All'
    ReportSeverityLevel       = 'High'
}

# R3 - Inbound external OFFICIAL: Sensitive to non-cleared -> warn
New-LabRule @{
    Name                              = 'R3 Inbound OFFICIAL Sensitive to uncleared - warn'
    FromScope                         = 'NotInOrganization'
    HeaderMatchesPatterns             = @{ 'X-Protective-Marking' = @('SEC=OFFICIAL:Sensitive') }
    ExceptIfSentToMemberOf            = $cleared
    ApplyHtmlDisclaimerLocation       = 'Prepend'
    ApplyHtmlDisclaimerText           = $banner
    ApplyHtmlDisclaimerFallbackAction = 'Wrap'
    GenerateIncidentReport            = $reportTo
    IncidentReportContent             = 'All'
    ReportSeverityLevel               = 'Medium'
}

# R4 - Unauthorised marking in subject, any direction -> block
New-LabRule @{
    Name                      = 'R4 Unauthorised marking (subject) - block'
    SubjectMatchesPatterns    = $unauthSubject
    BlockAccess               = $true
    NotifyUser                = 'Owner'
    NotifyPolicyTipCustomText = $unauthTip
    GenerateIncidentReport    = $reportTo
    IncidentReportContent     = 'All'
    ReportSeverityLevel       = 'High'
}

Write-Host "`nPolicy is in SIMULATION mode. Test, review matches, then enable:" -ForegroundColor Cyan
Write-Host "  Set-DlpCompliancePolicy -Identity '$policyName' -Mode Enable"
