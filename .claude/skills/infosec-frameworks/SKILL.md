---
name: infosec-frameworks
description: >
  The project's framework operating model - which 8 security/privacy frameworks are in scope (NIST CSF 2.0,
  ASD ISM, ASD Essential Eight / ASD Essentials, OAIC Privacy Act APPs & NDB, NIST SP 800-53 Rev 5, APRA CPS 234,
  NIST SP 800-37 RMF, ISO/IEC 27001:2022), the one job each does, and how a control is mapped once to all of them.
  Use whenever adding or changing a control or SoA row, choosing which framework or control ID to cite, building a
  crosswalk or coverage view, answering "which framework requires this?", "is this compliant with X?", "map this to
  CSF / ISO / ISM / E8", or reasoning about CSF 2.0, Essential Eight or Essentials, ISO 27001 Annex A or the SoA,
  the RMF steps, APRA CPS 234 or OAIC/APP 11 obligations. Use with the ism, nist-800-53 and purview-controls skills.
---

# Infosec frameworks: operating model for this project

> **Built:** 2026-11-29 from three verified research runs (see `research/2026-11-29-framework-scope-rationalisation/`, `…-sensitivity-label-rationale/`, `…-microsoft-purview-overview/`). Long form: `.claude/knowledgebase/framework-operating-model.md`.

## Scope rule (decided by the user)

**Only these 8 frameworks** are mapped and assessed:
1. NIST CSF 2.0
2. ASD ISM
3. ASD Essential Eight (successor: ASD Essentials)
4. OAIC (Privacy Act APPs, NDB scheme, TFN Rule)
5. NIST SP 800-53 Rev 5
6. APRA CPS 234
7. NIST SP 800-37 Rev 2
8. ISO/IEC 27001:2022

Don't introduce others: no SOC 2, GDPR, CPS 230, PSPF-as-framework, ISO 27002, FedRAMP or CMMC.

**Laws are legal drivers, not frameworks.** They explain *why* a control exists and are never mapped or assessed. They are:
- Corporations Act: Pt 7.10 insider trading, and s286 / s307B retention;
- AML/CTF Act s123 (tipping off);
- TASA s30-10;
- APES 110 s114;
- ASQM 1 / ASA 230;
- ITAA s262A;
- PSPF (via government contracts);
- Cyber Security Act 2024 (ransomware-payment reporting);
- the Privacy Act statutory tort.

## One job per framework

| Framework | Job | Produces |
|---|---|---|
| ISO/IEC 27001:2022 | **Management system** for the firm. Cl. 6.1.3 SoA covers all 93 Annex A controls, each included or excluded and justified. | ISMS docs + Annex A SoA |
| NIST SP 800-37 r2 | **Process** for the system (the M365 tenant): Prepare → Categorize → Select → Implement → Assess → Authorize → Monitor. Tailored: categorise with ISM/PSPF classification and business impact (not FIPS 199); the authoriser is the Risk & Compliance partner. | Lifecycle records and evidence |
| NIST SP 800-53 r5.2.0 | **Mapping key.** Exactly one 800-53 ID on every control row. | Mandatory column |
| ASD ISM (Sept 2026) | **Australian selection basis**: controls applicable at OFFICIAL: Sensitive. Cited only where an ISM control exists; otherwise write "no ISM equivalent". | Conditional column |
| ASD Essential Eight → Essentials | **Technical baseline**, mostly outside Purview (Intune, Defender, Entra). Interim: E8 Maturity Model (Nov 2023). Target: ASD Essentials for enterprise IT (Oct 2026). | Adjacent rows |
| OAIC | **Obligation**: APP 11 (incl. 11.3 technical and organisational measures), APP 8, APP 1.7–1.9, NDB 30-day assessment, TFN Rule. | Obligations mapping |
| APRA CPS 234 | **Obligation (client's)**: binds the APRA-regulated client and reaches the firm through contract (CPG 234 guidance). | Obligations mapping, client assurance |
| NIST CSF 2.0 | **Reporting**: outcomes, not methods. | Coverage map / Organizational Profile |

## How to map a control

1. **800-53 first.** Pick the single best SP 800-53 control (`data/oscal/nist-800-53_r5.2.0_controls.tsv`).
2. **Derive CSF and ISO from NIST's data**, never by hand. `data/csf/csf-2.0_core.tsv` has, for each CSF subcategory, the 800-53 r5.2.0 controls (`sp800_53_r5_2_0`) and ISO 27001:2022 references (`iso27001_2022`). Find the subcategories that list your 800-53 ID; their ISO references are the "via CSF (two-hop)" ISO links. Two-hop links over-include, so keep only the relevant ones and label them "via CSF".
3. **ISM if one exists.** Search `data/oscal/ism_v2026.09.4_controls.tsv` (ids are lowercase, e.g. `ism-0271`; the statement is column 8, applicability column 4). The ISM ↔ 800-53 link is **analyst judgement**; ASD publishes no such mapping.
4. **Essential Eight from ISM tags.** Column 5 (`e8`) of the ISM file carries maturity-level tags (126 of 1,143 controls). This reflects the *old* E8 model, so it will go stale as Essentials replaces it.
5. **OAIC / CPS 234 by judgement.** Neither publishes a mapping. Label these "analyst mapping".
6. **Legal driver** goes in its own "Why" column, if any.
7. **Evidence once**, at RMF Assess, and reuse it everywhere.

**Official crosswalks (the only ones):**
- CSF 2.0 ↔ SP 800-53 r5.2.0 (NIST OLIR 186);
- ISO 27001:2022 ↔ CSF 2.0 (OLIR 218 / 154);
- SP 800-53 r5 ↔ ISO 27001:2022 (OLIR 155; not yet in `data/`);
- Essential Eight ↔ ISM (ASD, Oct 2024).

None were found for ISM ↔ NIST/ISO, CPS 234 or OAIC. NIST warns: "Do not assume equivalency based solely on relationship tables."

## Answering "is this compliant?"

- Say **"configured to meet"** until the control is evidenced and assessed. Compliance is a conclusion from evidence.
- Quote the exact requirement from the local catalogue (ISM, 800-53, CSF). For ISO Annex A, give the **title only**: the text is copyright and paywalled.
- Separate **mandated** (the framework requires it), **required outcome** (labelling is our chosen means) and **design choice**.
- For laws, say they are legal drivers, outside the 8.

## References: read only the one you need

| File | Read when |
|---|---|
| `references/csf-2.0.md` | CSF functions, profiles, tiers, informative references, coverage vs profile |
| `references/essential-eight.md` | E8 maturity, the Essentials transition, what applies to a private firm |
| `references/iso-27001.md` | ISMS clauses, 6.1.3 SoA rules, Annex A structure and titles in the SoA |
| `references/nist-800-37-rmf.md` | RMF steps, tailoring for a private Australian firm, ISM's 6-step variant |
| `references/apra-cps-234.md` | CPS 234 requirements and how they reach a service provider |
| `references/oaic-privacy.md` | APP 11/8/1, NDB scheme, TFN Rule, what OAIC references |

For ISM detail use the `ism` skill, for 800-53 detail the `nist-800-53` skill, and for Purview capability-to-control mapping the `purview-controls` skill.

## Source quality notes

Several Australian primary sites (cyber.gov.au, protectivesecurity.gov.au, oaic.gov.au, legislation.gov.au full text) timed out or blocked automated access during research. Where a reference says "secondary", re-check the primary source before quoting it in a deliverable. `scripts/pdf_text.py` can read PDFs of standards and legislation.
