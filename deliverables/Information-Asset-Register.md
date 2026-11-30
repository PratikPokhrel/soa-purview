# Information Asset Register — Meridian Partners Australia (fictional, lab)

| | |
|---|---|
| **Version** | v0.1 — 2026-11-28 |
| **Owner** | Head of IT & Security (it.singh) · reviewed by General Counsel & Privacy Officer (risk.lee) |
| **Review cycle** | Annually, and on any material change (new client type, new system, incident) |
| **Drives** | SoA-44 · APRA CPS 234 para 20 · NIST CSF 2.0 ID.AM-05, ID.AM-07 · ISO/IEC 27001:2022 A.5.9, A.5.12 |

## Why this register exists

APRA CPS 234 requires information assets to be classified by **sensitivity *and* criticality**. Sensitivity labels in Purview record **sensitivity** (the impact if data is disclosed). They don't record **criticality** (the impact if data is unavailable or corrupted). This register holds both and links each asset to its Purview label, retention label and SoA controls.

## Rating method

**Sensitivity** = confidentiality impact. Expressed as the minimum sensitivity label.

**Criticality** = the higher of the **integrity** and **availability** impact ratings:

| Rating | Integrity / availability impact | Example |
|---|---|---|
| **Critical** | Regulatory breach, client harm, or firm unable to deliver a core service within 24 h | Audit file altered after sign-off; lodgement system down at tax deadline |
| **High** | Significant client or financial impact; recovery within 1–3 days | Payroll data corrupted before a pay run |
| **Medium** | Internal disruption; workaround available | Firm finance reports unavailable for a week |
| **Low** | Minimal impact | Marketing material lost |

**APRA flag** = the asset holds data of an APRA-regulated client (bank, insurer, super fund). These assets use the *Confidential \ Regulated Client (APRA)* label at minimum, so they can be reported on separately and evidenced to the client under CPS 234's third-party requirements.

## Register

| ID | Information asset | Location (M365) | Data owner | APRA flag | Min. sensitivity label | C | I | A | **Criticality** | Retention label | SoA controls |
|---|---|---|---|---|---|---|---|---|---|---|---|
| IA-01 | Audit working papers & signed audit files | SharePoint: *Audit – Engagements* sites | Audit Partner (aud.chen) | Some | Confidential \ Client (Engagement Restricted for listed entities) | High | **Critical** | High | **Critical** | Audit File – 7y (event-based, record) | 01, 09, 18, 22, 27 |
| IA-02 | Audit files — APRA-regulated clients | SharePoint: *Audit – Regulated* site | Audit Partner (aud.chen) | **Yes** | Confidential \ Regulated Client (APRA) | High | **Critical** | High | **Critical** | Audit File – 7y | 01, 09, 22, 45 |
| IA-03 | Tax returns, workpapers & TFN data | SharePoint: *Tax – Clients*; Exchange | Tax Partner (tax.robinson) | Some | Confidential \ Client | **Critical** | High | **Critical** (lodgement deadlines) | **Critical** | Tax Records – 5y | 03, 10, 23, 24 |
| IA-04 | Client payroll & bookkeeping data | SharePoint: *BSO – Clients*; OneDrive | BSO Manager (bso.martin) | Some | Confidential \ Client | High | **Critical** | **Critical** (pay runs) | **Critical** | Client Financial – 7y | 03, 09, 23, 24 |
| IA-05 | Client financial statements & ledgers | SharePoint client sites | Engagement partner | Some | Confidential \ Client | High | High | Medium | **High** | Client Financial – 7y | 01, 09, 23 |
| IA-06 | AML/CTF KYC records | SharePoint: *Risk – AML* (restricted) | AML/CTF Compliance Officer (risk.campbell) | Some | Highly Restricted \ AML-SMR | High | High | Medium | **High** | AML KYC – 7y | 21, 23 |
| IA-07 | Suspicious matter reports (SMRs) | SharePoint: *Risk – AML* (restricted) | AML/CTF Compliance Officer | No | Highly Restricted \ AML-SMR | **Critical** (tipping-off offence) | High | Medium | **High** | AML KYC – 7y | 21 |
| IA-08 | Deal data rooms (M&A, restructuring) | Teams: *Deal – <codename>* (private) | Corporate Finance Partner (deal.fischer) | Some | Highly Restricted \ Deal – Inside Information | **Critical** (insider trading) | High | Medium | **High** | Client Financial – 7y | 17, 18 |
| IA-09 | Government engagement data | Teams/SharePoint: *Gov – <agency>* | Director – Gov Advisory (ra.thompson) | No | OFFICIAL: Sensitive (PROTECTED material stays in the agency's systems — the firm is not authorised for it) | High | High | Medium | **High** | Per contract / agency | 05–07, 14, 46 |
| IA-10 | HR & employee records | SharePoint: *HR* (restricted) | HR Manager (hr.davies) | No | Confidential \ Engagement Restricted | High | Medium | Low | **Medium** | HR – 7y after termination | 09, 24 |
| IA-11 | Firm finance & billing | SharePoint: *Finance* | Finance Manager (fin.white) | No | Confidential \ Client | Medium | High | Medium | **High** | Client Financial – 7y | 09, 23 |
| IA-12 | Email (all mailboxes) | Exchange Online | Head of IT & Security | Some | General (label per message) | High | Medium | High | **High** | Email – 7y | 09, 14, 25, 46 |
| IA-13 | Teams chats & meetings | Teams | Head of IT & Security | Some | General | Medium | Low | Medium | **Medium** | Teams – 2y | 11, 25 |
| IA-14 | Copilot prompts & responses | Copilot / Exchange substrate | Head of IT & Security | Some | Inherits source labels | High | Low | Low | **Low** | Copilot – 1y | 39–41 |
| IA-15 | Unified audit log | Purview Audit | Security Analyst (it.baker) | No | n/a (Microsoft-managed) | Medium | **Critical** (evidence integrity) | High | **Critical** | Audit Premium 1y (+ export) | 27–30 |
| IA-16 | Identity directory (users, groups, attributes) | Entra ID | Head of IT & Security | No | n/a | Medium | **Critical** (drives labels/IB/DLP scope) | **Critical** | **Critical** | n/a | 17–20 |
| IA-17 | Marketing & public website content | SharePoint: *Marketing* | Managing Partner (mp.okafor) | No | Public | Low | Medium | Low | **Medium** | Default | — |

C = confidentiality · I = integrity · A = availability.

## Using the register
- **Purview:** each asset's location gets the minimum label as a **default library label** or container label, and its retention label as the library default.
- **Controls proportionate to criticality:** *Critical* assets require Microsoft 365 Backup (SoA-26), records/immutability where relevant, and are in scope for annual restore testing.
- **APRA clients:** report quarterly on items labelled *Regulated Client (APRA)* (Content explorer / Activity explorer) as evidence for the client's CPS 234 third-party assessment.
- **Gaps:** systems outside Microsoft 365 (practice management, tax lodgement software, ATO portals) must be added as the lab grows.
