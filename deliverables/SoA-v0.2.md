# Statement of Applicability — Microsoft Purview (Lab) · v0.2

| | |
|---|---|
| **Organisation** | Meridian Partners Australia (fictional audit, tax and advisory firm) — lab |
| **Version** | v0.2 (2026-11-29) — restructured to the 8-framework operating model; supersedes v0.1 |
| **ISMS scope** | **The firm** (ISO/IEC 27001:2022). §8 is the ISO Annex A Statement of Applicability (93 controls). §4 is the detailed Purview / Microsoft 365 control register that implements part of it. |
| **System in scope (RMF)** | Microsoft 365 tenant: Exchange Online, SharePoint Online, OneDrive, Teams, Windows endpoints (Intune/Defender onboarded), Microsoft 365 Copilot. Categorised with ISM/PSPF classification (up to **OFFICIAL: Sensitive**) and business impact; authorising official: Risk & Compliance partner. |
| **Licensing** | 24 users Microsoft 365 E5; 6 users (Finance, HR, BSO) Office 365 E3 + Microsoft 365 E5 Compliance (Purview Suite); Entra ID P2; 30 staff + 2 break-glass. O365 E3 users lack Intune / Entra P1; Copilot-linked Purview rights need a Microsoft 365 Copilot licence. |
| **Frameworks (only these 8)** | ISO/IEC 27001:2022 (management system) · NIST SP 800-37 r2 (process) · NIST SP 800-53 r5.2.0 (mapping key) · ASD ISM Sept 2026 (Australian selection basis) · ASD Essential Eight → ASD Essentials (baseline) · OAIC — Privacy Act APPs, NDB, TFN Rule (obligation) · APRA CPS 234 (client obligation, by contract) · NIST CSF 2.0 (reporting). Model: `.claude/knowledgebase/framework-operating-model.md`. |
| **Legal drivers** | Laws that explain *why* a control exists — not mapped or assessed (§2c). |
| **Status key** | Planned → Configured (built and tested) → Evidenced (evidence filed) · Partially configured where part of the control is built. |

> Lab document. General guidance, not legal advice. Retention periods and legal obligations must be confirmed with the firm's legal/risk function before production use.

**How to read §4.** Each row has **one SP 800-53 anchor**. **✓** after a CSF subcategory or ISO Annex A control means NIST's own crosswalk data (`data/csf/csf-2.0_core.tsv`) links it to that anchor — ISO via CSF (two-hop), pending NIST's direct 800-53↔ISO crosswalk (OLIR 155). Items without ✓ are analyst mappings. ISM is cited only where an ISM control exists; ISM↔800-53, OAIC and CPS 234 links are analyst mappings. E8 = Essential Eight maturity tags carried by the ISM control.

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

---

## 2. Frameworks, obligations and legal drivers

### 2a. Frameworks in scope (the only 8)

| Framework | Role | Where it shows up |
|---|---|---|
| ISO/IEC 27001:2022 | Management system for the firm; cl. 6.1.3 SoA | §8 Annex A SoA; ISMS documents |
| NIST SP 800-37 r2 (RMF) | Lifecycle for the M365 system, tailored for a private firm | §4.12 |
| NIST SP 800-53 r5.2.0 | Mapping key — one anchor per control | §4 anchor column |
| ASD ISM (Sept 2026) | Australian selection basis at OFFICIAL: Sensitive | §4 ISM column |
| ASD Essential Eight → ASD Essentials | Technical baseline (adjacent to Purview) | §4.13 |
| OAIC (Privacy Act APPs, NDB scheme, TFN Rule 2015) | Legal obligation | §2b; §4 OAIC column |
| APRA CPS 234 | APRA-regulated clients' obligation, reaching the firm by contract (CPG 234) | §2b; §4 CPS 234 entries |
| NIST CSF 2.0 | Outcomes and board reporting | §4 CSF column; §4.11 coverage map |

### 2b. Obligations (mapped to rows as analyst mappings)

| Obligation | Requirement (summary) |
|---|---|
| APP 1 / 1.7–1.9 | Open and transparent management of personal information; automated-decision transparency in privacy policies (from 10 Dec 2026) |
| APP 8 | Cross-border disclosure — reasonable steps so overseas recipients don't breach the APPs |
| APP 11.1 / 11.2 / 11.3 | Protect personal information; destroy/de-identify when no longer needed; reasonable steps include technical and organisational measures (from 11 Dec 2024) |
| NDB scheme (Pt IIIC) | Assess a suspected eligible data breach within 30 days; notify OAIC and individuals |
| TFN Rule 2015 | Use TFNs only for permitted purposes; protect; destroy when no longer needed |
| CPS 234 (client) | Client classifies assets incl. those held by third parties by criticality and sensitivity (para 20); assesses the firm's capability (para 16); tests controls; notifies APRA within 72 h (material incident) / 10 business days (material control weakness not expected to be remediated promptly) |

### 2c. Legal drivers (why controls exist — not mapped or assessed)

| Law / standard | Drives |
|---|---|
| Corporations Act Pt 7.10 (insider trading; s1043F Chinese wall) | *Deal – Inside Information* label; Information Barriers (SoA-17) |
| Corporations Act s286, s307B; ASA 230; ASQM 1 / APES 320 | 7-year records; locked audit files; quality management (SoA-22, 23, 29, 42) |
| ITAA 1936 s262A / TAA 1953 | 5-year tax records (SoA-23) |
| AML/CTF Act s123 (tipping off), Tranche 2 | *AML-SMR* label; AML/KYC retention (SoA-21, 23) |
| TASA 2009 s30-10; APES 110 s114 and Pt 4A | Client confidentiality; independence (SoA-01, 09, 17, 18) |
| PSPF (through government contracts) | OFFICIAL / OFFICIAL: Sensitive markings (SoA-04–07, 14, 46) |
| Cyber Security Act 2024 | 72-h ransomware-payment reporting (SoA-35) |
| Privacy Act statutory tort | Privacy controls generally |

Removed in v0.2 (outside the 8 frameworks): SOC 2; GDPR / NZ Privacy Act; CPS 230; ISO 27002; NIST 800-53 Moderate/Privacy baseline selection (selection now follows ISM at OFFICIAL: Sensitive plus risk).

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

---

## 4. Control register (Purview / Microsoft 365)

### 4.1 Classification and labelling

| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SoA-01 | Information classified and labelled | AC-16 | no ISM equivalent | ID.AM-05, PR.AA-05 ✓, PR.DS-01 | A.5.12 ✓, A.5.13 ✓ | APP 11.1 | TASA s30-10; APES 110 s114 | Label taxonomy (§3); content markings; Office label bar | Full | BP | `Get-Label`, `Get-LabelPolicy` export | Configured |
| SoA-02 | Labels mandatory | AC-16(06) | no ISM equivalent | ID.AM-05, GV.PO-01 | A.5.13 ✓ | — | — | Mandatory labelling on Office files and email | Full | BP | Label policy settings | Configured |
| SoA-03 | Automatic classification of high-risk data | AC-16(01) | no ISM equivalent | ID.AM-05, ID.AM-07 | A.5.12 ✓, A.5.13 ✓ | APP 11.1; TFN Rule | — | Service-side auto-labelling of SPO/ODB for TFN, Medicare, bank account, passport and driver licence SITs → *Confidential \ Client* | Full | E5 | `Get-AutoSensitivityLabelPolicy`; simulation results | Planned |
| SoA-04 | Label downgrades controlled | AC-16(02) | ISM-1089 | PR.AA-05 ✓, DE.CM-03 | A.5.13 | — | PSPF | Justification required to lower or remove a label (audited); DLP rule detects a higher marking in the body | **Partial** — downgrade with justification is still possible | BP | Activity explorer LabelChanged with justification | Partially configured |
| SoA-05 | Email marking reflects highest sensitivity | AC-16 | ISM-0270 | ID.AM-05, PR.DS-02 | A.5.13 ✓ | — | PSPF | Inherit label from attachments; label recommendations | Full | BP / E5 | Label policy; test email headers | Planned |
| SoA-06 | No automatic insertion of markings into email | AC-16 | ISM-0271 | GV.OC-03, ID.AM-05 | A.5.13 ✓ | — | PSPF | Gov label policy has **no default email label**; client-side auto-labelling set to *recommend* | Full (if configured as stated) | BP | Gov label policy export | Configured |
| SoA-07 | Only authorised markings selectable | AC-16 | ISM-0272 | PR.AA-05 ✓, GV.OC-03 | A.5.13, A.5.15 ✓ | — | PSPF | No PROTECTED/SECRET/TS labels exist in the tenant; OFFICIAL and OFFICIAL: Sensitive published only to the gov-engagement group (`lbl-gov-cleared`) | Full | BP | Label policy scope export | Configured |
| SoA-08 | Know where sensitive data is | CM-12 | no ISM equivalent | ID.AM-07 ✓ | A.5.9 ✓ | APP 1.2 | — | Content explorer, data classification, DSPM *Discover sensitive data*, custom SIT for client codes | Full (M365) | BP / E5 | Content explorer export; DSPM report | Planned |

### 4.2 Data loss prevention and information flow

| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SoA-09 | Prevent unauthorised disclosure of client data | AC-04 | no ISM equivalent | PR.DS-02, PR.DS-10 ✓, DE.CM-09 ✓ | A.8.12, A.5.14 ✓ | APP 11.1 | TASA s30-10; APES 110 s114 | DLP on EXO/SPO/ODB: block external send/share of *Confidential* labels and TFN/financial SITs; override with justification for *Confidential \ Client* only | Full | BP | `Get-DlpCompliancePolicy`/`Rule`; DLP alerts | Planned |
| SoA-10 | TFNs not disclosed outside authorised purposes | AC-04 | no ISM equivalent | PR.DS-02, GV.OC-03 | A.8.12 | TFN Rule | — | Dedicated DLP policy: TFN (high confidence, ≥1) → block external, no override; notify the privacy officer | Full | BP | DLP rule export; test match | Planned |
| SoA-11 | Teams chat and channel DLP | AC-04 | no ISM equivalent | PR.DS-10 ✓, PR.DS-02 | A.8.12 | APP 11.1 | — | DLP policy extended to Teams | Full | E5 | Policy location export | Planned |
| SoA-12 | Endpoint exfiltration control (USB, print, cloud upload, copy-paste) | MP-07 | ISM-1187, ISM-1586 | PR.DS-10, PR.DS-01, DE.CM-09 | A.8.12 ✓, A.7.10 ✓ | APP 11.1 | — | Endpoint DLP: block USB and personal cloud for *Confidential* and above; audit printing | Full | E5 | Endpoint DLP settings; Activity explorer events | Planned |
| SoA-13 | Exports that fail checks are quarantined | AC-04 | ISM-1779 | PR.DS-02, DE.CM-09 ✓ | A.8.12 | — | — | EXO DLP → hosted quarantine; SPO restrict access | Partial (no unified endpoint release workflow) | BP / E5 | Quarantine records | Planned |
| SoA-14 | Block and report emails with inappropriate markings | AC-04 | ISM-0565, ISM-1023 | PR.DS-02, DE.CM-09 ✓, DE.AE-06 | A.8.12, A.5.14 ✓ | — | PSPF | DLP policy *EXO - Government protective markings* R2 (header) and R4 (subject): `SEC=PROTECTED`/`SECRET`/`TOP SECRET`, any direction → block, NDR to sender, high-severity incident report to Security, who notify the intended recipient (ISM-1023) | Partial — recipient notification for blocked inbound mail is a manual Security step | BP | Rule export; test NDR | Planned |
| SoA-15 | Anonymous / public sharing controlled | AC-22 | no ISM equivalent | PR.AA-05, PR.DS-01 | A.5.14 ✓, A.5.15 ✓ | APP 11.1 | — | DLP on "Anyone" links for labelled content; DSPM oversharing assessment | Partial | BP / E5 | DSPM assessment | Planned |
| SoA-16 | Cross-border PII disclosure controlled | AC-04 | no ISM equivalent | PR.DS-02, GV.OC-03 | A.5.14 ✓ | APP 8 | — | DLP using EU national-ID SITs → block external send to non-approved domains | Partial | BP | DLP rule | Planned |

### 4.3 Ethical walls, confidentiality and insider risk

| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SoA-17 | Ethical walls between audit and advisory / deal teams | AC-04 | no ISM equivalent | PR.AA-05, PR.IR-01 ✓ | A.5.15 ✓, A.8.3 ✓ | — | Corporations Act Pt 7.10 (s1043F); APES 110 Pt 4A | **Information Barriers**: segments *Audit*, *Advisory-Deals*, *Tax*; policies block chat, calls and SharePoint sharing between conflicting segments | Full (Teams/SPO/ODB) | E5 | `Get-InformationBarrierPolicy`; policy application status | Planned |
| SoA-18 | Engagement data restricted to the engagement team | AC-03 | ISM-1852 | PR.AA-05 ✓, PR.DS-01 | A.5.15 ✓, A.8.3 ✓ | APP 11.1 | TASA s30-10; APES 110 s114 | Encrypted *Engagement Restricted* label; container labels (private, no guests) on engagement Teams | Partial (core permissions are Entra/SharePoint) | BP | Label encryption settings; site label report | Planned |
| SoA-19 | Insider threat programme | PM-12 | ISM-1625 | ID.RA-03 ✓, DE.CM-03 | A.8.16 ✓ | — | — | IRM policies: *Data theft by departing users* (HR connector), *Data leaks*, *Risky AI usage*; pseudonymisation on | Supporting (programme is organisational) | E5 | IRM policy screenshots | Planned |
| SoA-20 | Access suspended when risky behaviour detected | AC-02(13) | ISM-1591 | DE.CM-03 ✓, RS.MI-01 | A.5.18 ✓ | — | — | Adaptive Protection → Entra Conditional Access (block at *Elevated* risk) + stricter DLP | Partial (needs Entra CA) | E5 + Entra P2 | Adaptive Protection config; CA policy | Planned |
| SoA-21 | SMR information not disclosed | AC-03 | no ISM equivalent | PR.AA-05 ✓, DE.CM-03, GV.OC-03 | A.5.15 ✓, A.8.3 ✓ | — | AML/CTF Act s123 | *Highly Restricted \ AML-SMR* label (AML team only, no forward); Communication Compliance policy for SMR keywords to clients | Partial | BP / E5 | Label + CC policy export | Planned |

### 4.4 Records, retention and disposal

| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SoA-22 | Audit working papers retained 7 years and immutable after file assembly | SI-12 | no ISM equivalent | ID.AM-08 ✓, PR.DS-01 | A.5.33 ✓ | — | Corporations Act s307B; ASA 230 | Event-based retention label *Audit File – 7y* (event: auditor's report signed + 60 days), declared as **record**; file plan | Full | E5 | `Get-ComplianceTag`; file plan export | Planned |
| SoA-23 | Financial, tax and AML records retained | SI-12 | no ISM equivalent | ID.AM-08 ✓, GV.OC-03 | A.5.33 | — | Corporations Act s286; ITAA 1936 s262A; AML/CTF Act | Retention labels: *Tax Records – 5y*, *Client Financial – 7y*, *AML KYC – 7y* (after relationship ends); auto-apply by SIT/trainable classifier | Full | E5 (auto-apply) | Labels + auto-apply policies | Planned |
| SoA-24 | PII and TFNs destroyed when no longer needed | SI-12(03) | no ISM equivalent | ID.AM-08 ✓ | A.8.10 | APP 11.2; TFN Rule | — | Disposition review at end of retention; proof of disposition; priority cleanup for over-retained TFNs | Full | E5 | Disposition history export | Planned |
| SoA-25 | Baseline retention for email and Teams | SI-12 | no ISM equivalent | ID.AM-08 ✓ | A.5.33 | APP 11.2 | — | Adaptive-scope retention policies: email 7y, Teams chat 2y, Copilot interactions 1y | Full | E5 (adaptive) | `Get-RetentionCompliancePolicy` | Planned |
| SoA-26 | Backups | CP-09 | ISM-1511 (E8 ML1,ML2,ML3) | PR.DS-11 ✓ | A.8.13 ✓ | — | — | **Not met by retention** — Microsoft 365 Backup or third-party backup | Adjacent | — | Backup product evidence | Planned |

### 4.5 Logging, monitoring and investigation

| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SoA-27 | Security events logged with required fields | AU-02 | ISM-0585, ISM-1566 | PR.PS-04 ✓, DE.CM-03, DE.CM-09 | A.8.15 ✓ | NDB (evidence) | — | Unified audit log on; Audit (Premium) high-value events (MailItemsAccessed, Send, SearchQueryInitiated) | Full (M365) | BP / E5 | `Get-AdminAuditLogConfig`; sample records | Planned |
| SoA-28 | Logs searchable ≥ 12 months | AU-11 | ISM-1988 | PR.PS-04 ✓ | A.8.15 ✓ | — | — | Audit (Premium) 1-year retention policy covering all record types | Full with Premium (BP alone = 180 days, **fails**) | E5 | `Get-UnifiedAuditLogRetentionPolicy` | Planned |
| SoA-29 | Longer log retention (7 years for audit-file access trail) | AU-11 | ISM-1989 | PR.PS-04 ✓, GV.OC-03 | A.8.15 ✓ | — | Corporations Act s307B; ASA 230 | 10-year audit retention add-on **or** export to Sentinel/data lake | Partial (add-on not in lab) | Add-on / Azure | Export pipeline config | Planned |
| SoA-30 | Logs protected | AU-09 | ISM-1985, ISM-1815 (E8 ML2,ML3) | PR.PS-04, PR.DS-01 | A.8.15 ✓ | — | — | Audit roles via Purview RBAC + PIM; UAL is append-only | Full / Inherited | BP + Entra P2 | Role group membership | Planned |
| SoA-31 | Central logging and review | AU-06 | ISM-1405 | DE.AE-02 ✓, DE.AE-03 ✓ | A.8.16 ✓ | — | — | UAL + Defender XDR; Sentinel for organisation-wide logs; monthly review procedure | Partial / Adjacent | BP | Review records | Planned |
| SoA-32 | Data spill / breach response | IR-09 | ISM-0133 | RS.MA-01, RS.MI-01, RS.AN-08, RS.CO-02, ID.IM-04 | A.5.26 ✓ | NDB 30-day assessment; APP 11.1 | — | Identify (Content search, Activity explorer), contain (restrict access, purge, revoke encryption), assess scope for the NDB 30-day assessment | Full | BP / E5 | Spill runbook test record | Planned |
| SoA-33 | Evidence integrity for investigations | IR-04 | ISM-0138 | RS.AN-06 ✓, RS.AN-07 ✓ | A.5.28 ✓ | NDB | — | eDiscovery (Premium) cases, holds, review sets, audited export | Partial | E5 | Case audit trail | Planned |
| SoA-34 | Incident monitoring | IR-05 | ISM-1228 (E8 ML2,ML3) | RS.MA-02 ✓, RS.MA-03 ✓, DE.AE-08 | A.5.25 ✓ | CPS 234 (72-h notification support) | — | DLP and IRM alerts → Defender XDR incident queue | Partial | BP / E5 | Alert export | Planned |
| SoA-35 | Incident register; ransomware payment reporting | IR-06 | ISM-0125 | RS.CO-02 ✓, GV.OC-03 | A.5.24 ✓, A.6.8 ✓ | NDB; CPS 234 (72-h notification support) | Cyber Security Act 2024 (ransomware payments) | Register and reporting are ITSM/procedural; Purview provides evidence | Supporting | — | Register | Planned |

### 4.6 Encryption

| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SoA-36 | Data encrypted at rest | SC-28 | ISM-1080 | PR.DS-01 ✓ | A.8.24 | APP 11.1 | — | Microsoft service encryption (inherited) + label encryption (AES-256) for Restricted labels | Inherited + Full | BP | Microsoft IRAP report (Service Trust Portal); label config | Planned |
| SoA-37 | Data encrypted in transit and to external recipients | SC-08 | ISM-0469 | PR.DS-02 ✓ | A.8.24 ✓, A.5.14 ✓ | APP 11.1; CPS 234 (client data) | — | TLS (inherited); Microsoft Purview Message Encryption for external client email | Inherited / Partial | BP | OME config | Planned |
| SoA-38 | Cloud provider assessed | SA-09 | ISM-1570 | GV.SC-07 ✓ | A.5.23 | — | — | Microsoft 365 IRAP PROTECTED assessment | Inherited | — | IRAP report reference | Planned |

### 4.7 AI and Copilot

| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SoA-39 | AI only sees data the user is entitled to | AC-03 | ISM-2093 | PR.AA-05 ✓, PR.DS-10 ✓ | A.5.15 ✓ | APP 11.1 | — | Copilot honours label encryption (EXTRACT right); DSPM oversharing remediation before Copilot rollout | Partial | BP / E5 | DSPM assessment | Planned |
| SoA-40 | AI blocks sensitive data exposure | AC-04 | ISM-2094 | PR.DS-10 ✓, PR.DS-02 | A.8.12 | APP 11.1; TFN Rule; APP 1.7-1.9 (supporting) | — | DLP for Copilot: block processing of *Highly Restricted* labels and TFN prompts; Edge inline DLP for third-party AI | Partial | E5 / PAYG | DLP policy export | Planned |
| SoA-41 | AI chat content deleted per policy | SI-12 | ISM-2123 | ID.AM-08 ✓ | A.8.10 | APP 11.2 | — | Retention policy on Copilot interactions with a delete action | Supporting | BP | Retention policy | Planned |

### 4.8 Governance and assurance

| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SoA-42 | Continuous compliance monitoring | CA-07 | no ISM equivalent | GV.OV-03, ID.IM-01 ✓ | A.5.36 | — | ASQM 1 | Compliance Manager assessments: ISO 27001:2022, Australian Privacy Act, Essential Eight; DSPM posture | Supporting | BP / E5 | Assessment export | Planned |
| SoA-43 | PII inventory and special categories | PM-05(01) | no ISM equivalent | ID.AM-07 | A.5.34 | APP 1; APP 11 | — | Content explorer by PII SITs; health-information SITs → *Confidential* | Supporting / Partial | BP | Content explorer report | Planned |
| SoA-44 | Information assets classified by sensitivity **and criticality** | RA-02 | no ISM equivalent | ID.AM-05 ✓, ID.AM-07, GV.RR-02 | A.5.9 ✓, A.5.12 ✓ | CPS 234 para 20 (client) | — | [Information Asset Register](Information-Asset-Register.md): 17 assets with C/I/A ratings, criticality, minimum label, retention label, owner. Purview carries sensitivity; register carries criticality. | Supporting (register is organisational; Purview implements the sensitivity half) | — | Register v0.1 + annual review record | Configured (v0.1 drafted) |

### 4.9 Additions from CPS 234 / ISM review (2026-11-28)

| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SoA-45 | APRA-regulated client data identifiable and reportable | AC-16 | no ISM equivalent | ID.AM-05, ID.AM-07, GV.OC-03 | A.5.12 ✓ | CPS 234 para 20 (client) | — | Sublabel *Confidential \ Regulated Client (APRA)* (`FIRM-Conf-APRA`); quarterly Content/Activity explorer report filtered on this label for client assurance | Full (identification & reporting) | BP | `Get-Label FIRM-Conf-APRA`; quarterly report | Partially configured |
| SoA-46 | Government-marked email doesn't reach staff without a clearance | AC-04 | ISM-0133 | PR.DS-02, PR.AA-05, DE.CM-09 ✓ | A.8.12, A.5.14 ✓ | — | PSPF (need-to-know) | DLP policy *EXO - Government protective markings*: R1 OFFICIAL: Sensitive → warn (policy tip + recipient banner + incident); R3 inbound external `X-Protective-Marking` OFFICIAL:Sensitive → warn banner + incident. (PROTECTED and above are blocked outright by R2/R4, SoA-14.) "Cleared" = `lbl-gov-cleared` | Partial — R3 depends on the agency sending the x-header; mixed cleared/uncleared recipient lists need testing | E5 (label conditions) | `Get-DlpComplianceRule`; simulation results; test NDR | Planned |

### 4.10 Additions from NIST CSF 2.0 review (2026-11-29)

| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) | Purview implementation | Coverage | Licence | Evidence | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SoA-47 | Staff know how to choose a label and handle each classification | AT-02 | ISM-0252 | PR.AT-01 ✓, PR.AT-02 | A.6.3 ✓ | APP 11.3 (organisational measures) | — | Label tooltips; label-policy custom help page linking to the handling guide; DLP policy tips at the point of sending. Role-based training for engagement leads, deal insiders, the AML team and government-engagement staff, with completion tracked in the LMS | Partial (training delivery is outside Purview) | BP | Label policy settings; training completion records | Planned |
| SoA-48 | Information classification and handling policy approved, communicated and reviewed | RA-01 | ISM-0888 | GV.PO-01 ✓, GV.PO-02 ✓ | A.5.1 ✓, A.5.10, A.5.12 | APP 11.3 (organisational measures) | — | Governance document (owner: Head of IT & Security; approved by the Risk & Compliance partner), linked from the label policy help page; reviewed annually alongside the Information Asset Register. Purview enforces it | Partial (document, not configuration) | — | Approved policy; review record | Planned |


### 4.11 NIST CSF 2.0 coverage map

Recomputed from the CSF column above. **35 of 106** subcategories are addressed by at least one row. This is a *coverage map*; to become a CSF Organizational Profile it needs Current and Target states and priorities per subcategory (follow-up). Outcomes not covered here belong to the ISMS, Entra, Intune, Defender, BC/DR and HR programmes.

| Category | Addressed here (SoA rows) | Not addressed here |
|---|---|---|
| **GV.OC** Organizational Context | GV.OC-03 (SoA-06, SoA-07, SoA-10, SoA-16, SoA-21, SoA-23, SoA-29, SoA-35, SoA-45) | GV.OC-01, GV.OC-02, GV.OC-04, GV.OC-05 |
| **GV.RM** Risk Management Strategy | — | GV.RM-01, GV.RM-02, GV.RM-03, GV.RM-04, GV.RM-05, GV.RM-06, GV.RM-07 |
| **GV.RR** Roles, Responsibilities, and Authorities | GV.RR-02 (SoA-44) | GV.RR-01, GV.RR-03, GV.RR-04 |
| **GV.PO** Policy | GV.PO-01 (SoA-02, SoA-48)<br>GV.PO-02 (SoA-48) | — |
| **GV.OV** Oversight | GV.OV-03 (SoA-42) | GV.OV-01, GV.OV-02 |
| **GV.SC** Cybersecurity Supply Chain Risk Management | GV.SC-07 (SoA-38) | GV.SC-01, GV.SC-02, GV.SC-03, GV.SC-04, GV.SC-05, GV.SC-06, GV.SC-08, GV.SC-09, GV.SC-10 |
| **ID.AM** Asset Management | ID.AM-05 (SoA-01, SoA-02, SoA-03, SoA-05, SoA-06, SoA-44, SoA-45)<br>ID.AM-07 (SoA-03, SoA-08, SoA-43, SoA-44, SoA-45)<br>ID.AM-08 (SoA-22, SoA-23, SoA-24, SoA-25, SoA-41) | ID.AM-01, ID.AM-02, ID.AM-03, ID.AM-04 |
| **ID.RA** Risk Assessment | ID.RA-03 (SoA-19) | ID.RA-01, ID.RA-02, ID.RA-04, ID.RA-05, ID.RA-06, ID.RA-07, ID.RA-08, ID.RA-09, ID.RA-10 |
| **ID.IM** Improvement | ID.IM-01 (SoA-42)<br>ID.IM-04 (SoA-32) | ID.IM-02, ID.IM-03 |
| **PR.AA** Identity Management, Authentication, and Access Control | PR.AA-05 (SoA-01, SoA-04, SoA-07, SoA-15, SoA-17, SoA-18, SoA-21, SoA-39, SoA-46) | PR.AA-01, PR.AA-02, PR.AA-03, PR.AA-04, PR.AA-06 |
| **PR.AT** Awareness and Training | PR.AT-01 (SoA-47)<br>PR.AT-02 (SoA-47) | — |
| **PR.DS** Data Security | PR.DS-01 (SoA-01, SoA-12, SoA-15, SoA-18, SoA-22, SoA-30, SoA-36)<br>PR.DS-02 (SoA-05, SoA-09, SoA-10, SoA-11, SoA-13, SoA-14, SoA-16, SoA-37, SoA-40, SoA-46)<br>PR.DS-10 (SoA-09, SoA-11, SoA-12, SoA-39, SoA-40)<br>PR.DS-11 (SoA-26) | — |
| **PR.PS** Platform Security | PR.PS-04 (SoA-27, SoA-28, SoA-29, SoA-30) | PR.PS-01, PR.PS-02, PR.PS-03, PR.PS-05, PR.PS-06 |
| **PR.IR** Technology Infrastructure Resilience | PR.IR-01 (SoA-17) | PR.IR-02, PR.IR-03, PR.IR-04 |
| **DE.CM** Continuous Monitoring | DE.CM-03 (SoA-04, SoA-19, SoA-20, SoA-21, SoA-27)<br>DE.CM-09 (SoA-09, SoA-12, SoA-13, SoA-14, SoA-27, SoA-46) | DE.CM-01, DE.CM-02, DE.CM-06 |
| **DE.AE** Adverse Event Analysis | DE.AE-02 (SoA-31)<br>DE.AE-03 (SoA-31)<br>DE.AE-06 (SoA-14)<br>DE.AE-08 (SoA-34) | DE.AE-04, DE.AE-07 |
| **RS.MA** Incident Management | RS.MA-01 (SoA-32)<br>RS.MA-02 (SoA-34)<br>RS.MA-03 (SoA-34) | RS.MA-04, RS.MA-05 |
| **RS.AN** Incident Analysis | RS.AN-06 (SoA-33)<br>RS.AN-07 (SoA-33)<br>RS.AN-08 (SoA-32) | RS.AN-03 |
| **RS.CO** Incident Response Reporting and Communication | RS.CO-02 (SoA-32, SoA-35) | RS.CO-03 |
| **RS.MI** Incident Mitigation | RS.MI-01 (SoA-20, SoA-32) | RS.MI-02 |
| **RC.RP** Incident Recovery Plan Execution | — | RC.RP-01, RC.RP-02, RC.RP-03, RC.RP-04, RC.RP-05, RC.RP-06 |
| **RC.CO** Incident Recovery Communication | — | RC.CO-03, RC.CO-04 |


### 4.12 RMF lifecycle (NIST SP 800-37 r2, tailored for a private Australian firm)

| Step | What happens here | Evidence |
|---|---|---|
| Prepare | ISMS context, roles, risk appetite (ISO cl. 4–6); this SoA | ISMS documents |
| Categorize | M365 tenant categorised by ISM/PSPF classification (up to OFFICIAL: Sensitive) and business impact — not FIPS 199 | Categorisation record; Information Asset Register |
| Select | ISM controls at OFFICIAL: Sensitive + E8/Essentials + risk → rows in §4, each with one SP 800-53 anchor | This SoA |
| Implement | Scripts in `entra/`, `purview/` | Script outputs, configuration exports |
| Assess | Each control evidenced once (exports, screenshots, tests) and reused for ISO, CSF and client CPS 234 assurance | `deliverables/evidence/` |
| Authorize | Risk-based decision by the **Risk & Compliance partner** | Authorisation record |
| Monitor | Compliance Manager, Audit, DSPM; quarterly review against new ISM releases | Monitoring reports |

### 4.13 Essential Eight (adjacent baseline — outside Purview)

Interim baseline: **Essential Eight Maturity Model (Nov 2023)**. Target state: **ASD Essentials for enterprise IT** (launched 15 Oct 2026; priority phases, no maturity levels; E8 ratings don't convert; ASD has signalled E8 retirement within ~2 years). Not legally required for a private firm — the target comes from government contracts. Decision needed: date to move to Essentials.

| Strategy | Owner | Interim target | Status |
|---|---|---|---|
| Application control | IT & Security (Intune / Defender) | ML1 (confirm per contracts) | Planned |
| Patch applications | IT & Security (Intune) | ML1 | Planned |
| Configure Microsoft Office macro settings | IT & Security (Intune) | ML1 | Planned |
| User application hardening | IT & Security (Intune) | ML1 | Planned |
| Restrict administrative privileges | IT & Security (Entra PIM) | ML1 | Planned |
| Patch operating systems | IT & Security (Intune / Autopatch) | ML1 | Planned |
| Multi-factor authentication | IT & Security (Entra) | ML1 | Planned |
| Regular backups | IT & Security (Microsoft 365 Backup — see SoA-26) | ML1 | Planned |

---

## 5. Exclusions (not applicable or outside Purview scope)

| Control area | Reason |
|---|---|
| ISM controls applicable only to PROTECTED, SECRET or TOP SECRET systems (e.g. ISM-0269) | The firm's systems are authorised up to OFFICIAL: Sensitive only. PROTECTED engagement work is performed in the agency's own systems. Revisit if a contract requires the firm to hold PROTECTED data (needs IRAP assessment, cleared staff, PROTECTED label set) |
| Essential Eight technical controls (application control, patching, macros, MFA, backups) | Adjacent: Intune, Defender, Entra, backup. Track in a separate E8 assessment. |
| ISM-0947 media sanitisation; physical security (PE family) | Not a Purview capability |
| NIST SI-19 de-identification | No Purview capability; handled by a data platform or manual process |
| Identity lifecycle (ISM-0430/1404/1648) | Adjacent: Entra ID Governance |

---

---

## 6. Gaps and decisions needed

| # | Gap | Impact | Recommended action |
|---|---|---|---|
| G1 | ISM-1089 label downgrade can't be hard-blocked | Residual risk on gov-client email | Accept with DLP compensating rule; record in risk register |
| G2 | 7-year log retention (SoA-29) | Can't evidence the full access trail for audit files | Link Azure and stream audit to Sentinel / data lake, or document as a production-only requirement |
| G3 | Trial licences expire | Audit history, IRM and Information Barriers stop working | Record trial end dates; capture evidence before expiry; evidence at config level for 12-month controls |
| G4 | Information Barriers needs Entra attributes (department/segment) | Ethical walls fail if attributes are missing | Populate a `Department` or custom attribute for all 30 staff (2 break-glass excluded) before IB policy application |
| G5 | Records retention periods need legal sign-off | Wrong period = breach of s307B / APP 11.2 | Confirm with (simulated) Risk & Legal; document a retention schedule |
| G6 | Backup not addressed by Purview | ISM-1511 / CP-09 | Microsoft 365 Backup (PAYG) or out of scope for the lab |

---

## 7. Suggested build order

1. Assign E5/Purview Suite licences → enable Audit (Premium) 1-year policy (SoA-27/28), because audit history only accumulates from the day it starts.
2. Labels and label policies (SoA-01–07, 45) — `purview/01-New-SensitivityLabels.ps1`; then enable container labels for Teams/sites (SoA-18) — `entra/03-Enable-ContainerLabels.ps1`
3. Gov-marking DLP (SoA-46) — `purview/02-New-GovMarkingDLP.ps1`; then custom SITs (client codes) + DLP (SoA-09–16)
4. Retention labels and file plan (SoA-22–25)
5. Entra attributes → Information Barriers (SoA-17)
6. IRM + Adaptive Protection (SoA-19–20)
7. Copilot DSPM/DLP (SoA-39–41)
8. Compliance Manager assessments + evidence collection (SoA-42, §4 evidence column)

---


## 8. ISO/IEC 27001:2022 Annex A — Statement of Applicability (cl. 6.1.3)

All 93 Annex A controls for the firm-wide ISMS. Titles only (the standard's text is copyright). Purview rows implement the controls they are listed against; everything else is owned by the programme shown. Exclusions rest on the lab assumption that the firm does no in-house software development.

| Annex A | Title | Included | Justification / implementation | Purview rows | Owner | Status |
|---|---|---|---|---|---|---|
| A.5.1 | Policies for information security | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-48 | Purview programme (IT & Security) | Planned |
| A.5.2 | Information security roles and responsibilities | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.3 | Segregation of duties | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.4 | Management responsibilities | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.5 | Contact with authorities | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.6 | Contact with special interest groups | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.7 | Threat intelligence | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Defender XDR threat intelligence) | Planned |
| A.5.8 | Information security in project management | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.9 | Inventory of information and other associated assets | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-08, SoA-44 | Purview programme (IT & Security) | Planned |
| A.5.10 | Acceptable use of information and other associated assets | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-48 | Purview programme (IT & Security) | Planned |
| A.5.11 | Return of assets | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.12 | Classification of information | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-01, SoA-03, SoA-44, SoA-45, SoA-48 | Purview programme (IT & Security) | Partially configured |
| A.5.13 | Labelling of information | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-01, SoA-02, SoA-03, SoA-04, SoA-05, SoA-06, SoA-07 | Purview programme (IT & Security) | Partially configured |
| A.5.14 | Information transfer | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-09, SoA-14, SoA-15, SoA-16, SoA-37, SoA-46 | Purview programme (IT & Security) | Planned |
| A.5.15 | Access control | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-07, SoA-15, SoA-17, SoA-18, SoA-21, SoA-39 | Purview programme (IT & Security) | Partially configured |
| A.5.16 | Identity management | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra ID) | Planned |
| A.5.17 | Authentication information | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra ID) | Planned |
| A.5.18 | Access rights | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-20 | Purview programme (IT & Security) | Planned |
| A.5.19 | Information security in supplier relationships | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.20 | Addressing information security within supplier agreements | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.21 | Managing information security in the ICT supply chain | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.22 | Monitoring, review and change management of supplier services | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.23 | Information security for use of cloud services | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-38 | Purview programme (IT & Security) | Planned |
| A.5.24 | Information security incident management planning and preparation | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-35 | Purview programme (IT & Security) | Planned |
| A.5.25 | Assessment and decision on information security events | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-34 | Purview programme (IT & Security) | Planned |
| A.5.26 | Response to information security incidents | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-32 | Purview programme (IT & Security) | Planned |
| A.5.27 | Learning from information security incidents | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.28 | Collection of evidence | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-33 | Purview programme (IT & Security) | Planned |
| A.5.29 | Information security during disruption | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.30 | ICT readiness for business continuity | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.31 | Legal, statutory, regulatory and contractual requirements | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.32 | Intellectual property rights | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.33 | Protection of records | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-22, SoA-23, SoA-25 | Purview programme (IT & Security) | Planned |
| A.5.34 | Privacy and protection of PII | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-43 | Purview programme (IT & Security) | Planned |
| A.5.35 | Independent review of information security | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.5.36 | Compliance with policies, rules and standards for information security | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-42 | Purview programme (IT & Security) | Planned |
| A.5.37 | Documented operating procedures | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | ISMS - Risk & Compliance partner | Planned |
| A.6.1 | Screening | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | HR + ISMS | Planned |
| A.6.2 | Terms and conditions of employment | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | HR + ISMS | Planned |
| A.6.3 | Information security awareness, education and training | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-47 | Purview programme (IT & Security) | Planned |
| A.6.4 | Disciplinary process | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | HR + ISMS | Planned |
| A.6.5 | Responsibilities after termination or change of employment | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | HR + ISMS | Planned |
| A.6.6 | Confidentiality or non-disclosure agreements | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | HR + ISMS | Planned |
| A.6.7 | Remote working | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | HR + IT & Security (Intune) | Planned |
| A.6.8 | Information security event reporting | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-35 | Purview programme (IT & Security) | Planned |
| A.7.1 | Physical security perimeters | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.2 | Physical entry | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.3 | Securing offices, rooms and facilities | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.4 | Physical security monitoring | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.5 | Protecting against physical and environmental threats | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.6 | Working in secure areas | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.7 | Clear desk and clear screen | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.8 | Equipment siting and protection | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.9 | Security of assets off-premises | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.10 | Storage media | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-12 | Purview programme (IT & Security) | Planned |
| A.7.11 | Supporting utilities | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.12 | Cabling security | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.13 | Equipment maintenance | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | Facilities | Planned |
| A.7.14 | Secure disposal or re-use of equipment | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Intune wipe) + Facilities | Planned |
| A.8.1 | User endpoint devices | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.2 | Privileged access rights | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.3 | Information access restriction | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-17, SoA-18, SoA-21 | Purview programme (IT & Security) | Planned |
| A.8.4 | Access to source code | No | No in-house software development; no source code held (revisit if this changes) | — | IT & Security (Entra / Intune / Defender) | Excluded |
| A.8.5 | Secure authentication | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.6 | Capacity management | Yes | Microsoft-operated capacity (inherited); tenant quotas monitored by IT | — | IT & Security (Entra / Intune / Defender) | Inherited |
| A.8.7 | Protection against malware | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.8 | Management of technical vulnerabilities | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.9 | Configuration management | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.10 | Information deletion | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-24, SoA-41 | Purview programme (IT & Security) | Planned |
| A.8.11 | Data masking | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.12 | Data leakage prevention | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-09, SoA-10, SoA-11, SoA-12, SoA-13, SoA-14, SoA-40, SoA-46 | Purview programme (IT & Security) | Planned |
| A.8.13 | Information backup | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-26 | Purview programme (IT & Security) | Planned |
| A.8.14 | Redundancy of information processing facilities | Yes | Microsoft-operated redundancy (inherited; Microsoft IRAP report) | — | IT & Security (Entra / Intune / Defender) | Inherited |
| A.8.15 | Logging | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-27, SoA-28, SoA-29, SoA-30 | Purview programme (IT & Security) | Planned |
| A.8.16 | Monitoring activities | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-19, SoA-31 | Purview programme (IT & Security) | Planned |
| A.8.17 | Clock synchronization | Yes | Microsoft-operated time source (inherited) | — | IT & Security (Entra / Intune / Defender) | Inherited |
| A.8.18 | Use of privileged utility programs | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.19 | Installation of software on operational systems | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.20 | Networks security | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.21 | Security of network services | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.22 | Segregation of networks | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.23 | Web filtering | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.24 | Use of cryptography | Yes | Implemented in Microsoft Purview / M365 (see rows) | SoA-36, SoA-37 | Purview programme (IT & Security) | Planned |
| A.8.25 | Secure development life cycle | No | No in-house software development (revisit if this changes) | — | IT & Security (Entra / Intune / Defender) | Excluded |
| A.8.26 | Application security requirements | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.27 | Secure system architecture and engineering principles | No | No in-house system engineering (revisit if this changes) | — | IT & Security (Entra / Intune / Defender) | Excluded |
| A.8.28 | Secure coding | No | No in-house software development (revisit if this changes) | — | IT & Security (Entra / Intune / Defender) | Excluded |
| A.8.29 | Security testing in development and acceptance | No | No in-house software development (revisit if this changes) | — | IT & Security (Entra / Intune / Defender) | Excluded |
| A.8.30 | Outsourced development | No | No outsourced software development (revisit if this changes) | — | IT & Security (Entra / Intune / Defender) | Excluded |
| A.8.31 | Separation of development, test and production environments | No | No development or test environments (revisit if this changes) | — | IT & Security (Entra / Intune / Defender) | Excluded |
| A.8.32 | Change management | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
| A.8.33 | Test information | No | No development testing, so no test information (revisit if this changes) | — | IT & Security (Entra / Intune / Defender) | Excluded |
| A.8.34 | Protection of information systems during audit testing | Yes | Required for the firm-wide ISMS; implemented outside Purview | — | IT & Security (Entra / Intune / Defender) | Planned |
