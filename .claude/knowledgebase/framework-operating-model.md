# Framework operating model: 8 frameworks, one set of controls

> **Question:** How should the project align to NIST CSF 2.0, the ASD ISM, the Essential Eight, OAIC, NIST SP 800-53, APRA CPS 234, NIST SP 800-37 and ISO/IEC 27001, and only those, without it becoming messy?
> **Date:** 2026-11-29 · **Depth:** standard · **Evidence:** 16 claims: 7 fetched · 8 secondary · 1 unverified (absence finding) · 0 contradicted. See [NOTES.md](../../research/2026-11-29-framework-scope-rationalisation/NOTES.md). The cyber.gov.au, PSPF and OAIC sites timed out or blocked access, so the ASD, PSPF and OAIC points rest on search snippets and trade press. · **Reviewed:** red-team review applied (7 accepted points).
> **Scope decision (user):** these 8 frameworks only. Laws outside them are kept as **legal drivers**: they explain why a control exists and are not mapped or assessed.

## Capsule

- **Applying 8 frameworks one by one would be messy.** The fix is to give each framework **one job**, implement each control **once** as a row of the control register, and **map** that row to the frameworks rather than re-implementing it. NIST says control sets and the CSF "serve distinct but complementary purposes", and ISO 27001 lets controls come from any source. [S1][S5]
- **ISO 27001** is the management system. **SP 800-37 (RMF)** is the process. **SP 800-53** is the single **mapping key** on every control. The **ISM** (at OFFICIAL: Sensitive) and the **Essential Eight** are the Australian **selection basis**. **OAIC** and **CPS 234** are obligations. **CSF 2.0** is the reporting layer. [S1][S2][S3][S5][S7][S9]
- **Four mappings are official:** CSF ↔ 800-53, CSF ↔ ISO 27001 and 800-53 ↔ ISO 27001 (NIST), and Essential Eight ↔ ISM (ASD). Everything else is mapped by judgement and labelled as such. [S10][S11][S14][S15]
- **One mandatory anchor:** every row carries one SP 800-53 ID, because that ID reaches CSF and ISO through NIST's own data. An ISM ID is added **where an ISM control exists**, rather than forcing a link on every row. [S11][S16]
- **The Essential Eight is being replaced.** ASD launched *ASD Essentials for enterprise IT* on 15 Oct 2026 and has signalled that E8 will be retired within about two years. Use the E8 Maturity Model (Nov 2023) only as an interim baseline. [S12][S13]

## The operating model

| Layer | Framework | Its one job here | What it produces |
|---|---|---|---|
| **1. Management system** | **ISO/IEC 27001:2022** | ISMS for **the firm** (scope, policy, risk assessment and treatment, internal audit, improvement). Cl. 6.1.3 needs an SoA that covers **all 93 Annex A controls**, with each included or excluded and justified. [S5] | ISMS documents, plus an **Annex A SoA** fed by the Purview control register (see "Decision needed") |
| **2. Risk process** | **NIST SP 800-37 r2 (RMF)** | The lifecycle for the system in scope (the Microsoft 365 tenant): Prepare → Categorize → Select → Implement → Assess → Authorize → Monitor. ASD's ISM risk framework is *based on* SP 800-37, but has 6 steps. [S2][S7] | Categorisation, selected controls, assessment evidence, an authorisation decision and monitoring. **Tailored for a private firm:** categorise with the ISM/PSPF classification and business-impact levels, not FIPS 199. The authorising official is the firm's **Risk & Compliance partner**. |
| **3. Mapping key** | **NIST SP 800-53 r5.2.0** | Every control row has **one** 800-53 ID. That ID carries NIST's official crosswalks to CSF 2.0 and ISO 27001, so those columns are derived, not hand-made. [S3][S15][S16] | The mandatory "800-53" column |
| **4. Selection basis (Australian)** | **ASD ISM (Sept 2026)** | Which controls the firm must have: ISM controls applicable at **OFFICIAL: Sensitive**, the level government contracts invoke. Added to a row only where an ISM control exists; otherwise "no ISM equivalent". [S7][S11] | The conditional "ISM" column |
| **4. Selection basis (baseline)** | **ASD Essential Eight → ASD Essentials** | The technical hardening baseline, mostly *outside* Purview (Intune, Defender, Entra). It isn't legally required for a private firm, so the target level comes from government contracts. **Interim:** E8 Maturity Model (Nov 2023). **Target:** *ASD Essentials for enterprise IT* (Oct 2026), which uses priority phases, with a decision date for moving to it. [S9][S10][S12][S13] | Adjacent-programme rows: target, status, owner |
| **5. Obligations** | **OAIC**: Privacy Act APPs (incl. APP 1.7–1.9 automated-decision transparency and APP 11.3), NDB scheme, **TFN Rule 2015** (made under the Privacy Act and administered by the OAIC) | Legal requirements the controls must satisfy: "reasonable steps" including technical and organisational measures (APP 11.3), the 30-day breach assessment, TFN handling, and cross-border disclosure (APP 8). [S18] | Obligations register mapped to rows (analyst mapping) |
| **5. Obligations** | **APRA CPS 234** | The client's requirement. CPS 234 binds the APRA-regulated client, which must assess the firm's capability, test controls, and notify APRA within 72 hours of a material incident and within 10 business days of a material control weakness it doesn't expect to fix promptly. APRA's guidance (CPG 234) says these should be captured in contracts. [S19][S20] | Obligations register; client assurance pack |
| **6. Outcomes and reporting** | **NIST CSF 2.0** | Board-level view across Govern, Identify, Protect, Detect, Respond and Recover. It says *what*, never *how*. [S1] | Today: a **coverage map** (SoA §4.11). To become a CSF *Organizational Profile*, it needs **Current and Target** states and priorities. |

### Legal drivers (context only; not mapped or assessed)

| Law / standard | Why controls exist | SoA rows |
|---|---|---|
| Corporations Act **Pt 7.10** (insider trading, s1043F Chinese wall) | Deal - Inside Information label, Information Barriers | SoA-17, label |
| Corporations Act **s286, s307B** (7-year records and audit working papers) | Retention labels, records | SoA-22, 23, 29 |
| **ITAA 1936 s262A / TAA 1953** (5-year tax records) | Tax retention label | SoA-23 |
| **AML/CTF Act** s123 (tipping off), Tranche 2 | AML-SMR label, AML/KYC retention | SoA-21, 23, label |
| **TASA** s30-10, **APES 110** s114 (client confidentiality) | Confidential labels, DLP | SoA-01, 09 |
| **ASQM 1 / APES 320**, **ASA 230** (quality management, audit file assembly) | Locked audit file records, Compliance Manager | SoA-22, 42 |
| **PSPF** (protective markings via government contracts) | OFFICIAL labels; ISM-0270–0272 and 1089 cover the technical side | SoA-05–07, 14, 46 |
| **Cyber Security Act 2024** (72-hour ransomware-payment reporting) | Incident register, evidence | SoA-35 |
| **Privacy Act statutory tort** (court-enforced) | Privacy controls generally | — |

## How one control flows through all 8

Example: **SoA-07 "Only authorised markings can be selected"**

```
SP 800-53 AC-16 ── mapping key ──► CSF PR.AA-05 ──► ISO 27001 A.5.15, A.5.1, A.8.3 … (via CSF, two hops)
ISM-0272 ── selection basis (applies at OFFICIAL: Sensitive; ISM↔800-53 link is our judgement)
RMF: selected at Select, evidenced at Assess (label-policy export + test screenshots)
ISO SoA: Annex A rows A.5.12/A.5.13 point to this control as their Purview implementation
Obligations: supports APP 11 (OAIC); not a CPS 234 item · Legal driver: PSPF
E8: n/a
```

The control is built once and evidenced once, and every framework still sees it.

## Why this isn't messy

1. **One list of controls.** The register rows *are* the controls. Frameworks are columns, not separate projects.
2. **One mandatory anchor.** Each row needs only an 800-53 ID. CSF comes from NIST's data, and ISO comes **via CSF (two hops)** until NIST's direct 800-53 ↔ ISO crosswalk (OLIR 155) is added to `data/`. Two-hop links over-include, so check each one before you rely on it.
3. **Hand-mapping only where it adds value:** the ISM (only where an ISM control exists), OAIC and CPS 234. Each is labelled "analyst mapping".
4. **Evidence is collected once** at RMF Assess, and reused for the ISO SoA, the CSF view and client CPS 234 assurance.
5. **Each framework answers one question:**
   - ISO: are we managing security systematically?
   - RMF: how do we run it?
   - 800-53: what's the control, in mappable form?
   - ISM and E8/Essentials: what must an Australian supplier at OFFICIAL: Sensitive have?
   - OAIC and CPS 234: are obligations met?
   - CSF: how do we report it?

## What changes in the project

| Area | Change |
|---|---|
| **SoA header** | List all 8 frameworks with their roles. Remove "800-53 Moderate + Privacy baseline": selection comes from ISM at OFFICIAL: Sensitive plus risk, not an 800-53B baseline. |
| **§2 Obligations register** | Rebuild it as **(a) the 8 frameworks**, **(b) OAIC obligations** (APPs incl. APP 1.7–1.9 and 11.3, NDB, TFN Rule), and **(c) legal drivers** (table above). Remove: SOC 2 (V2); GDPR / NZ Privacy (C4); CPS 230 (split out of C3, so rows cite CPS 234 only); Spam / State Records (L10). |
| **Row re-anchoring** | **8 rows have no 800-53 anchor:** SoA-10, 16, 17, 21, 23, 44, 45, 48. Assign one each (candidates: AC-4, AC-3, SI-12, RA-2, PL-1; to be confirmed). **SoA-16** loses its GDPR basis: re-anchor it to APP 8 + AC-4/AC-21 and review its EU national-ID SITs. |
| **Columns** | 800-53 (mandatory) · ISM (where it exists) · CSF (derived) · ISO Annex A (derived via CSF) · E8 (from ISM tags, where relevant) · APP/CPS 234 (analyst) · Legal driver (why). |
| **New sections** | An **RMF lifecycle** table, tailored for a private firm. **Essential Eight**, one row per strategy, *Adjacent*, interim target, plus the Essentials transition decision. |
| **CSF §4.11** | Rename it "CSF coverage map", or add Current/Target columns to make it a real Organizational Profile. |
| **Licensing facts** | Fix "35 users" (G4) to 30 staff + 2 break-glass, to match the tenant. |
| **Skills** | Add one **`infosec-frameworks`** skill: operating model, scope rule and mapping method in SKILL.md, with one reference file each for CSF 2.0, Essential Eight/Essentials, ISO 27001 (Annex A titles only), SP 800-37, CPS 234 and OAIC. Fix the existing skills: `ism` (Sept 2026 release; supplier perspective), `nist-800-53` (release 5.2.0; drop FedRAMP/FISMA/CMMC from its triggers), `purview-controls` (tenant licensing; PSPF as a legal driver). |
| **Research agents** | Done: the scout and verifier now have a safe PDF-to-text helper (`scripts/pdf_text.py`). |

## Decision needed: what the SoA is

ISO 27001's SoA must cover all 93 Annex A controls for the **whole ISMS scope, the firm**. The project's document has 48 rows and covers the Microsoft 365 tenant only. Two honest options:
- **(a)** Keep one document and add a **93-row Annex A table** (include or exclude, justification, owning programme). The Purview rows become the detail for the Annex A controls they implement.
- **(b)** Rename SoA-v0.1 the **"Purview control register"**, and make it one input to a separate ISMS SoA.

## Uncertainties and conflicts

- **Essential Eight → Essentials timing.** ASD consulted in June–July 2026 and launched *Essentials for enterprise IT* on 15 Oct 2026. ASD's cyber chief has said E8 would be deprecated in about 12 months and retired in about 24 (iTnews, 24 Jun 2026), and Tenable reports deprecation from about mid-2027. These are targets, not fixed dates. E8 ratings don't convert. The ISM's E8 tags reflect the old maturity levels, so the "free" E8 link will become stale. The primary ASD pages timed out, so retry them.
- **Two-hop ISO links over-include.** Example: AC-16 → PR.AA-05 → A.5.15 is valid, but PR.AA-05 also pulls in A.5.1, A.8.3 and others. NIST warns that mappings aren't equivalences. [S3]
- **ISM ↔ 800-53, CPS 234 and OAIC links are our judgement.** No owner-published mappings were found. The only third-party CPS 234 → ISO mapping (BSI) is for the 2013 edition. [S21]
- **The PSPF requirement number has changed.** The E8 ML2 mandate for Commonwealth entities was Policy 10. It doesn't affect a private firm.

## Follow-ups

- Choose SoA option (a) or (b), then restructure the SoA.
- Load OLIR 155 (800-53 r5 ↔ ISO 27001:2022) into `data/` and derive ISO links directly.
- Retry ASD's "Transitioning from the Essential Eight" and *Essentials for enterprise IT* PDF with `scripts/pdf_text.py`, and set the E8 → Essentials decision date.
- Effort estimate: hand-mapping ISM ↔ 800-53 for about 34 rows, plus the OAIC and CPS 234 rows, reviewed quarterly as the ISM changes.
- Define the ISO 27001 certification scope (whole firm) and owners of the Annex A controls outside Purview.

## Sources
See [NOTES.md §2](../../research/2026-11-29-framework-scope-rationalisation/NOTES.md). Reviewer spot-checks: iTnews 24 Jun 2026 "ASD to retire Essential Eight … within next two years"; Tenable "Australia Essential Eight replacement"; ASD "Transitioning from the Essential Eight" (search result only).
