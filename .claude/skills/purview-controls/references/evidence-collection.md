# Evidence Collection for Purview Controls

Connect first:
```powershell
Connect-ExchangeOnline            # audit config, mail flow, Search-UnifiedAuditLog
Connect-IPPSSession               # Purview / Security & Compliance cmdlets
```
Store exports with date-stamped filenames; evidence should show **configuration** (what is set) and **operation** (that it fired).

| Area | Configuration evidence | Operational evidence | Supports |
|---|---|---|---|
| Audit enabled & retention | `Get-AdminAuditLogConfig \| fl UnifiedAuditLogIngestionEnabled`; `Get-UnifiedAuditLogRetentionPolicy \| fl Name,RecordTypes,RetentionDuration,Priority` | Audit search export covering ≥12 months (ISM-1988); sample records showing required fields | ISM-1405/1985/0585/1988/1989; AU-2/3/9/11/12 |
| Sensitivity labels | `Get-Label \| select DisplayName,Priority,ContentType,EncryptionEnabled`; `Get-LabelPolicy \| fl Name,Labels,Settings` (look for mandatory, justification, default label settings) | Activity explorer export: LabelApplied/LabelChanged/LabelRemoved with justification | ISM-0270/0271/0272/1089; AC-16 family |
| Auto-labelling | `Get-AutoSensitivityLabelPolicy`, `Get-AutoSensitivityLabelRule` | Simulation results; Content explorer counts | AC-16(1) |
| DLP | `Get-DlpCompliancePolicy \| select Name,Mode,*Location*`; `Get-DlpComplianceRule \| fl Name,Policy,ContentContainsSensitiveInformation,BlockAccess,SetHeader,ModifySubject,GenerateIncidentReport` | DLP alerts (Defender XDR), Activity explorer DLPRuleMatch events, user override justifications | ISM-0565/1023/1187/1779/0133; AC-4, AC-21, SC-7(10) |
| Endpoint DLP | Endpoint DLP settings screenshots (device groups, restricted apps, browser/cloud domain lists); onboarded device list | Activity explorer: FileCopiedToRemovableMedia, FilePrinted, FileUploadedToCloud | ISM-1187/1586/1713; MP-7 |
| SITs | `Get-DlpSensitiveInformationType \| ? Publisher -ne 'Microsoft Corporation'` (custom SITs, e.g. PSPF markings) | Test results ("Test" in SIT UI) | AC-4(8), CM-12(1) |
| Retention / DLM | `Get-RetentionCompliancePolicy \| fl Name,Mode,*Location*,RestrictiveRetention` (RestrictiveRetention = Preservation Lock); `Get-RetentionComplianceRule`; `Get-ComplianceTag` (retention labels, IsRecordLabel, Regulatory) | Disposition review history / proof of disposition export | SI-12, SI-12(3), AU-11 |
| eDiscovery | `Get-ComplianceCase`; `Get-CaseHoldPolicy -Case <name>`; `Get-ComplianceSearch` | Case audit trail; export manifests | ISM-0138, IR-9, IR-4 |
| Communication Compliance | `Get-SupervisoryReviewPolicyV2` | Policy match & remediation report | ISM-1625, PM-12 |
| Insider Risk / Adaptive Protection | Portal: policies, indicators, Adaptive Protection risk levels & linked DLP/CA policies (screenshots) | Alerts/cases summary (pseudonymised) | ISM-1625/1591; PM-12, IR-4(13) |
| DSPM | Objectives & metrics dashboard export | Remediation actions (audited) | CA-7, CM-12, AC-22 |
| Compliance Manager | Assessment export (inherited vs customer actions) | Improvement action status history | SoA evidence, CA-2 support |
| Inherited controls | Microsoft IRAP report, SOC 2, ISO 27001, FedRAMP package - Service Trust Portal (servicetrust.microsoft.com) | - | ISM-1570, 0988, 1080, 1769; SC-13, SC-28 inherited parts |

**Audit search via PowerShell (sample):**
```powershell
Search-UnifiedAuditLog -StartDate (Get-Date).AddDays(-30) -EndDate (Get-Date) `
  -RecordType SensitivityLabelAction -ResultSize 5000 |
  Export-Csv .\evidence\label-actions-$(Get-Date -f yyyyMMdd).csv -NoTypeInformation
```
Cmdlet parameters and RecordType names change; verify with `Get-Help <cmdlet> -Detailed` in the tenant before scripting evidence collection.
