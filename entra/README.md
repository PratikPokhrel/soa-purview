# Entra ID foundation — Meridian Partners lab

Identity is built **before** Purview because label policies, Information Barriers, DLP and Insider Risk all target groups and attributes defined here.

## Directory design

| Attribute | Entra property | Values | Used by |
|---|---|---|---|
| Department | `department` | Audit & Assurance, Tax, Advisory - Deals, Risk Advisory, Business Services & Outsourcing, Firm Leadership, Risk & Compliance, IT & Security, Human Resources, Finance | Dynamic groups, Purview adaptive scopes |
| Employment type | `employeeType` + `extensionAttribute3` (copy used by dynamic groups) | Full-time, Part-time, Casual, Contractor | Tighter DLP / label scope for non-permanent staff, licensing |
| Hire / leave date | `employeeHireDate`, `employeeLeaveDateTime` | Casuals & contractors have end dates | Lifecycle Workflows (ID Governance), IRM *departing users* |
| IB segment | `extensionAttribute1` | Audit, Tax, Deals, Advisory, BSO, Firmwide | **Information Barriers** (Audit ↔ Deals blocked) |
| Clearance | `extensionAttribute2` | Baseline, NV1 (blank = none) | Scope for OFFICIAL / OFFICIAL: Sensitive labels (need-to-know) |
| Manager | `manager` | Reporting line | IRM, access reviews |

30 staff (20 full-time, 5 part-time, 3 casual, 2 contractors) + 2 unlicensed break-glass accounts. Licences: 24 x E5, 6 x E3 + E5 Compliance.

## Groups created

| Group | Type | Purpose |
|---|---|---|
| `grp-all-staff` | Dynamic security | All staff |
| `grp-lic-e5` | Dynamic security | Microsoft 365 E5 — 24 users |
| `grp-lic-e3-compliance` | Dynamic security | Office 365 E3 + M365 E5 Compliance — Finance, HR, BSO (6 users) |
| `grp-emp-*` (fulltime, parttime, casual, contractor, nonpermanent) | Dynamic security | DLP / CA / IRM scoping by employment type |
| `grp-dept-*` | Dynamic security | Department scoping |
| `lbl-gov-cleared` | Dynamic Microsoft 365 | Publishes OFFICIAL and OFFICIAL: Sensitive labels (government-engagement staff only) |
| `lbl-aml-compliance` | Dynamic Microsoft 365 | Publishes *Highly Restricted \ AML-SMR* |
| `lbl-deal-insiders` | Dynamic Microsoft 365 | Publishes *Highly Restricted \ Deal* |
| `grp-breakglass` | Assigned security | Excluded from all Conditional Access |

## Run order

**Step 0 — turn on auditing now (history only accumulates from today)**
```powershell
Connect-ExchangeOnline
Get-AdminAuditLogConfig | Format-List UnifiedAuditLogIngestionEnabled
Set-AdminAuditLogConfig -UnifiedAuditLogIngestionEnabled $true   # only if False
```
Or: Purview portal → **Audit** → *Start recording user and admin activity*. Audit (Premium)'s 1-year default retention applies to users once their E5 licence is assigned (Step 3).

**Step 1 — install modules (once)**
```powershell
Install-Module Microsoft.Graph -Scope CurrentUser
```

**Step 2 — users** (preview first, then run)
```powershell
cd "c:\projects\information security\entra"
.\01-New-LabUsers.ps1 -Domain <yourtenant>.onmicrosoft.com -WhatIf
.\01-New-LabUsers.ps1 -Domain <yourtenant>.onmicrosoft.com
```
Then manually: assign **Global Administrator** to both break-glass accounts, store their passwords offline, and **delete `out\initial-passwords.csv`**.

**Step 3 — groups and licensing**
```powershell
.\02-New-LabGroups.ps1 -ListSkus                        # find SKU part numbers
.\02-New-LabGroups.ps1 -WhatIf
.\02-New-LabGroups.ps1                   # create groups
.\02-New-LabGroups.ps1 -AssignLicences    # after groups populate (~15 min)
```

**Step 4 — verify** (wait for dynamic groups to populate)
```powershell
Get-MgGroup -Filter "startswith(displayName,'grp-') or startswith(displayName,'lbl-')" |
  ForEach-Object { '{0,-22} {1}' -f $_.DisplayName, (Get-MgGroupMember -GroupId $_.Id -All).Count }
```
Expected: all-staff 30, casual 3, contractor 2, gov-cleared 6, aml-compliance 2, deal-insiders 3 (the deals contractor is deliberately excluded).

**Step 5 — container labels (after the sensitivity labels exist)**
```powershell
.\03-Enable-ContainerLabels.ps1 -WhatIf
.\03-Enable-ContainerLabels.ps1
```
Sets `EnableMIPLabels = True` and syncs labels to Entra so they can be applied to Teams, SharePoint sites and M365 groups.

## Notes
- E5 trials are often fewer seats than 30 — check `-ListSkus`. Group licensing will flag users it couldn't licence.
- Purview reads Entra attributes through Exchange (`CustomAttribute1/2`, `Department`). Allow up to 24h after changes before building Information Barriers or adaptive scopes.
- Never put the break-glass accounts in any dynamic group or Conditional Access policy.
