# ISM (September 2026) ↔ Microsoft Purview Mapping

Control IDs, wording and applicability extracted from **ISM OSCAL catalog v2026.09.4** (published 2026-09-03). Microsoft's own mapping (learn.microsoft.com/compliance/anz/pspf-ism-requirements) covers 14 controls and is based on ISM March 2025; this file extends it. Applicability: all controls below are NC, OS, P, S, TS unless shown. Coverage scale and licence abbreviations: see SKILL.md.

Structure note: the current ISM has **23 guidelines** (older material refers to 22). Event logging now sits under **Guidelines for security assurance → Security monitoring**; access control under **Guidelines for system access**.

---

## A. Protective markings - Guidelines for email → Email usage

| ISM | Requirement (short) | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| ISM-0270 | Email markings reflect the highest classification of subject, body and attachments | Label policy *inherit label from attachments*; mandatory labelling; label recommendations when SITs/markings detected in content; DLP rule detecting higher marking text in subject/body than applied label | Full | BP (recommendations: E5) |
| ISM-0271 | Marking tools do **not** automatically insert markings into emails | Mandatory labelling with **no default email label**; client-side auto-labelling set to **recommend** only; no service-side auto-labelling of outbound mail. (Auto-labelling inbound email from external x-headers is a receipt-time mapping, not user marking - document the rationale.) | Full (if configured as stated) | BP; recommendations E5 |
| ISM-0272 | Users can't select markings the system isn't authorised for | Publish only UNOFFICIAL → PROTECTED labels; SECRET/TOP SECRET (and PROTECTED if system is OS-only) created **unpublished**, scoped to break-glass admin for auto-labelling/DLP detection | Full | BP |
| ISM-1089 | On reply/forward, can't select a lower marking than previously used | *Require justification to lower/remove label* (audited); DLP rule detecting earlier higher marking in body/subject → block; label encryption preventing edit; IRM label-downgrade indicators | **Partial** - Purview permits downgrade with justification; document residual risk | BP justification; DLP BP; IRM E5 |
| ISM-0565 | Email servers block, log and report emails with inappropriate markings | Exchange DLP rule: condition x-header `SEC=SECRET`/`TOP SECRET`, subject marking, or unpublished label → block, high severity, incident report; mail flow rule alternative | Full | BP |
| ISM-1023 | Notify recipients of blocked inbound / senders of blocked outbound email | DLP user notifications & NDR text; incident report to admins | Full | BP |
| ISM-0269 (S,TS) | AUSTEO/AGAO/REL not sent to unverified distribution lists | Not applicable - M365 commercial not authorised above PROTECTED | N/A | - |

Related PSPF: Policy 8 Annex F email protective marking standard (x-header `X-Protective-Marking`, subject `[SEC=…]`) - implemented with one Exchange DLP policy, one rule per label (see `pspf-labels.md`).

## B. Data transfers - Guidelines for data transfers

| ISM | Requirement | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| ISM-0663 | Data transfer processes & procedures | Procedure document; DLP policies are the technical enforcement of it | Supporting | - |
| ISM-0661 | Users held accountable for transfers | UAL attribution of every share/download/copy; Endpoint DLP file-activity events; override justifications captured | Supporting | BP (endpoint E5) |
| ISM-1187 | Manual exports checked for unsuitable markings | Endpoint DLP: block copy to USB / print / upload / network share for labels or marking SITs above the destination's authorisation; SPO/ODB/EXO DLP for external sharing | Full (endpoints + M365) | **E5** for endpoint |
| ISM-1779 | Exports failing checks quarantined until reviewed | Exchange DLP *deliver to hosted quarantine*; SPO/ODB *restrict access/quarantine*; Endpoint block with override → admin review via alert | Partial (no unified approve-release workflow for endpoint) | BP / E5 |
| ISM-1586 | Data transfer logs record all imports and exports | UAL + Activity explorer: FileCopiedToRemovableMedia, FilePrinted, FileUploadedToCloud, sharing events, email send | Partial - exports well covered; imports only for M365 uploads | E5 for endpoint events |
| ISM-1294 | Transfer logs partially verified monthly | Monthly Activity explorer / audit export review procedure | Supporting | - |
| ISM-0657 / 1778 | Imports scanned for malicious content; failures quarantined | Defender for Office 365 Safe Attachments / Safe Links, Defender for Endpoint | Adjacent | - |

## C. Media - Guidelines for media → Media usage

| ISM | Requirement | Purview implementation | Coverage |
|---|---|---|---|
| ISM-1359 | Removable media usage policy | Policy doc; Endpoint DLP removable-media rules enforce it | Supporting |
| ISM-1713 | Removable media register, regularly verified | Endpoint DLP *removable storage device groups* (allowed device IDs) + Defender device control; register maintained outside Purview | Partial / Adjacent |
| ISM-0947 | Rewritable media sanitised after cross-domain transfer | - | None |
| ISM-1059 / 0459 | Media encrypted with ASD-approved crypto / FDE | BitLocker via Intune; label encryption protects files copied to media | Adjacent (Partial via labels) |

## D. Incidents - Guidelines for cyber security incidents

| ISM | Requirement | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| ISM-0133 | Data spill: advise data owners, restrict access | DLP incident reports/notifications to owners; SPO/ODB restrict access; eDiscovery search & purge for email; priority cleanup; label encryption revocation | Full | BP (purge, priority cleanup: E5 for Premium features) |
| ISM-0125 / 1803 | Incident register with required fields | DLP/IRM alerts flow into Defender XDR incidents; register itself is ITSM | Supporting | - |
| ISM-1625 | Insider threat mitigation program | IRM policies, Communication Compliance, Adaptive Protection | Supporting (program is organisational) | **E5** |
| ISM-1626 | Legal advice sought on insider program | IRM pseudonymisation & RBAC demonstrate privacy-by-design | Supporting | E5 |
| ISM-0138 | Evidence integrity, chain of custody | eDiscovery (Premium) holds, review sets, audited actions, export; IRM forensic evidence | Partial | E5 |
| ISM-0123 / 0140 / 0576 / 1784 | Reporting to CISO/ASD; IR plan & annual exercise | Procedural; DLP alerts provide detection input | Supporting | - |

## E. Security monitoring - Guidelines for security assurance

| ISM | Requirement | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| ISM-1405 | Centralised event logging facility | UAL centralises M365 logs; **Sentinel** for organisation-wide central logging | Partial (M365 only) / Adjacent | BP |
| ISM-1983 | Logs sent as soon as possible | UAL ingestion is near-real-time but not instant; stream via Defender XDR/Sentinel connectors | Partial | - |
| ISM-1985 | Logs protected from unauthorised access | Audit roles (Audit Logs, View-Only Audit Logs) via Purview RBAC; PIM for role activation | Full | BP (PIM: Entra P2) |
| ISM-1815 | Logs protected from modification/deletion | UAL is append-only to tenants; alert on audit configuration changes | Full / Inherited | BP |
| ISM-0988 | Accurate time source | Microsoft-operated UTC timestamps | Inherited | - |
| ISM-0585 | Date/time, user/process, filename, description, device captured | UAL schema: CreationTime, UserId, ObjectId/SourceFileName, Operation, ClientIP/DeviceName | Full (M365 events) | BP |
| ISM-1959 | Structured, consistent format | UAL common JSON schema | Full | BP |
| ISM-1988 | Searchable for ≥ 12 months | **Audit (Premium)** 1-year retention policy covering all record types; Audit (Standard) 180 days **fails** | Full with Premium; **Gap on BP alone** | E5 / PS-BP |
| ISM-1989 | Retained per NAA AFDA Express v2 | 10-year audit retention add-on, or export to Sentinel/data lake/archive storage | Partial - depends on add-on or SIEM | Add-on |
| ISM-1228 / 0109 / 1986 | Events analysed in timely manner | DLP/IRM/alert policies generate alerts; correlation in Defender XDR / Sentinel | Supporting / Adjacent | - |
| ISM-0120 | Personnel have sufficient detection tools | Activity explorer, Content explorer, audit search, DSPM | Supporting | - |

## F. Cryptography - Guidelines for cryptography

| ISM | Requirement | Purview implementation | Coverage |
|---|---|---|---|
| ISM-1080 | AACA/high-assurance algorithm for data at rest | Service encryption (BitLocker + per-file AES-256), label encryption AES-256 (Azure RMS); Customer Key / DKE (E5) for customer key control | Inherited + Full for label-encrypted items |
| ISM-1769 (NC,OS,P,S) | AES-128/192/256, preferably AES-256 | Microsoft 365 uses AES-256 (Microsoft maps this control) | Inherited |
| PRO-08 (principle) | Data encrypted & authenticated at rest and in transit | Above + TLS (Exchange) + OME | Inherited / Partial |

## G. Artificial intelligence (Sept 2026 controls)

| ISM | Requirement | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| ISM-2112 (OS,P,S,TS) | AI apps processing classified data: direct access to external public data disabled | Copilot web-grounding is a Microsoft 365 admin/Cloud Policy setting (not Purview); DLP for Copilot can stop labelled items being processed | Adjacent / Partial | E5 for DLP restriction |
| ISM-2093 | RBAC for AI apps restricting sensitive data | Copilot honours label encryption usage rights (EXTRACT/VIEW); DSPM oversharing assessments; container label sharing limits | Partial | BP labels; DSPM per licence |
| ISM-2094 | AI apps content-filter sensitive data exposure | DLP for Copilot prompts (SIT detection), DLP for Edge/network inline to third-party AI, Purview SDK for custom apps | Partial | Prompt DLP all; inline E5 PAYG |
| ISM-2114 | Baselines of AI behaviour monitored | IRM *Risky AI usage* / *Risky Agents (preview)*; DSPM AI observability | Supporting | E5 |
| ISM-2123 | Prompts/outputs securely deleted when chat removed | Retention policy for Copilot interactions (delete action) + priority cleanup; product deletion behaviour is Microsoft's | Supporting | BP / E5 |

## H. System access - Guidelines for system access

| ISM | Requirement | Purview implementation | Coverage |
|---|---|---|---|
| ISM-1852 | Unprivileged access limited to what's required | Label encryption permissions; container labels (privacy, external sharing, guest); DSPM oversharing remediation | Partial (core is Entra/SharePoint permissions) |
| ISM-1566 | Unprivileged access centrally logged | UAL FileAccessed / MailItemsAccessed etc. | Full (M365) |
| ISM-0441 | Temporary access restricted to required data | Label encryption *access expires*; sharing-link expiry | Partial |
| ISM-1591 | Access suspended when malicious activity detected | Adaptive Protection → Entra Conditional Access insider-risk condition (block at Elevated risk) | Partial (needs Entra CA) |
| ISM-0430 / 1404 / 1648 | Same-day removal; disable after 45 days inactivity | Entra ID Governance lifecycle workflows / access reviews | Adjacent |

## I. Other relevant controls

| ISM | Requirement | Purview implementation | Coverage |
|---|---|---|---|
| ISM-0393 | Databases classified by data sensitivity | Purview Data Map / Unified Catalog labelling of Azure SQL & Fabric; DSPM for Azure | Partial (pay-as-you-go governance) |
| ISM-1268 | Need-to-know in databases (views, roles, tokenisation) | - | Adjacent (database platform) |
| ISM-1400 / 1866 (OS,P) | BYOD: separate classified & personal data; prevent storage | Intune MAM; SharePoint unmanaged-device restrictions (via container labels + CA); label encryption | Adjacent / Partial |
| ISM-1570 (NC,OS,P,S) | Cloud providers IRAP-assessed on latest ISM | Microsoft 365 IRAP PROTECTED report in Service Trust Portal | Inherited |
| ISM-1511 / 1811 / 2151 | Backups performed, resilient, immutable | **Not satisfied by retention policies** - Microsoft 365 Backup or third-party | Adjacent |
| ISM-principle-IDE-01 | Systems and data continually identified and documented | Content explorer, data classification, DSPM *Discover sensitive data* | Partial |
| ISM-principle-DET-01 | Security-relevant logs centrally collected, protected, retained | UAL + Audit Premium + Sentinel | Partial → Full with Premium + SIEM |

---

## Gap summary for a Business Premium-only tenant (no add-on)
1. **ISM-1988** fails (180-day audit) → Audit Premium or Sentinel export.
2. **ISM-1187 / 1586** (endpoint export control & logging) unavailable → Endpoint DLP needs E5/PS.
3. **ISM-1625** insider program lacks IRM → E5/PS.
4. **ISM-0138** evidence handling limited without eDiscovery Premium.
5. **ISM-1089** remains Partial at every licence tier.
