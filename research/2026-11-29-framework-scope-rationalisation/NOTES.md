# NOTES — Rationalising the framework scope

Evidence log. Lead: main session. Run: research pipeline (standard depth), 2026-11-29.

## 0. Sharpened question

**User's instruction:** align the project to **only** these frameworks:
1. NIST CSF 2.0
2. ASD ISM (Information Security Manual)
3. ASD Essential Eight
4. OAIC (Privacy Act 1988 / Australian Privacy Principles, Notifiable Data Breaches scheme)
5. NIST SP 800-53 Rev 5
6. APRA CPS 234
7. NIST SP 800-37 Rev 2 (RMF)
8. ISO/IEC 27001:2022

The user is also concerned that applying all of them would be "messy and hard".

**In my own words:** The user wants a scope that is defensible and maintainable. That means:
- choosing how these eight frameworks fit together, so each control is implemented and evidenced once;
- relying on authoritative crosswalks rather than our own judgement where those exist;
- removing anything outside the eight from the SoA's framework layer.

**Success criteria**
1. Each of the 8 frameworks has a clear, non-overlapping role (e.g. management system, control catalogue, outcomes/reporting, risk process, baseline, legal obligation), supported by what the frameworks say about themselves.
2. The authoritative crosswalks between them are identified: publisher, version, format, and where they are missing.
3. A recommended "anchor" control set and the mapping direction, with trade-offs.
4. What should change in the project's SoA and knowledgebase, and which Claude skills are missing.

**Organisational context** (for the lead and reviewer only; not for scouts):
- Fictional Australian audit/tax/advisory firm. Not APRA-regulated, but it serves APRA-regulated clients.
- Handles government information up to OFFICIAL: Sensitive.
- The project is a Microsoft Purview deployment.
- Local data already held: ISM Sept 2026 OSCAL, SP 800-53 r5.2.0 OSCAL, CSF 2.0 with NIST's SP 800-53 mapping.
- Existing skills: `ism`, `nist-800-53` (covers RMF / 800-37 integration), `purview-controls`.

**User decisions (2026-11-29)**
- "ASD ISMS" means the **ASD Information Security Manual (ISM)**.
- **Laws outside the 8 frameworks are kept as "legal drivers" only.** These are the Corporations Act (insider trading), AML/CTF Act (tipping-off), TASA, APES 110 and PSPF. The SoA maps and assesses controls against the 8 frameworks alone, and lists these laws separately as the reason specific controls exist (e.g. why AML-SMR is encrypted). They aren't mapped or assessed.

## 1. Sub-questions

| # | Sub-question |
|---|---|
| Q1 | Which authoritative crosswalks exist between the 8 frameworks? Covers NIST OLIR (SP 800-53 to ISO 27001:2022, CSF 2.0 to ISO 27001), ASD's Essential Eight to ISM mapping, ASD's ISM cross-references (to ISO, NIST, E8), APRA CPG 234 references, and the OAIC APP 11 guidance referencing security standards. Give publisher, version/date and format (OSCAL, xlsx, pdf). |
| Q2 | How do the frameworks describe their own roles and how to combine them? Covers ISO 27001 cl. 6.1.3 (SoA, using other control sets), CSF 2.0 (profiles, tiers, informative references), SP 800-37 (RMF steps, relation to 800-53 and CSF), ASD (ISM vs Essential Eight, "using the ISM"), and NIST/ISO guidance on "common controls" and "map once, comply many". |
| Q3 | Australian obligations: OAIC (APP 11 security, NDB scheme, the Guide to securing personal information, what "reasonable steps" includes), the current Essential Eight Maturity Model version, and APRA CPS 234 requirements a service provider is typically asked to meet by contract. |

## 2. Sources

All accessed 2026-11-29. Several primary PDFs and the cyber.gov.au, OAIC and PSPF sites timed out or couldn't be read, because the agents have no PDF text tool.

| ID | Title | Publisher | Version | Type | Read | URL / path |
|---|---|---|---|---|---|---|
| S1 | Cybersecurity Framework FAQs | NIST | current (CSF 2.0) | primary | read | https://nist.gov/cyberframework/faqs |
| S2 | About the RMF | NIST CSRC | current (SP 800-37r2) | primary | read | https://csrc.nist.gov/projects/risk-management/about-rmf |
| S3 | SP 800-53 Rev. 5 (upd1) publication page | NIST CSRC | r5 / 5.2.0 | primary | read | https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final |
| S4 | Glossary: common control | NIST CSRC | — | primary | read | https://csrc.nist.gov/glossary/term/common_control |
| S5 | ISO 27001:2022 clause 6.1.3 (quoted); NOTE 1 "any source" via ANAB comparison | High Table; ANAB | — | secondary | read | https://hightable.io/iso-27001-clause-6-1-3-information-security-risk-treatment ; https://blog.ansi.org/anab/iso-iec-27001-2013-2022-comparison/ |
| S6 | SP 800-37 Rev. 2 publication page | NIST CSRC | Dec 2018 | primary | read | https://csrc.nist.gov/pubs/sp/800/37/r2/final |
| S7 | ISM: Using the cyber security framework (Sept 2026) | ASD | 2026-09 | primary | snippet (timeout) | https://www.cyber.gov.au/business-government/asds-cyber-security-frameworks/ism/using-the-cyber-security-framework |
| S8 | PSPF Policy 10 (E8 ML2 for NCEs) | Home Affairs | — | primary | snippet | https://protectivesecurity.gov.au/node/898 |
| S9 | Essential Eight maturity model / FAQ | ASD | Nov 2023 model; Oct 2024 FAQ | primary | snippet (timeout) | https://www.cyber.gov.au/business-government/asds-cyber-security-frameworks/essential-eight |
| S10 | Essential Eight maturity model and ISM mapping | ASD | Oct 2024 | primary | snippet | https://www.cyber.gov.au/business-government/asds-cyber-security-frameworks/essential-eight/essential-eight-maturity-model-ism-mapping |
| S11 | ISM v2026.09.4 controls, `e8` column | ASD (local) | Sept 2026 | primary | file | `data/oscal/ism_v2026.09.4_controls.tsv` |
| S12 | ASD overhauls Essential Eight guidance | ACS Information Age | 2026 | secondary | read | https://ia.acs.org.au/article/2026/asd-overhauls-essential-eight-cybersecurity-guidance.html |
| S13 | E8 ratings won't carry over to ASD's new framework | Insurance Business AU | 2026-10-21 | secondary | read | https://www.insurancebusinessmag.com/au/news/cyber/essential-eight-maturity-ratings-will-not-carry-over-to-asds-new-cyber-framework-594219.aspx |
| S14 | CSF 2.0 Informative References | NIST | upd. 2026-11-09 | primary | read | https://www.nist.gov/cyberframework/csf-20-informative-references |
| S15 | OLIR Informative Reference Catalog (refs 154, 155, 186, 218) | NIST CSRC | upd. 2026-11-09 | primary | read | https://csrc.nist.gov/projects/olir/informative-reference-catalog |
| S16 | CSF 2.0 Reference Tool export (local; includes 800-53 r5.2.0 and ISO 27001:2022 refs) | NIST | 2026-11-28 | primary | file | `data/csf/csf-2.0_core.tsv` |
| S17 | Data breach preparation: Part 5 Other sources of information | OAIC | — | primary | read | https://www.oaic.gov.au/privacy/privacy-guidance-for-organisations-and-government-agencies/preventing-preparing-for-and-responding-to-data-breaches/data-breach-preparation-and-response/part-5-other-sources-of-information |
| S18 | APP 11 guidelines / Guide to securing personal information | OAIC | ch.11 upd. 2025-10-03 | primary | snippet (403) | https://www.oaic.gov.au/privacy/australian-privacy-principles/australian-privacy-principles-guidelines/chapter-11-app-11-security-of-personal-information |
| S19 | CPS 234 Information Security | APRA | effective 2019-07-01 | primary | summary | https://www.apra.gov.au/standards/cps-234 |
| S20 | CPG 234 Information Security | APRA | June 2019 | primary | snippet | https://www.apra.gov.au/practice-guides/cpg-234 |
| S21 | BSI: APRA CPS 234 to ISO 27001:2013 mapping | BSI | 2013-era | secondary | snippet | https://www.bsigroup.com/globalassets/localfiles/en-au/ISO%2027001/documents/bsi0371-2002-apra-requirement-for-information-security.pdf |

## 3. Claims

**What each framework says it is (roles)**
- C1. NIST: CSF outcomes "are non-prescriptive and can be accomplished through any number of activities", and the CSF "does not specify actions for meeting those outcomes". [S1]
- C2. NIST: "control sets, such as SP 800-53 … serve distinct but complementary purposes from the Cybersecurity Framework". [S1]
- C3. NIST: "SP 800-37 provides a methodology to select CSF outcomes". The RMF has 7 steps (Prepare, Categorize, Select, Implement, Assess, Authorize, Monitor), with Select drawing SP 800-53 controls, and it "can be applied to … any type of system". [S1][S2][S6]
- C4. SP 800-53 r5 "provides a catalog of security and privacy controls" that is "flexible and customizable". NIST warns: "Do not assume equivalency based solely on relationship tables." [S3]
- C5. A common control is "A security or privacy control that is inherited by multiple information systems or programs". [S4]
- C6. ISO/IEC 27001:2022 cl. 6.1.3 requires the organisation to determine the necessary controls, compare them with Annex A, and produce a Statement of Applicability with justifications for inclusion and exclusion. Controls may come from any source. [S5]
- C7. ASD's ISM risk management framework draws on NIST SP 800-37 Rev 2, in six steps: define, select, implement, assess, authorise, monitor. [S7]
- C8. The Essential Eight is a prioritised baseline of mitigation strategies with Maturity Levels 0–3. It is mandated (ML2) for non-corporate Commonwealth entities via PSPF Policy 10, and is not legally mandatory for private firms. [S8][S9]

**Versions**
- C9. The current Essential Eight Maturity Model is dated November 2023. ASD's E8-to-ISM mapping is dated October 2024. The local ISM Sept 2026 data tags 126 of 1,192 controls with E8 maturity levels. [S9][S10][S11]
- C10. In 2026 ASD introduced an "Essentials" successor series, with the Essential Eight as its first chapter. Both are maintained, there is no mandatory changeover date, and E8 maturity ratings don't carry over. [S12][S13]

**Crosswalks**
- C11. Authoritative NIST crosswalks exist for CSF 2.0 ↔ SP 800-53 r5.2.0 (OLIR 186), ISO/IEC 27001:2022 ↔ CSF 2.0 (OLIR 218 and 154) and SP 800-53 r5 ↔ ISO/IEC 27001:2022 (OLIR 155). The project's local CSF file already includes the 800-53 r5.2.0 and ISO 27001:2022 references. [S14][S15][S16]
- C12. ASD publishes an Essential Eight ↔ ISM mapping. No authoritative mapping was found for ISM ↔ NIST/ISO, CPS 234 ↔ any framework, OAIC ↔ any framework, or E8 ↔ CSF/ISO/800-53. [S10; absence finding]
- C13. OAIC lists the ISM, Essential Eight and the ISO/IEC 27000 series as "other sources of information", as pointers only, not a control mapping. [S17]
- C14. A third-party BSI mapping of CPS 234 to ISO 27001 exists, but only for the 2013 edition. [S21]

**Australian obligations**
- C15. Privacy Act APP 11.3 (from 11 Dec 2024) says reasonable steps to secure personal information include technical and organisational measures. [S18]
- C16. CPS 234 binds the APRA-regulated entity. The entity must assess the information security capability of third parties managing its information assets, test controls, and notify APRA within 72 hours of a material incident and within 10 business days of a material control weakness. It reaches suppliers through contracts. [S19][S20]

## 4. Verification

Result: **7 fetched · 8 secondary · 1 unverified · 0 contradicted.** The cyber.gov.au, PSPF and OAIC sites timed out or returned 403.

| Claim | Tag | Fix applied |
|---|---|---|
| C1, C2, C4, C5 | fetched | — |
| C3 | fetched | "Any type of system" is cited to S2. |
| C6 | secondary | "Any source" is 6.1.3 NOTE 1, cited via the ANAB comparison (added to S5). |
| C7 | secondary | S7 URL corrected. |
| C8 | secondary | The PSPF number (formerly Policy 10) may have changed; cited as context only. |
| C9 | secondary / local fetched | Now reads "126 of 1,143 controls" (1,192 rows include 49 principles). |
| C10 | secondary | **ASD Essentials launched 15 Oct 2026** after a June–July consultation. E8 guidance became the first chapter, *Essentials for enterprise IT*, which uses priority phases, not maturity levels. Ratings don't convert, and there's no mandatory changeover date. The project keeps the E8 ML model (Nov 2023) as its assessed baseline. |
| C11 | fetched | OLIR status isn't claimed. The verifier found malformed ISO values in the local CSF file (GV.OC-01, GV.OC-02, GV.RR-03). The cause was NIST export quirks (stray commas, an empty "Annex A Controls:", combined values). `flatten_csf.py` now normalises them, the file has been regenerated with 0 malformed values, and the 800-53 column is unchanged. |
| C12, C14 | unverified / secondary | Worded as "none found in this review". |
| C13, C15 | secondary | — |
| C16 | fetched | The 10-business-day trigger applies to weaknesses not expected to be fixed promptly. The contract route is CPG 234 guidance ("should"). |
