# Statement of Applicability — Microsoft Purview (Lab)

| | |
|---|---|
| **Organisation (fictional)** | *Meridian Partners Australia* — a simulated mid-tier audit, tax, advisory and business-services firm (modelled on the profile of firms such as BDO Australia; no real firm's data, branding or policies are used) |
| **Document** | SoA v0.1 — draft for lab build |
| **Date** | 2026-11-28 |
| **System in scope** | Microsoft 365 tenant: Exchange Online, SharePoint Online, OneDrive, Teams, Windows endpoints (Intune/Defender onboarded), Microsoft 365 Copilot |
| **Licensing** | Confirmed from tenant 2026-11-28: 24 users on Microsoft 365 E5; 6 users (Finance, HR, BSO) on Office 365 E3 + Microsoft 365 E5 Compliance. All 30 staff have E5-tier Purview features. The "BP" licence column below shows the minimum tier a feature needs. |
| **Frameworks assessed** | ISM v2026.09.4 (Sept 2026, up to OFFICIAL: Sensitive for government-client engagements; the firm is not authorised for PROTECTED or above) · NIST SP 800-53 Rev 5 release 5.2.0 (Moderate + Privacy baseline) · NIST CSF 2.0 (outcome mapping on every row; coverage profile §4.11) · ISO/IEC 27001:2022 Annex A (cross-reference) · Australian legal/professional obligations listed in §2 |
| **Status key** | Planned → Configured → Evidenced. All rows start at **Planned**. |

> Lab document. General guidance, not legal advice. Retention periods and legal obligations must be confirmed with the firm's legal/risk function before production use.

---

## 1. Business context and data profile

A firm like this holds some of the most sensitive data in the economy, across many clients at once:

| Data type | Examples | Main driver |
|---|---|---|
| Client financial records | Ledgers, financial statements, bank statements, payroll | Confidentiality (APES 110), Corporations Act |
| Tax data | **Tax File Numbers**, returns, ATO correspondence | Privacy (TFN) Rule 2015, Tax Agent Services Act |
| Personal information | Employee/payroll PII, IDs, Medicare numbers, super details | Privacy Act / APPs, NDB scheme |
| Audit working papers | Audit files, evidence, sign-offs | Corporations Act s307B, ASA 230 (7-year retention) |
| AML/CTF records | KYC/customer due diligence, suspicious matter reports (SMRs) | AML/CTF Act (Tranche 2 — accountants regulated from 1 July 2026) |
| Deal / advisory data | M&A, restructuring, insolvency — often price-sensitive | Insider trading (Corporations Act Pt 7.10), client contracts |
| Government-client data | OFFICIAL / OFFICIAL: Sensitive material from Commonwealth/state engagements (PROTECTED work is done in the agency's own systems) | PSPF & ISM via contract |

Two features specific to professional-services firms drive the design:
1. **Ethical walls / independence** — the audit team for Client A must not see the advisory team's work for Client A's competitor or target. → Purview **Information Barriers**.
2. **Per-client confidentiality** — data is segregated by client/engagement, not just by sensitivity. → Engagement-scoped **sensitivity labels** with encryption + container labels on engagement Teams/sites.

---

## 2. Compliance obligations register

### 2a. Legal / regulatory (mandatory)

| # | Obligation | Applies because | Data-protection requirements | Purview relevance |
|---|---|---|---|---|
| L1 | **Privacy Act 1988** — Australian Privacy Principles (esp. APP 1, 6, 8, 11) | Turnover > $3M; handles PII | Secure PII (APP 11.1); destroy/de-identify when no longer needed (APP 11.2); cross-border disclosure (APP 8) | Labels, DLP (PII SITs), retention + disposition |
| L2 | **Notifiable Data Breaches scheme** (Privacy Act Pt IIIC) | As above | Assess suspected breach within 30 days; notify OAIC + individuals | Audit, eDiscovery, Activity explorer, DSI (scoping what was exposed) |
| L3 | **Privacy and Other Legislation Amendment Act 2024** | As above | Statutory privacy tort (from June 2025); automated-decision transparency in privacy policies (from 10 Dec 2026) | DSPM for AI / Copilot DLP (AI use of PII) — Supporting |
| L4 | **Privacy (Tax File Number) Rule 2015** | Firm is a TFN recipient | Use TFNs only for permitted purposes; protect against misuse; securely destroy when no longer required | Built-in *Australia Tax File Number* SIT → DLP + auto-labelling + disposition |
| L5 | **Tax Agent Services Act 2009** — Code of Professional Conduct (+ 2024 Determination) | Registered tax agents (TPB) | Client confidentiality; no disclosure without permission; reasonable care; quality management system | DLP external sharing, labels, audit |
| L6 | **Corporations Act 2001** — s286 (financial records 7 yrs), s307B (audit working papers 7 yrs), Pt 7.10 (insider trading) | Registered company auditors; clients' records | Retain records 7 years; protect price-sensitive info | Retention labels, records, Information Barriers |
| L7 | **Income Tax Assessment Act 1936 s262A / TAA 1953** | Tax records | Keep tax records ≥ 5 years | Retention labels |
| L8 | **AML/CTF Act 2006** (as amended 2024 — Tranche 2) | Accountants providing designated services, from 1 July 2026 | KYC records kept 7 years; **tipping-off prohibition** for SMRs; AML/CTF program | Restricted label for AML/SMR material, retention 7 yrs, Communication Compliance |
| L9 | **Cyber Security Act 2024** — ransomware payment reporting | Turnover > $3M | Report ransomware payments to ASD within 72 hours | Supporting only (incident evidence) |
| L10 | **Spam Act 2003 / State Records Acts** | Marketing; state-government engagements | — | Not in scope |

### 2b. Professional standards (mandatory for members)

| # | Standard | Requirement | Purview relevance |
|---|---|---|---|
| P1 | **APES 110 Code of Ethics** — s114 Confidentiality, Pt 4A Independence | Protect client info; independence between audit and non-assurance services | Labels, DLP, **Information Barriers** |
| P2 | **ASQM 1 / APES 320** — Quality management | Firm-wide controls over engagement documentation, confidentiality, retention | Retention, audit, Compliance Manager |
| P3 | **ASA 230** Audit Documentation | Assemble final audit file within 60 days of auditor's report; no deletion after assembly; retain 7 years | Event-based retention label locked as **record** |

### 2c. Contractual / client-driven

| # | Framework | When it applies | Purview relevance |
|---|---|---|---|
| C1 | **PSPF + ISM** | Australian Government engagements handling OFFICIAL / OFFICIAL: Sensitive (not authorised for PROTECTED or above) | PSPF label set, email markings (ISM-0270/0271/0272), audit retention |
| C2 | **ASD Essential Eight** | Usually written into government and enterprise contracts | Mostly **Adjacent** (Intune, Defender, Entra) — out of Purview scope |
| C3 | **APRA CPS 234 / CPS 230** | Banking, insurance and super clients pass obligations down to service providers | Classification by sensitivity **and criticality** (para 20) → labels + [Information Asset Register](Information-Asset-Register.md); *Regulated Client (APRA)* sublabel; DLP, audit, incident notification evidence |
| C4 | **GDPR / NZ Privacy Act 2020** | International network firms and offshore clients | DLP for EU PII, retention |

### 2d. Voluntary / certification

| # | Framework | Why | Purview relevance |
|---|---|---|---|
| V1 | **ISO/IEC 27001:2022** | Most large advisory firms certify; clients ask for it in tenders | Annex A 5.12–5.14, 5.33, 5.34, 8.10–8.12, 8.15 |
| V2 | **SOC 2** | Required for managed/outsourced services to US clients | Supporting |
| V3 | **NIST SP 800-53 Rev 5** | Lab crosswalk; US network / federal-adjacent clients | Mapped below |
| V4 | **NIST CSF 2.0** | Common board-level reporting framework | Every SoA row cites its CSF 2.0 subcategories; coverage profile in §4.11 |

---

## 3. Classification scheme (summary)

Two label families, published with **separately scoped label policies**:

| Label | Policy scope | Protection | Notes |
|---|---|---|---|
| Public | All staff | None | |
| General | All staff | Header marking | **Default** for documents and email (firm policy) |
| Confidential \ Client | All staff | Header + footer | Required for all client deliverables |
| Confidential \ Regulated Client (APRA) | All staff | Header + footer | Data of APRA-regulated clients; reported separately for CPS 234 (SoA-45) |
| Confidential \ Engagement Restricted | All staff | **Encryption** — author picks the engagement team (user-defined) | Container labels for engagement Teams/sites to follow |
| Highly Restricted \ AML-SMR | `lbl-aml-compliance` only | Encryption to that group; no print/copy/forward | Tipping-off control (L8) |
| Highly Restricted \ Deal – Inside Information | `lbl-deal-insiders` only | Encryption to that group + Information Barrier segment | Insider trading (L6) |
| OFFICIAL / OFFICIAL: Sensitive (+3 IMMs: Personal Privacy, Legal Privilege, Legislative Secrecy) | `lbl-gov-cleared` only | PSPF markings; x-headers via DLP; OFFICIAL: Sensitive kept to cleared staff by DLP (SoA-46), not by encryption, so it can still be sent to agencies | Government client information only — the firm's own material uses General/Confidential. ISM rules apply: **no default label on email or documents** (ISM-0271) for this policy. Label names read "OFFICIAL Sensitive" because Purview forbids colons in names; the visual marking keeps "OFFICIAL: Sensitive" |
| *(no UNOFFICIAL, PROTECTED, SECRET or TOP SECRET labels)* | — | — | Not created. The firm's systems are authorised up to OFFICIAL: Sensitive only, so higher markings must not be selectable (ISM-0272); email carrying them is blocked by DLP on header/subject text (SoA-14). UNOFFICIAL is redundant with Public/General |

The firm-wide default email label in the "General" policy does **not** breach ISM-0271, because the government policy is a separate, higher-priority policy with no default email label for government-engagement users.

---

## 4. Statement of Applicability

**Coverage:** Full · Partial · Supporting (procedural; Purview provides tooling or evidence) · Inherited (Microsoft) · Adjacent (non-Purview product) · None
**Licence:** BP = Business Premium · E5 = E5 / Purview Suite · PAYG = pay-as-you-go

### 4.1 Classification and labelling

| ID | Driver(s) | Control | Applicable | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|
| SoA-01 | ISO A.5.12, A.5.13; NIST AC-16, AC-16(5); L5, P1; CSF ID.AM-05, PR.AA-05, PR.DS-01 | Information classified and labelled | Yes | Label taxonomy (§3); content markings; Office label bar | Full | BP | `Get-Label`, `Get-LabelPolicy` export | Planned |
| SoA-02 | NIST AC-16(6); CSF ID.AM-05, GV.PO-01 | Labels mandatory | Yes | Mandatory labelling on Office files and email | Full | BP | Label policy settings | Planned |
| SoA-03 | NIST AC-16(1); L4; CSF ID.AM-05, ID.AM-07 | Automatic classification of high-risk data | Yes | Service-side auto-labelling of SPO/ODB for TFN, Medicare, bank account, passport and driver licence SITs → *Confidential \ Client* | Full | E5 | `Get-AutoSensitivityLabelPolicy`; simulation results | Planned |
| SoA-04 | NIST AC-16(2); ISM-1089; CSF PR.AA-05, DE.CM-03 | Label downgrades controlled | Yes | Justification required to lower or remove a label (audited); DLP rule detects a higher marking in the body | **Partial** — downgrade with justification is still possible | BP | Activity explorer LabelChanged with justification | Planned |
| SoA-05 | ISM-0270; CSF ID.AM-05, PR.DS-02 | Email marking reflects highest sensitivity | Yes (gov engagements) | Inherit label from attachments; label recommendations | Full | BP / E5 | Label policy; test email headers | Planned |
| SoA-06 | ISM-0271; CSF GV.OC-03, ID.AM-05 | No automatic insertion of markings into email | Yes (gov engagements) | Gov label policy has **no default email label**; client-side auto-labelling set to *recommend* | Full (if configured as stated) | BP | Gov label policy export | Planned |
| SoA-07 | ISM-0272; CSF PR.AA-05, GV.OC-03 | Only authorised markings selectable | Yes | No PROTECTED/SECRET/TS labels exist in the tenant; OFFICIAL and OFFICIAL: Sensitive published only to the gov-engagement group (`lbl-gov-cleared`) | Full | BP | Label policy scope export | Planned |
| SoA-08 | NIST CM-12, CM-12(1); ISM principle IDE-01; L1 (APP 1); CSF ID.AM-07 | Know where sensitive data is | Yes | Content explorer, data classification, DSPM *Discover sensitive data*, custom SIT for client codes | Full (M365) | BP / E5 | Content explorer export; DSPM report | Planned |

### 4.2 Data loss prevention and information flow

| ID | Driver(s) | Control | Applicable | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|
| SoA-09 | NIST AC-4, AC-21; ISO A.5.14, A.8.12; L1 APP 11, L5, P1; CSF PR.DS-02, PR.DS-10, DE.CM-09 | Prevent unauthorised disclosure of client data | Yes | DLP on EXO/SPO/ODB: block external send/share of *Confidential* labels and TFN/financial SITs; override with justification for *Confidential \ Client* only | Full | BP | `Get-DlpCompliancePolicy`/`Rule`; DLP alerts | Planned |
| SoA-10 | L4; CSF PR.DS-02, GV.OC-03 | TFNs not disclosed outside authorised purposes | Yes | Dedicated DLP policy: TFN (high confidence, ≥1) → block external, no override; notify the privacy officer | Full | BP | DLP rule export; test match | Planned |
| SoA-11 | NIST AC-4; CSF PR.DS-10, PR.DS-02 | Teams chat and channel DLP | Yes | DLP policy extended to Teams | Full | E5 | Policy location export | Planned |
| SoA-12 | NIST MP-07, SC-07(10); ISM-1187, ISM-1586; CSF PR.DS-10, PR.DS-01, DE.CM-09 | Endpoint exfiltration control (USB, print, cloud upload, copy-paste) | Yes | Endpoint DLP: block USB and personal cloud for *Confidential* and above; audit printing | Full | E5 | Endpoint DLP settings; Activity explorer events | Planned |
| SoA-13 | ISM-1779; CSF PR.DS-02, DE.CM-09 | Exports that fail checks are quarantined | Yes | EXO DLP → hosted quarantine; SPO restrict access | Partial (no unified endpoint release workflow) | BP / E5 | Quarantine records | Planned |
| SoA-14 | ISM-0565, ISM-1023; CSF PR.DS-02, DE.CM-09, DE.AE-06 | Block and report emails with inappropriate markings | Yes (gov engagements) | DLP policy *EXO - Government protective markings* R2 (header) and R4 (subject): `SEC=PROTECTED`/`SECRET`/`TOP SECRET`, any direction → block, NDR to sender, high-severity incident report to Security, who notify the intended recipient (ISM-1023) | Partial — recipient notification for blocked inbound mail is a manual Security step | BP | Rule export; test NDR | Planned |
| SoA-15 | NIST AC-22; CSF PR.AA-05, PR.DS-01 | Anonymous / public sharing controlled | Yes | DLP on "Anyone" links for labelled content; DSPM oversharing assessment | Partial | BP / E5 | DSPM assessment | Planned |
| SoA-16 | C4 (GDPR); L1 APP 8; CSF PR.DS-02, GV.OC-03 | Cross-border PII disclosure controlled | Yes | DLP using EU national-ID SITs → block external send to non-approved domains | Partial | BP | DLP rule | Planned |

### 4.3 Ethical walls, confidentiality and insider risk

| ID | Driver(s) | Control | Applicable | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|
| SoA-17 | P1 (APES 110 independence); L6 (insider trading); CSF PR.AA-05, PR.IR-01 | Ethical walls between audit and advisory / deal teams | Yes | **Information Barriers**: segments *Audit*, *Advisory-Deals*, *Tax*; policies block chat, calls and SharePoint sharing between conflicting segments | Full (Teams/SPO/ODB) | E5 | `Get-InformationBarrierPolicy`; policy application status | Planned |
| SoA-18 | NIST AC-03; ISM-1852; L5; CSF PR.AA-05, PR.DS-01 | Engagement data restricted to the engagement team | Yes | Encrypted *Engagement Restricted* label; container labels (private, no guests) on engagement Teams | Partial (core permissions are Entra/SharePoint) | BP | Label encryption settings; site label report | Planned |
| SoA-19 | ISM-1625; NIST PM-12; CSF ID.RA-03, DE.CM-03 | Insider threat programme | Yes | IRM policies: *Data theft by departing users* (HR connector), *Data leaks*, *Risky AI usage*; pseudonymisation on | Supporting (programme is organisational) | E5 | IRM policy screenshots | Planned |
| SoA-20 | ISM-1591; CSF DE.CM-03, RS.MI-01 | Access suspended when risky behaviour detected | Yes | Adaptive Protection → Entra Conditional Access (block at *Elevated* risk) + stricter DLP | Partial (needs Entra CA) | E5 + Entra P2 | Adaptive Protection config; CA policy | Planned |
| SoA-21 | L8 (AML tipping-off); CSF PR.AA-05, DE.CM-03, GV.OC-03 | SMR information not disclosed | Yes | *Highly Restricted \ AML-SMR* label (AML team only, no forward); Communication Compliance policy for SMR keywords to clients | Partial | BP / E5 | Label + CC policy export | Planned |

### 4.4 Records, retention and disposal

| ID | Driver(s) | Control | Applicable | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|
| SoA-22 | L6 s307B; P3 ASA 230; NIST SI-12; ISO A.5.33; CSF ID.AM-08, PR.DS-01 | Audit working papers retained 7 years and immutable after file assembly | Yes | Event-based retention label *Audit File – 7y* (event: auditor's report signed + 60 days), declared as **record**; file plan | Full | E5 | `Get-ComplianceTag`; file plan export | Planned |
| SoA-23 | L6 s286; L7; L8; CSF ID.AM-08, GV.OC-03 | Financial, tax and AML records retained | Yes | Retention labels: *Tax Records – 5y*, *Client Financial – 7y*, *AML KYC – 7y* (after relationship ends); auto-apply by SIT/trainable classifier | Full | E5 (auto-apply) | Labels + auto-apply policies | Planned |
| SoA-24 | L1 APP 11.2; L4; NIST SI-12(03); ISO A.8.10; CSF ID.AM-08 | PII and TFNs destroyed when no longer needed | Yes | Disposition review at end of retention; proof of disposition; priority cleanup for over-retained TFNs | Full | E5 | Disposition history export | Planned |
| SoA-25 | NIST SI-12; CSF ID.AM-08 | Baseline retention for email and Teams | Yes | Adaptive-scope retention policies: email 7y, Teams chat 2y, Copilot interactions 1y | Full | E5 (adaptive) | `Get-RetentionCompliancePolicy` | Planned |
| SoA-26 | ISM-1511; NIST CP-09; CSF PR.DS-11 | Backups | Yes | **Not met by retention** — Microsoft 365 Backup or third-party backup | Adjacent | — | Backup product evidence | Planned |

### 4.5 Logging, monitoring and investigation

| ID | Driver(s) | Control | Applicable | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|
| SoA-27 | NIST AU-02, AU-03, AU-12; ISM-0585, ISM-1566; ISO A.8.15; CSF PR.PS-04, DE.CM-03, DE.CM-09 | Security events logged with required fields | Yes | Unified audit log on; Audit (Premium) high-value events (MailItemsAccessed, Send, SearchQueryInitiated) | Full (M365) | BP / E5 | `Get-AdminAuditLogConfig`; sample records | Planned |
| SoA-28 | ISM-1988; NIST AU-11; CSF PR.PS-04 | Logs searchable ≥ 12 months | Yes | Audit (Premium) 1-year retention policy covering all record types | Full with Premium (BP alone = 180 days, **fails**) | E5 | `Get-UnifiedAuditLogRetentionPolicy` | Planned |
| SoA-29 | ISM-1989; L6 / P3; CSF PR.PS-04, GV.OC-03 | Longer log retention (7 years for audit-file access trail) | Yes | 10-year audit retention add-on **or** export to Sentinel/data lake | Partial (add-on not in lab) | Add-on / Azure | Export pipeline config | Planned |
| SoA-30 | ISM-1985, ISM-1815; NIST AU-09; CSF PR.PS-04, PR.DS-01 | Logs protected | Yes | Audit roles via Purview RBAC + PIM; UAL is append-only | Full / Inherited | BP + Entra P2 | Role group membership | Planned |
| SoA-31 | ISM-1405; NIST AU-06; CSF DE.AE-02, DE.AE-03 | Central logging and review | Yes | UAL + Defender XDR; Sentinel for organisation-wide logs; monthly review procedure | Partial / Adjacent | BP | Review records | Planned |
| SoA-32 | ISM-0133; NIST IR-09; L2; CSF RS.MA-01, RS.MI-01, RS.AN-08, RS.CO-02, ID.IM-04 | Data spill / breach response | Yes | Identify (Content search, Activity explorer), contain (restrict access, purge, revoke encryption), assess scope for the NDB 30-day assessment | Full | BP / E5 | Spill runbook test record | Planned |
| SoA-33 | ISM-0138; NIST IR-04; ISO A.5.28; CSF RS.AN-06, RS.AN-07 | Evidence integrity for investigations | Yes | eDiscovery (Premium) cases, holds, review sets, audited export | Partial | E5 | Case audit trail | Planned |
| SoA-34 | NIST IR-05; ISM-1228; CSF RS.MA-02, RS.MA-03, DE.AE-08 | Incident monitoring | Yes | DLP and IRM alerts → Defender XDR incident queue | Partial | BP / E5 | Alert export | Planned |
| SoA-35 | ISM-0125; L9; CSF RS.CO-02, GV.OC-03 | Incident register; ransomware payment reporting | Yes | Register and reporting are ITSM/procedural; Purview provides evidence | Supporting | — | Register | Planned |

### 4.6 Encryption

| ID | Driver(s) | Control | Applicable | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|
| SoA-36 | ISM-1080; NIST SC-28, SC-28(01); CSF PR.DS-01 | Data encrypted at rest | Yes | Microsoft service encryption (inherited) + label encryption (AES-256) for Restricted labels | Inherited + Full | BP | Microsoft IRAP report (Service Trust Portal); label config | Planned |
| SoA-37 | NIST SC-08; C3; CSF PR.DS-02 | Data encrypted in transit and to external recipients | Yes | TLS (inherited); Microsoft Purview Message Encryption for external client email | Inherited / Partial | BP | OME config | Planned |
| SoA-38 | ISM-1570; CSF GV.SC-07 | Cloud provider assessed | Yes | Microsoft 365 IRAP PROTECTED assessment | Inherited | — | IRAP report reference | Planned |

### 4.7 AI and Copilot

| ID | Driver(s) | Control | Applicable | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|
| SoA-39 | ISM-2093; L1; CSF PR.AA-05, PR.DS-10 | AI only sees data the user is entitled to | Yes | Copilot honours label encryption (EXTRACT right); DSPM oversharing remediation before Copilot rollout | Partial | BP / E5 | DSPM assessment | Planned |
| SoA-40 | ISM-2094; L3; L4; CSF PR.DS-10, PR.DS-02 | AI blocks sensitive data exposure | Yes | DLP for Copilot: block processing of *Highly Restricted* labels and TFN prompts; Edge inline DLP for third-party AI | Partial | E5 / PAYG | DLP policy export | Planned |
| SoA-41 | ISM-2123; CSF ID.AM-08 | AI chat content deleted per policy | Yes | Retention policy on Copilot interactions with a delete action | Supporting | BP | Retention policy | Planned |

### 4.8 Governance and assurance

| ID | Driver(s) | Control | Applicable | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|
| SoA-42 | NIST CA-07; P2 (ASQM 1); V1; CSF GV.OV-03, ID.IM-01 | Continuous compliance monitoring | Yes | Compliance Manager assessments: ISO 27001:2022, Australian Privacy Act, Essential Eight; DSPM posture | Supporting | BP / E5 | Assessment export | Planned |
| SoA-43 | NIST PM-05(01), PT-07; L1; CSF ID.AM-07 | PII inventory and special categories | Yes | Content explorer by PII SITs; health-information SITs → *Confidential* | Supporting / Partial | BP | Content explorer report | Planned |
| SoA-44 | C3 APRA CPS 234 para 20; CSF ID.AM-05, ID.AM-07, GV.RR-02; ISO A.5.9 | Information assets classified by sensitivity **and criticality** | Yes | [Information Asset Register](Information-Asset-Register.md): 17 assets with C/I/A ratings, criticality, minimum label, retention label, owner. Purview carries sensitivity; register carries criticality. | Supporting (register is organisational; Purview implements the sensitivity half) | — | Register v0.1 + annual review record | Configured (v0.1 drafted) |

### 4.9 Additions from CPS 234 / ISM review (2026-11-28)

| ID | Driver(s) | Control | Applicable | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|
| SoA-45 | C3 APRA CPS 234 (classification; third-party assurance to APRA clients); CSF ID.AM-05, ID.AM-07, GV.OC-03 | APRA-regulated client data identifiable and reportable | Yes | Sublabel *Confidential \ Regulated Client (APRA)* (`FIRM-Conf-APRA`); quarterly Content/Activity explorer report filtered on this label for client assurance | Full (identification & reporting) | BP | `Get-Label FIRM-Conf-APRA`; quarterly report | Planned |
| SoA-46 | C1 PSPF need-to-know; ISM-0133; NIST AC-04, AC-21; CSF PR.DS-02, PR.AA-05, DE.CM-09 | Government-marked email doesn't reach staff without a clearance | Yes | DLP policy *EXO - Government protective markings*: R1 OFFICIAL: Sensitive → warn (policy tip + recipient banner + incident); R3 inbound external `X-Protective-Marking` OFFICIAL:Sensitive → warn banner + incident. (PROTECTED and above are blocked outright by R2/R4, SoA-14.) "Cleared" = `lbl-gov-cleared` | Partial — R3 depends on the agency sending the x-header; mixed cleared/uncleared recipient lists need testing | E5 (label conditions) | `Get-DlpComplianceRule`; simulation results; test NDR | Planned |

---

### 4.10 Additions from NIST CSF 2.0 review (2026-11-29)

| ID | Driver(s) | Control | Applicable | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|
| SoA-47 | ISO A.6.3; NIST AT-02, AT-03; CSF PR.AT-01, PR.AT-02 | Staff know how to choose a label and handle each classification | Yes | Label tooltips; label-policy custom help page linking to the handling guide; DLP policy tips at the point of sending. Role-based training for engagement leads, deal insiders, the AML team and government-engagement staff, with completion tracked in the LMS | Partial (training delivery is outside Purview) | BP | Label policy settings; training completion records | Planned |
| SoA-48 | ISO A.5.1, A.5.10, A.5.12; CSF GV.PO-01, GV.PO-02 | Information classification and handling policy approved, communicated and reviewed | Yes | Governance document (owner: Head of IT & Security; approved by the Risk & Compliance partner), linked from the label policy help page; reviewed annually alongside the Information Asset Register. Purview enforces it | Partial (document, not configuration) | — | Approved policy; review record | Planned |

### 4.11 NIST CSF 2.0 coverage profile

Source: NIST CSF 2.0 Reference Tool export (2026-11-28), flattened to `data/csf/csf-2.0_core.tsv` by `scripts/flatten_csf.py`. Each SoA row cites its primary CSF 2.0 subcategories in the Driver(s) column (`CSF …`). Rows with SP 800-53 drivers were mapped using NIST's own CSF 2.0 → SP 800-53 Rev 5.2.0 informative references; rows driven only by ISM or legislation were mapped on the outcome wording (analyst judgement — review before relying on it).

The CSF is outcome-based and organisation-wide. This SoA covers the **data-protection** outcomes; identity, endpoint, network and governance outcomes are owned by the programmes in the last column and are not gaps in the Purview deployment.

**35 of 106** CSF 2.0 subcategories are addressed by at least one SoA row.

| Category | Addressed here (SoA rows) | Not addressed here | Owned by |
|---|---|---|---|
| **GV.OC** Organizational Context | GV.OC-03 (SoA-06, SoA-07, SoA-10, SoA-16, SoA-21, SoA-23, SoA-29, SoA-35, SoA-45) | GV.OC-01, GV.OC-02, GV.OC-04, GV.OC-05 | ISMS / board risk governance |
| **GV.RM** Risk Management Strategy | — | GV.RM-01, GV.RM-02, GV.RM-03, GV.RM-04, GV.RM-05, GV.RM-06, GV.RM-07 | ISMS risk management framework |
| **GV.RR** Roles, Responsibilities, and Authorities | GV.RR-02 (SoA-44) | GV.RR-01, GV.RR-03, GV.RR-04 | ISMS roles; HR practices (Entra Lifecycle Workflows) |
| **GV.PO** Policy | GV.PO-01 (SoA-02, SoA-48)<br>GV.PO-02 (SoA-48) | — | — |
| **GV.OV** Oversight | GV.OV-03 (SoA-42) | GV.OV-01, GV.OV-02 | ISMS management review |
| **GV.SC** Cybersecurity Supply Chain Risk Management | GV.SC-07 (SoA-38) | GV.SC-01, GV.SC-02, GV.SC-03, GV.SC-04, GV.SC-05, GV.SC-06, GV.SC-08, GV.SC-09, GV.SC-10 | Supplier risk programme |
| **ID.AM** Asset Management | ID.AM-05 (SoA-01, SoA-02, SoA-03, SoA-05, SoA-06, SoA-44, SoA-45)<br>ID.AM-07 (SoA-03, SoA-08, SoA-43, SoA-44, SoA-45)<br>ID.AM-08 (SoA-22, SoA-23, SoA-24, SoA-25, SoA-41) | ID.AM-01, ID.AM-02, ID.AM-03, ID.AM-04 | Intune / Defender / ITSM asset inventories |
| **ID.RA** Risk Assessment | ID.RA-03 (SoA-19) | ID.RA-01, ID.RA-02, ID.RA-04, ID.RA-05, ID.RA-06, ID.RA-07, ID.RA-08, ID.RA-09, ID.RA-10 | Defender Vulnerability Management; ISMS risk register |
| **ID.IM** Improvement | ID.IM-01 (SoA-42)<br>ID.IM-04 (SoA-32) | ID.IM-02, ID.IM-03 | ISMS continual improvement |
| **PR.AA** Identity Management, Authentication, and Access Control | PR.AA-05 (SoA-01, SoA-04, SoA-07, SoA-15, SoA-17, SoA-18, SoA-21, SoA-39, SoA-46) | PR.AA-01, PR.AA-02, PR.AA-03, PR.AA-04, PR.AA-06 | Entra ID (identity, MFA, Conditional Access) — Essential Eight track |
| **PR.AT** Awareness and Training | PR.AT-01 (SoA-47)<br>PR.AT-02 (SoA-47) | — | — |
| **PR.DS** Data Security | PR.DS-01 (SoA-01, SoA-12, SoA-15, SoA-18, SoA-22, SoA-30, SoA-36)<br>PR.DS-02 (SoA-05, SoA-09, SoA-10, SoA-11, SoA-13, SoA-14, SoA-16, SoA-37, SoA-40, SoA-46)<br>PR.DS-10 (SoA-09, SoA-11, SoA-12, SoA-39, SoA-40)<br>PR.DS-11 (SoA-26) | — | — |
| **PR.PS** Platform Security | PR.PS-04 (SoA-27, SoA-28, SoA-29, SoA-30) | PR.PS-01, PR.PS-02, PR.PS-03, PR.PS-05, PR.PS-06 | Intune / Defender (configuration, patching, secure development) |
| **PR.IR** Technology Infrastructure Resilience | PR.IR-01 (SoA-17) | PR.IR-02, PR.IR-03, PR.IR-04 | Network and infrastructure resilience (outside the M365 data layer) |
| **DE.CM** Continuous Monitoring | DE.CM-03 (SoA-04, SoA-19, SoA-20, SoA-21, SoA-27)<br>DE.CM-09 (SoA-09, SoA-12, SoA-13, SoA-14, SoA-27, SoA-46) | DE.CM-01, DE.CM-02, DE.CM-06 | Defender XDR / Sentinel |
| **DE.AE** Adverse Event Analysis | DE.AE-02 (SoA-31)<br>DE.AE-03 (SoA-31)<br>DE.AE-06 (SoA-14)<br>DE.AE-08 (SoA-34) | DE.AE-04, DE.AE-07 | Defender XDR / Sentinel (threat intelligence, correlation) |
| **RS.MA** Incident Management | RS.MA-01 (SoA-32)<br>RS.MA-02 (SoA-34)<br>RS.MA-03 (SoA-34) | RS.MA-04, RS.MA-05 | Incident response plan (ISMS) |
| **RS.AN** Incident Analysis | RS.AN-06 (SoA-33)<br>RS.AN-07 (SoA-33)<br>RS.AN-08 (SoA-32) | RS.AN-03 | Incident response plan (ISMS) |
| **RS.CO** Incident Response Reporting and Communication | RS.CO-02 (SoA-32, SoA-35) | RS.CO-03 | Incident response plan; NDB / client notification procedure |
| **RS.MI** Incident Mitigation | RS.MI-01 (SoA-20, SoA-32) | RS.MI-02 | Defender XDR containment |
| **RC.RP** Incident Recovery Plan Execution | — | RC.RP-01, RC.RP-02, RC.RP-03, RC.RP-04, RC.RP-05, RC.RP-06 | BC/DR plan; Microsoft 365 Backup (G6) |
| **RC.CO** Incident Recovery Communication | — | RC.CO-03, RC.CO-04 | Crisis communications plan |

## 5. Exclusions (not applicable or outside Purview scope)

| Control area | Reason |
|---|---|
| ISM controls applicable only to PROTECTED, SECRET or TOP SECRET systems (e.g. ISM-0269) | The firm's systems are authorised up to OFFICIAL: Sensitive only. PROTECTED engagement work is performed in the agency's own systems. Revisit if a contract requires the firm to hold PROTECTED data (needs IRAP assessment, cleared staff, PROTECTED label set) |
| Essential Eight technical controls (application control, patching, macros, MFA, backups) | Adjacent: Intune, Defender, Entra, backup. Track in a separate E8 assessment. |
| ISM-0947 media sanitisation; physical security (PE family) | Not a Purview capability |
| NIST SI-19 de-identification | No Purview capability; handled by a data platform or manual process |
| Identity lifecycle (ISM-0430/1404/1648) | Adjacent: Entra ID Governance |

---

## 6. Gaps and decisions needed

| # | Gap | Impact | Recommended action |
|---|---|---|---|
| G1 | ISM-1089 label downgrade can't be hard-blocked | Residual risk on gov-client email | Accept with DLP compensating rule; record in risk register |
| G2 | 7-year log retention (SoA-29) | Can't evidence the full access trail for audit files | Link Azure and stream audit to Sentinel / data lake, or document as a production-only requirement |
| G3 | Trial licences expire | Audit history, IRM and Information Barriers stop working | Record trial end dates; capture evidence before expiry; evidence at config level for 12-month controls |
| G4 | Information Barriers needs Entra attributes (department/segment) | Ethical walls fail if attributes are missing | Populate a `Department` or custom attribute for all 35 users before IB policy application |
| G5 | Records retention periods need legal sign-off | Wrong period = breach of s307B / APP 11.2 | Confirm with (simulated) Risk & Legal; document a retention schedule |
| G6 | Backup not addressed by Purview | ISM-1511 / CP-09 | Microsoft 365 Backup (PAYG) or out of scope for the lab |

## 7. Suggested build order

1. Assign E5/Purview Suite licences → enable Audit (Premium) 1-year policy (SoA-27/28), because audit history only accumulates from the day it starts.
2. Labels and label policies (SoA-01–07, 45) — `purview/01-New-SensitivityLabels.ps1`; then enable container labels for Teams/sites (SoA-18) — `entra/03-Enable-ContainerLabels.ps1`
3. Gov-marking DLP (SoA-46) — `purview/02-New-GovMarkingDLP.ps1`; then custom SITs (client codes) + DLP (SoA-09–16)
4. Retention labels and file plan (SoA-22–25)
5. Entra attributes → Information Barriers (SoA-17)
6. IRM + Adaptive Protection (SoA-19–20)
7. Copilot DSPM/DLP (SoA-39–41)
8. Compliance Manager assessments + evidence collection (SoA-42, §4 evidence column)
