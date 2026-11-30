# NIST SP 800-53 Rev 5 (release 5.2.0) ↔ Microsoft Purview Mapping

Baseline marks extracted from NIST OSCAL SP 800-53B profiles (L = Low, M = Moderate, H = High, P = Privacy baseline, **— = not in any baseline**; add via tailoring/supplementation). Coverage scale and licences: see SKILL.md.

> Many controls that describe Purview most precisely (AC-16, SC-16, SC-7(10), AU-13, IR-9, AC-23) are **not in any baseline**. For a Moderate system, cite them as supplemental controls selected during tailoring, and anchor baseline compliance on the rows marked L/M/H.

---

## Access Control (AC)

| Control | Baseline | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| AC-3 Access Enforcement | L M H | Label encryption (Azure RMS usage rights) enforces access on the item wherever it travels; container labels enforce site/Team privacy & sharing | Partial (primary enforcement is Entra/SharePoint permissions) | BP |
| AC-3(11) Restrict Access to Specific Information Types | — | Container labels + authentication context on sites holding labelled data | Partial | E5 for auth context |
| AC-4 Information Flow Enforcement | M H | DLP policies across EXO/SPO/ODB/Teams/Endpoint/Copilot/browser enforce flow by label & SIT | Full (M365 + endpoints) | BP core; Teams/Endpoint E5 |
| AC-4(8) Security and Privacy Policy Filters | — | DLP conditions (SITs, EDM, trainable classifiers) as content filters; block/override actions | Full | BP / E5 |
| AC-4(15) Detection of Unsanctioned Information | — | DLP/auto-labelling detection of markings above system authorisation (unpublished SECRET labels) | Full | BP / E5 |
| AC-16 Security and Privacy Attributes | — | **Sensitivity labels** = persistent attributes bound to files, emails, meetings, containers | Full | BP |
| AC-16(1) Dynamic Attribute Association | — | Client & service-side auto-labelling; default labels for documents | Full | **E5** |
| AC-16(2) Attribute Value Changes by Authorized Individuals | — | Label policy scoping, justification on downgrade, label encryption restricting edits | Full | BP |
| AC-16(5) Attribute Displays on Output | — | Content marking (header/footer/watermark), Outlook/Office label bar | Full | BP |
| AC-16(6) Maintenance of Attribute Association | — | Mandatory labelling policy | Full | BP |
| AC-21 Information Sharing | M H | DLP external-sharing rules; label encryption by domain; container external-sharing settings | Full | BP |
| AC-22 Publicly Accessible Content | L M H | DLP on anonymous/"anyone" links; DSPM oversharing assessments | Partial (designation & review steps are procedural) | BP / DSPM |
| AC-23 Data Mining Protection | — | IRM (bulk download/exfil sequences), DLP for Copilot, DSPM AI observability | Supporting | E5 |
| AC-2(12) Account Monitoring for Atypical Usage | H | IRM user-risk scoring (data-centric); identity anomalies are Entra ID Protection | Partial | E5 |

## Audit and Accountability (AU)

| Control | Baseline | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| AU-2 Event Logging | L M H P | UAL event catalogue for M365 workloads; Audit Premium high-value events | Full (M365 scope) | BP |
| AU-3 Content of Audit Records | L M H | UAL schema: what (Operation), when (CreationTime), where (Workload/ClientIP/Device), source, outcome (ResultStatus), identity (UserId) | Full | BP |
| AU-6 Review, Analysis, Reporting | L M H | Audit search, Activity explorer, alert policies, DLP/IRM dashboards | Partial (review cadence is procedural) | BP |
| AU-6(3) Correlate Repositories | M H | Sentinel / Defender XDR | Adjacent | - |
| AU-7 Record Reduction & Report Generation | M H | Audit search filters, CSV export, Graph Audit Log Query API, Management Activity API | Full | BP |
| AU-9 Protection of Audit Information | L M H | UAL append-only; Audit Logs role RBAC; alert on audit config change | Full / Inherited | BP |
| AU-9(2) Store on Separate Systems | H | UAL is separate from the audited workloads (Microsoft-hosted); Sentinel copy | Inherited + Adjacent | - |
| AU-10 Non-repudiation | H | Entra-authenticated identity on every UAL record; label-change justification | Partial | BP |
| AU-11 Audit Record Retention | L M H P | Standard 180 d; Premium 1 yr; 10-yr add-on. OMB M-21-31 expects 12 months active + 18 months cold (30 months) → **add-on or SIEM archive required** | Partial | E5 + add-on |
| AU-11(1) Long-term Retrieval | — | 10-year audit retention add-on | Full with add-on | Add-on |
| AU-12 Audit Record Generation | L M H | Unified audit ingestion on (verify `UnifiedAuditLogIngestionEnabled`) | Full | BP |
| AU-13 Monitoring for Information Disclosure | — | Control targets *external* sources; DLP/IRM detect disclosure at source only | Supporting | - |

## Assessment / Configuration (CA, CM, RA)

| Control | Baseline | Purview implementation | Coverage |
|---|---|---|---|
| CA-7 Continuous Monitoring | L M H P | DSPM posture objectives & metrics; Compliance Manager score & improvement actions | Supporting |
| CM-12 Information Location | M H | Content explorer, data classification overview, DSPM *Discover sensitive data* | Full (M365 + connected sources) |
| CM-12(1) Automated Tools for Information Location | M H | SITs, EDM, trainable classifiers, on-demand classification, scanner | Full |
| RA-3 Risk Assessment | L M H P | DSPM data risk assessments (oversharing), IRM risk analytics as inputs | Supporting |

## Incident Response (IR)

| Control | Baseline | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| IR-4 Incident Handling | L M H P | DLP & IRM alerts into Defender XDR incidents; eDiscovery; Data Security Investigations | Supporting | BP / E5 / PAYG |
| IR-4(13) Behavior Analysis | — | IRM indicators and sequences | Full | E5 |
| IR-5 Incident Monitoring | L M H P | DLP alerts dashboard, IRM cases, Defender XDR incident queue | Partial | BP |
| IR-9 Information Spillage Response | — | Identify (Content explorer/eDiscovery search), contain (DLP restrict access, purge, priority cleanup), revoke (label encryption) | Full | BP / E5 |

## Media Protection (MP)

| Control | Baseline | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| MP-3 Media Marking | M H | Content marking on digital files (persists on removable media) - physical media marking out of scope | Partial | BP |
| MP-7 Media Use | L M H | Endpoint DLP removable-media block/allow by device group | Full (with Defender device control for hardware) | **E5** |

## Program Management / Privacy (PM, PT)

| Control | Baseline | Purview implementation | Coverage |
|---|---|---|---|
| PM-5(1) Inventory of PII | P | Content explorer by PII SITs; DSPM discovery | Supporting |
| PM-12 Insider Threat Program | — (org-wide) | IRM + Communication Compliance + Adaptive Protection | Supporting (E5) |
| PM-21 Accounting of Disclosures | P | UAL sharing/email events, DLP override justifications | Supporting |
| PT-2 / PT-3 Authority & Purposes for PII | P | DLP restrictions on PII flows; Microsoft Priva (separate product) | Supporting |
| PT-7 Specific Categories of PII | P | Dedicated SIT-based DLP rules and labels (health, financial, government IDs) | Partial |

## System and Communications Protection (SC)

| Control | Baseline | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| SC-7(10) Prevent Exfiltration | — | DLP (all locations), Endpoint DLP, IRM; **DLP simulation mode** supports part (b) exfiltration tests | Full (data-layer) | E5 for endpoint |
| SC-8 Transmission Confidentiality & Integrity | M H | Exchange TLS (inherited), Office Message Encryption, label encryption | Inherited / Partial | BP |
| SC-12 Key Establishment & Management | L M H | Microsoft-managed keys; Customer Key; DKE | Inherited / Full with CK/DKE | E5 for CK/DKE |
| SC-13 Cryptographic Protection | L M H | Microsoft uses FIPS 140-validated modules; AES-256 RMS | Inherited | - |
| SC-16 Transmission of Security and Privacy Attributes | — | Label metadata travels in file/email; DLP sets `X-Protective-Marking` header | Full | BP |
| SC-28 / SC-28(1) Protection of Information at Rest | M H | Service encryption (inherited) + label encryption on sensitive items | Full | BP |

## System and Information Integrity (SI)

| Control | Baseline | Purview implementation | Coverage | Licence |
|---|---|---|---|---|
| SI-4 System Monitoring | L M H | DLP/IRM alerts provide data-layer monitoring; network/host monitoring is Defender | Partial | BP / E5 |
| SI-4(4) Inbound & Outbound Traffic | M H | DLP for email & network/browser inline DLP for outbound | Partial | E5 PAYG |
| SI-4(18) Covert Exfiltration | — | IRM exfiltration sequences | Supporting | E5 |
| SI-12 Information Management and Retention | L M H P | **DLM retention policies & labels**, archive, inactive mailboxes, Preservation Lock | Full | BP (adaptive/auto E5) |
| SI-12(3) Information Disposal | P | Disposition review, proof of disposition, priority cleanup | Full | **E5** |
| SI-19 De-identification / SI-20 Tainting | — / — | Not provided by Purview | None | - |

---

## Moderate baseline quick view
Baseline controls Purview **materially implements**: AC-4, AC-21, AU-2, AU-3, AU-7, AU-9, AU-12, CM-12, CM-12(1), SC-28, SC-28(1), SI-12, MP-7 (E5).
Baseline controls Purview **partially** supports: AC-3, AC-22, AU-6, AU-11, IR-5, MP-3, SC-8, SI-4, SI-4(4).
Recommended **supplemental** selections for a data-protection programme: AC-16 (+1,2,5,6), SC-16, SC-7(10), IR-9, AC-4(8), AC-4(15), AU-11(1).
