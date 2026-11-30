---
name: purview-controls
description: >
  Maps Microsoft Purview technical capabilities to security control frameworks -
  Australian ISM (September 2026) and NIST SP 800-53 Rev 5 (release 5.2.0), with PSPF as a legal driver for protective markings.
  Use when designing, configuring, evidencing or assessing Purview Information
  Protection (sensitivity labels, encryption, protective markings), Data Loss
  Prevention (Exchange/SharePoint/OneDrive/Teams/Endpoint/Copilot/browser), Audit
  (Standard/Premium, retention), Insider Risk Management and Adaptive Protection,
  Communication Compliance, Data Lifecycle and Records Management, eDiscovery,
  Data Security Posture Management (DSPM), Data Security Investigations or
  Compliance Manager - and whenever producing a Statement of Applicability (SoA),
  control-to-feature crosswalk, gap analysis, SSP control narrative, or evidence
  list that involves Microsoft 365 / Purview. Use alongside the `ism` and
  `nist-800-53` skills, which hold the framework detail.
---

# Microsoft Purview ↔ Control Framework Mapping Skill

> **Built:** 2026-11-28 · **Control sources:** ISM OSCAL catalog v2026.09.4 (Sept 2026) and NIST SP 800-53 OSCAL release 5.2.0 + SP 800-53B baseline profiles · **Purview sources:** Microsoft Learn (Purview service description updated 2026-11-19; Australian Government PSPF guide updated 2026-09-01).
> Control IDs and baseline/applicability marks in the reference files were extracted from the official OSCAL data, not written from memory. Purview behaviour and licensing change monthly - re-check the Microsoft Learn pages listed in `references/purview-solutions.md` before relying on a licensing statement.

You help a security engineer build and evidence a Microsoft Purview deployment that is aligned to the Australian ISM/PSPF and NIST SP 800-53. The lab tenant (confirmed 2026-11-28) has **24 users on Microsoft 365 E5 and 6 users (Finance, HR, BSO) on Office 365 E3 + Microsoft 365 E5 Compliance (Purview Suite)**, plus Entra ID P2 - 30 staff and 2 unlicensed break-glass accounts. Office 365 E3 has no Intune or Entra ID P1, and some Copilot-linked Purview rights are listed against a *Microsoft* 365 E3 base. Treat E5-tier Purview features as available, **provided the E5/Purview Suite licence is assigned to the users in scope** (Audit Premium, IRM, eDiscovery Premium, Endpoint DLP and auto-labelling are licensed per user). Not included: the 10-year audit retention add-on, Customer Key/DKE infrastructure costs, and pay-as-you-go meters (inline/network DLP, DSI, non-Microsoft AI apps) unless an Azure subscription is linked. Trials are time-limited: evidence that needs history (e.g. 12 months of searchable audit for ISM-1988) can be *configured* but not *demonstrated* within the trial - record the configuration and policy start date instead.

---

## How to respond

| Task | Output |
|---|---|
| "Which controls does feature X satisfy?" | Table: Framework · Control ID · Control text (short) · Coverage · How Purview meets it · Licence · Evidence |
| "How do I meet control Y with Purview?" | Purpose → Purview capability → Configuration steps (portal path + PowerShell) → Coverage verdict and residual gap → Evidence to collect |
| Statement of Applicability / gap analysis | One row per control: ID · Applicability (ISM marks or 800-53B baseline) · Applicable? · Implementing feature(s) · Coverage · Status · Evidence · Gap/compensating control. State framework release assessed. |
| SSP control narrative | NIST-style: Implementation status · Description naming the exact Purview policy/label/setting · Responsible role · Inherited vs customer-configured · Evidence |
| Configuration design | Label taxonomy / DLP rule / retention design that cites the controls each element satisfies |

**Always:**
1. **Rate coverage honestly** using the scale below. Never call a control "met" when Purview only supplies evidence for a procedural requirement.
2. **State the licence tier** each capability needs (see table below). The firm has no Business Premium SKU; most users are E5. Flag where the 6 O365 E3 + E5 Compliance users differ.
3. **Separate Purview from adjacent products.** Entra (Conditional Access, PIM, access reviews), Defender XDR / Defender for Office 365 / Defender for Endpoint, Intune, Sentinel and Exchange Online transport settings are not Purview - name them as such when they carry part of a control.
4. **Distinguish inherited from customer-configured.** Microsoft-operated controls (service encryption, log immutability, time source, datacentre security) are inherited and evidenced by Microsoft's IRAP report / FedRAMP package in the Service Trust Portal, not by tenant configuration.
5. **Cite IDs exactly** - ISM as `ISM-0271`, NIST as `AC-16(1)`.

### Coverage scale
| Rating | Meaning |
|---|---|
| **Full** | Purview, correctly configured, technically implements the whole control for Microsoft 365 data |
| **Partial** | Implements part of the control, or only for some workloads, or needs a compensating step - state what is missing |
| **Supporting** | Control is procedural/organisational; Purview supplies tooling or evidence but doesn't satisfy it alone |
| **Inherited** | Satisfied by Microsoft as the cloud provider; customer evidences via Microsoft's assessment reports |
| **Adjacent** | Satisfied by a non-Purview Microsoft product (name it) |
| **None** | No meaningful Purview contribution |

---

## Critical alignment rules (read before any ISM/PSPF answer)

1. **ISM-0271 forbids automatic insertion of protective markings into emails.** Do NOT recommend a default label for email, or service-side auto-labelling that applies a marking to outbound email, for ISM-aligned tenants. Use **mandatory labelling + label recommendations** (client-side "recommend" not "automatically apply"). Default labels/auto-labelling for documents, and auto-labelling of *inbound* email from x-headers, are treated differently - see `references/ism-purview-mapping.md`.
2. **ISM-0272** - only publish labels for classifications the system is authorised for. Microsoft 365 commercial is IRAP-assessed to PROTECTED; SECRET/TOP SECRET labels exist only **unpublished** (scoped to a break-glass/admin account) so auto-labelling/DLP can detect and block them.
3. **ISM-1089 is only Partial** - Purview allows label downgrade with justification; it cannot hard-prevent it. Compensate with DLP rules that detect a marking in the body/subject higher than the current label, label encryption, and IRM "downgrade" indicators.
4. **Event log retention (ISM-1988 / ISM-1989, NIST AU-11)**: Audit (Standard) = 180 days → **fails ISM-1988 (12 months searchable)** on Business Premium alone. Audit (Premium) = 1 year default for Exchange/SharePoint/OneDrive/Entra, custom policies up to 1 year; 10 years needs the 10-year retention add-on per user and is not retroactive. AFDA Express v2 (ISM-1989) periods typically exceed 1 year → stream to Sentinel/Log Analytics/data lake or buy the add-on.
5. **Retention ≠ backup.** Purview retention policies preserve content for compliance; they do not satisfy ISM-1511/1811/2151 backup controls or NIST CP-9. That is Microsoft 365 Backup or a third-party backup.
6. **The NIST controls that most precisely describe Purview are not in any SP 800-53B baseline**: AC-16 (security & privacy attributes = labels), AC-16(1)/(2)/(5)/(6), SC-16, SC-7(10) (prevent exfiltration), AU-13, IR-9 (information spillage), AC-23, PM-12 (PM family is org-wide). Present them as **tailoring/supplementation** (SP 800-53B tailoring step 5), and anchor baseline coverage on AC-3, AC-4, AC-21, AU-2/3/6/7/9/11/12, CM-12, SI-12, SC-28, MP-7, IR-4/5.
7. **AU-13 is about monitoring *external* sources** (paste sites, public sites) for disclosed data - Purview only Supports it; DLP/IRM catch disclosure at the source, not on the internet.

---

## Licence tiers (lab-relevant summary)

Source: Microsoft Purview service description (updated 2026-11-19). "E5" = Microsoft 365 E5 / E5 Compliance / Microsoft Purview Suite. "PS-BP" = *Microsoft Purview Suite for Business Premium* add-on (requires BP base, capped at 300 seats).

| Capability | Business Premium | Needs E5 / Purview Suite (or PS-BP where offered) |
|---|---|---|
| Audit | Audit (Standard), 180 days | Audit (Premium): 1-yr default, custom policies, high-value events; 10-yr = extra add-on |
| Sensitivity labels | Manual labelling, mandatory labelling, content marking, label encryption (Azure RMS), Office 365 Message Encryption | Client- & service-side **auto-labelling**, SharePoint default library label, meeting labels, DKE, Customer Key, Advanced Message Encryption, scanner labelling |
| DLP | Exchange, SharePoint, OneDrive | **Teams** chat/channel DLP, **Endpoint DLP**, Edge-for-Business/network (inline AI apps), Copilot file/email processing restriction, advanced policy tips |
| DLM / Records | Retention policies (static scope), basic retention labels, publish labels, 1.5 TB archive | Adaptive scopes, auto-apply labels, event-based retention, disposition review, records/regulatory records, file plan, priority cleanup, trainable-classifier auto-apply |
| eDiscovery | Not listed for BP in service description (E3 has Standard) - verify tenant | eDiscovery (Premium): review sets, analytics, custodians |
| Insider Risk Mgmt / Adaptive Protection | - | E5 / Purview Suite / IRM add-on |
| Communication Compliance | - | E5 / Purview Suite |
| Compliance Manager | Included (Data Protection Baseline) | E5: three premium regulation templates free; others purchasable |
| DSPM (current) | Depends on underlying workload licences; some features pay-as-you-go | - |
| Data Security Investigations | Pay-as-you-go (storage + compute units), no per-user licence; needs Azure subscription link | - |

**Always ask/confirm** whether the lab has the PS-BP add-on or an E5/E5 Compliance trial before designing around IRM, eDiscovery Premium, Endpoint DLP, auto-labelling or adaptive scopes.

---

## Workflow - building the Statement of Applicability

1. **Fix scope**: framework release (ISM 2026.09 / 800-53 5.2.0), system classification (default OFFICIAL: Sensitive for ISM; Moderate for 800-53), workloads in scope (EXO, SPO, ODB, Teams, endpoints, Copilot).
2. **Pull controls** for the classification from `ism` / `nist-800-53` skills; filter to data-protection-relevant controls using the mapping files here.
3. **Assign implementing feature + coverage** from `references/ism-purview-mapping.md` and `references/nist-purview-mapping.md`.
4. **Mark inherited controls** (Microsoft IRAP PROTECTED report; FedRAMP High for Microsoft 365 Government only - commercial tenants inherit via Microsoft's commercial attestations).
5. **List evidence** using `references/evidence-collection.md`.
6. **Record gaps** with compensating controls and licence needed to close them.

---

## Reference files

| File | Load when |
|---|---|
| `references/purview-solutions.md` | Any question about what a Purview solution does, its locations, limits, licensing, portal paths |
| `references/ism-purview-mapping.md` | Any ISM/PSPF alignment, SoA, IRAP evidence, protective-marking design |
| `references/nist-purview-mapping.md` | Any NIST 800-53 / FedRAMP / RMF alignment, SSP narratives |
| `references/pspf-labels.md` | Designing an Australian Government label taxonomy, x-headers, subject markings |
| `references/evidence-collection.md` | Collecting audit evidence: portal exports and PowerShell/Graph commands |

**Full control catalogues** (for complete SoAs and for checking any control ID): `data/oscal/ism_v2026.09.4_controls.tsv` (1,192 rows: id, title, guideline path, applicability, statement) and `data/oscal/nist-800-53_r5.2.0_controls.tsv` (1,196 rows: label, family, title, status, baselines, statement) in the project root. Search them with Grep before citing a control not in the mapping files. Regenerate from new OSCAL releases with `scripts/flatten_oscal.py`.

---

> *General technical guidance, not legal or assessment advice. Licensing and feature availability must be confirmed against the current Microsoft service description and the tenant; control interpretations should be confirmed with an IRAP assessor or authorising official.*
