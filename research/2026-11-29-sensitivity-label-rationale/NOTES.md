# NOTES — Why each sensitivity label exists

Evidence log. Lead: main session. Run: research pipeline (standard depth), 2026-11-29. Output: `REPORT.md` here; final rationale in `.claude/knowledgebase/sensitivity-label-rationale.md`.

## 0. Sharpened question

**As asked:** "Why did we create these sensitivity labels? Which compliance or framework says to create this?"

**In my own words:** For each of the 12 labels and 3 label groups in the tenant, the user wants the **verified legal, regulatory or framework basis** behind it, so the design can be defended to an assessor, client or interviewer. Being honest about this means separating three things:
- **(a) Mandated:** a rule that requires a classification scheme or marking (e.g. PSPF markings, ISM-0270).
- **(b) Required outcome:** a rule that requires protecting a type of information, where the label is our chosen control for it (e.g. tipping-off, insider trading, client confidentiality).
- **(c) Design choice:** something no rule requires, where the label is good practice or a business decision.

**Success criteria**
1. Every label and label group maps to one or more specific, current provisions (Act and section, standard clause, ISM control ID), each verified against a primary source.
2. Each mapping is honestly classified as mandated, required outcome or design choice.
3. Each label's protection settings (who sees it, encryption, marking) are traced to the provision they serve.
4. Any claim in the SoA's obligations register (§2) that the sources don't support is flagged.

**Scope:** Australia, current law and standards as at Nov 2026; ISO/IEC 27001:2022; NIST SP 800-53 r5.2.0; NIST CSF 2.0; ISM Sept 2026; PSPF current release.

**Labels in scope** (from `purview/01-New-SensitivityLabels.ps1` and SoA §3):
- Public
- General (default; marking "INTERNAL")
- OFFICIAL
- **Confidential** group: Client · Regulated Client (APRA) · Engagement Restricted (encrypted, author chooses the engagement team)
- **Highly Restricted** group: Deal - Inside Information (encrypted to `lbl-deal-insiders`) · AML-SMR (encrypted to `lbl-aml-compliance`)
- **OFFICIAL Sensitive** group: base · Personal Privacy · Legal Privilege · Legislative Secrecy
- Deliberately not created: UNOFFICIAL, PROTECTED, SECRET, TOP SECRET

## 1. Sub-questions

| # | Sub-question |
|---|---|
| Q1 | Firm-wide classification (Public, General, Confidential \ Client, Engagement Restricted): what requires an organisation to classify and label information, and to keep client information confidential? (ISO 27001:2022 A.5.12/A.5.13; NIST SP 800-53 AC-16, MP-03; CSF 2.0 ID.AM-05/PR.DS; APES 110 s114; TASA Code of Professional Conduct; Privacy Act APP 11) |
| Q2 | Regulated Client (APRA): what does APRA CPS 234 require of regulated entities about classifying information assets, and how do its obligations reach third-party service providers such as audit and advisory firms? |
| Q3 | Highly Restricted \ Deal - Inside Information and \ AML-SMR: Corporations Act insider trading (s1043A, Chinese walls defence s1043F) and AML/CTF Act tipping-off (s123), SMR obligations (s41), and whether and when Tranche 2 makes accountants reporting entities. |
| Q4 | Government labels: PSPF requirements for protective markings, OFFICIAL / OFFICIAL: Sensitive, Information Management Markers, the email protective marking standard; ISM-0270/0271/0272; whether and how PSPF/ISM obligations apply to a private contractor. |

## 2. Sources

All accessed 2026-11-29. **Read** column: read = page or file read; summary = fetch-tool summary; snippet = search result only; timeout = primary site timed out.

| ID | Title | Publisher | Version | Type | Read | URL / path |
|---|---|---|---|---|---|---|
| S1 | NIST SP 800-53 r5.2.0 (AC-16, MP-03, RA-02) | NIST | r5.2.0 | primary | file | `data/oscal/nist-800-53_r5.2.0_controls.tsv` |
| S2 | NIST CSF 2.0 core (ID.AM-05, PR.DS-01/02) | NIST | 2.0 | primary | file | `data/csf/csf-2.0_core.tsv` |
| S3 | ISO/IEC 27002:2022 controls 5.12 / 5.13 (summary) | ISMS.online | 2022 | secondary | snippet | https://www.isms.online/iso-27002/control-5-13-labelling-of-information |
| S4 | Tax Agent Services Act 2009, s30-10 Code of Professional Conduct | Federal Register of Legislation | compilation 2026-10-01 | primary | summary | https://www.legislation.gov.au/C2009A00013/latest/text |
| S5 | APES 110 Code of Ethics (compiled July 2025), s114 Confidentiality | APESB | July 2025 | primary | not rendered | https://apesb.org.au/standards-guidance/apes-110-code-of-ethics/ |
| S6 | APP 11 guidelines (Chapter 11) | OAIC | upd. 2025-10-03 | primary | snippet (403) | https://www.oaic.gov.au/privacy/australian-privacy-principles/australian-privacy-principles-guidelines/chapter-11-app-11-security-of-personal-information |
| S7 | CPS 234 Information Security | APRA | effective 2019-07-01 | primary | summary | https://www.apra.gov.au/standards/cps-234 ; https://legislation.gov.au/F2018L01745/asmade/2018-12-12/text/original/pdf |
| S8 | CPG 234 Information Security | APRA | June 2019 | primary | summary | https://www.apra.gov.au/practice-guides/cpg-234 |
| S9 | CPS 230 Operational Risk Management | APRA | commences 2026-07-01 (amended determination) | primary | summary | https://www.apra.gov.au/standards/cps-230 |
| S10 | AML/CTF Amendment Act 2024 (Sch 5 item 2 new s123; Sch 3 Table 6; commencement) | Federal Register of Legislation | as made 2024-12-10 | primary | read | https://www.legislation.gov.au/C2024A00110/asmade/2024-12-10/text |
| S11 | AUSTRAC tipping-off and Tranche 2 guidance | AUSTRAC | 2025-26 | primary | snippet (timeout) | https://www.austrac.gov.au/business/core-guidance/reporting/suspicious-matter-reports-smrs/tipping |
| S12 | Corporations Act 2001 ss1042A, 1043A, 1043F | Federal Register of Legislation | latest | primary | not retrieved (TOC only) | https://www.legislation.gov.au/C2004A00818/latest/text |
| S13 | ASIC v Citigroup [2007] FCA 963 (commentary) | Legal500 / Mondaq | — | secondary | summary | https://www.legal500.com/intelligence/australia/corporate-commercial-law/asic-v-citigroup-the-compliance-implications |
| S14 | ISM v2026.09.4 controls (0270, 0271, 0272, 1089, 0565) | ASD (local copy) | Sept 2026 | primary | file | `data/oscal/ism_v2026.09.4_controls.tsv` |
| S15 | Sensitivity label configuration for the Australian Government (quotes PSPF 2026 Req 61) | Microsoft Learn | 2026-08-25 | secondary (quotes primary) | read | https://learn.microsoft.com/en-us/compliance/anz/pspf-label-configuration |
| S16 | Sensitivity label taxonomy for the Australian Government (IMMs optional; ISM-0272) | Microsoft Learn | 2025-06-23 (PSPF 2024) | secondary | read | https://learn.microsoft.com/en-us/compliance/anz/pspf-required-labels |
| S17 | PSPF Release 2026 (Req 61; contracted providers 0039-0048) | Attorney-General's Dept | July 2026 | primary | timeout | https://www.protectivesecurity.gov.au/system/files/2026-07/pspf-release-2026_6.pdf |
| S18 | Email protective marking format (subject marking, X-Protective-Marking header) | Microsoft Learn (cites AGD standard) | 2025-06-23 | secondary | read | https://learn.microsoft.com/en-us/compliance/anz/pspf-identifying-info |
| S19 | ANAO: Management of cyber security supply chain risks | ANAO | 2022-23 | secondary | snippet | https://www.anao.gov.au/work/performance-audit/management-cyber-security-supply-chain-risks |

## 3. Claims

**Firm-wide labels (Public, General, Confidential \ Client, Engagement Restricted)**
- C1. NIST SP 800-53 AC-16 requires the ability to associate organisation-defined security and privacy attributes with information and to retain them. It prescribes no label names. [S1]
- C2. NIST MP-03 requires system media to be marked with distribution limitations, handling caveats and security markings "(if any)". RA-02 requires security categorisation of systems and the information they handle. [S1]
- C3. NIST CSF 2.0 ID.AM-05: "Assets are prioritized based on classification, criticality, resources, and impact on the mission". PR.DS-01/02 protect data at rest and in transit. CSF is voluntary. [S2]
- C4. ISO/IEC 27001:2022 Annex A includes 5.12 Classification of information and 5.13 Labelling of information, with labelling following the scheme adopted under 5.12. They apply to a firm that certifies or claims conformance. [S3]
- C5. TASA 2009 s30-10 (Code of Professional Conduct) says a registered tax practitioner must not disclose information about a client's affairs to a third party without the client's permission, unless there is a legal duty to do so. [S4]
- C6. APES 110 Section 114 requires members to keep confidential the information they acquire through professional and business relationships. It was amended from 1 Jan 2025 by the technology amendments. [S5]
- C7. Privacy Act APP 11 requires reasonable steps to protect personal information from misuse, interference, loss and unauthorised access, modification or disclosure, and to destroy or de-identify it once it is no longer needed. [S6]
- C8. No Australian law was found that requires a private firm to classify or label information, or to use specific label names. Classification and labelling come from frameworks the firm adopts (ISO 27001, NIST) and from contracts. [S1-S6; absence finding]

**Regulated Client (APRA)**
- C9. CPS 234 para 20 requires an APRA-regulated entity to classify its information assets by criticality and sensitivity, including assets managed by related parties and third parties. [S7]
- C10. CPS 234 places its obligations on the APRA-regulated entity: para 16 to assess the information security capability of related and third parties managing its information assets, and paras 21 and 27 on controls and testing. It reaches a service provider through the entity's contracts, not directly. [S7][S8]
- C11. CPS 230 requires a formal, legally binding agreement for arrangements with material service providers. The current determination commences 1 July 2026. [S9]
- C12. Nothing in CPS 234 requires a service provider to keep a client-specific sub-label. The Regulated Client (APRA) label is a design choice that supports the client's classification, control-testing and notification duties. [S7; absence finding]

**Highly Restricted \ Deal - Inside Information**
- C13. Corporations Act s1043A prohibits dealing (or procuring someone else to deal) in financial products while holding inside information, and communicating it to someone likely to deal. This is insider trading. [S12]
- C14. s1043F gives a body corporate a defence (a "Chinese wall") if it had arrangements that could reasonably be expected to ensure the inside information was not communicated to the person who made the decision. [S12][S13]
- C15. In ASIC v Citigroup [2007] FCA 963 the court treated "adequate arrangements" as an objective test that needs more than written policies, for example physical or logical separation, training, wall-crossing procedures and monitoring. [S13]

**Highly Restricted \ AML-SMR**
- C16. The rewritten AML/CTF Act s123 (in force from 31 March 2025) makes it an offence for a reporting entity, or its officers, employees or agents, to disclose SMR-related information to anyone other than an AUSTRAC entrusted person, where the disclosure would or could reasonably be expected to prejudice an investigation. The penalty is 2 years' imprisonment or 120 penalty units, or both. [S10]
- C17. The covered information includes the fact that an SMR has been or must be given, the report itself, copies of it, and information including the formation or existence of a suspicion. [S10]
- C18. The 2024 Amendment Act adds a Table 6 of "professional services" that are designated services, for example assisting with buying or selling a body corporate, creating or restructuring companies or legal arrangements, managing client money, acting as nominee director, and providing a registered office. Ordinary audit and tax compliance services are not listed. [S10]
- C19. The main Tranche 2 obligations apply to Table 6 services from 1 July 2026. [S10][S11]
- C20. From 31 March 2026, reporting entities' AML/CTF programs must include policies to prevent tipping off. [S11]

**Government labels (OFFICIAL, OFFICIAL: Sensitive + IMMs)**
- C21. The PSPF applies directly to non-corporate Commonwealth entities and reaches private firms through contract terms. PSPF Release 2026 contains requirements on contracted service providers (0039-0048). [S17][S19]
- C22. PSPF Release 2026 Requirement 61 says security classified information is clearly marked with its classification (and a caveat when relevant) using text-based markings, unless that is impractical. Text-based markings are optional for UNOFFICIAL and OFFICIAL. [S15][S17]
- C23. Information Management Markers (Personal Privacy, Legal Privilege, Legislative Secrecy) are optional under the PSPF. [S16]
- C24. The email protective marking standard uses `[SEC=OFFICIAL:Sensitive]` subject markings and the X-Protective-Marking header, with IMMs carried in an ACCESS field. [S18]
- C25. ISM (Sept 2026), all applying to NC, OS, P, S and TS systems: [S14]
  - ISM-0270: markings reflect the highest sensitivity or classification of the subject, body and attachments;
  - ISM-0271: tools don't automatically insert markings into emails;
  - ISM-0272: tools don't allow selection of markings the system isn't authorised for;
  - ISM-1089: no lower marking on reply or forward;
  - ISM-0565: block, log and report emails with inappropriate markings.
- C26. Under ISM-0272, PROTECTED, SECRET and TOP SECRET labels should not be available to users on a system that isn't authorised for them. [S14][S16]

## 4. Verification

The verifier re-checked every claim: **9 fetched · 15 secondary · 2 unverified · 0 contradicted.**

Several legal primary sources blocked automated access:
- AustLII, OAIC, ATO and APH returned 403;
- legislation.gov.au returned tables of contents only;
- PDFs from legislation.gov.au and APESB couldn't be rendered;
- PSPF, AUSTRAC, TPB and ANAO timed out.

As a result, many legal points rest on secondary sources that quote the law, such as law firms, CPA Australia and Microsoft quoting the PSPF.

| Claim | Tag | Fix applied |
|---|---|---|
| C1, C2 | fetched | Added: AC-16 isn't in any SP 800-53 baseline, and MP-03 is moderate/high only, so both are cited as good practice, not hard requirements. |
| C3 | fetched | — |
| C4 | secondary | Annex A controls can be excluded with justification in an ISO SoA (cl. 6.1.3), so they aren't automatically mandatory. |
| C5 | secondary | TPB quotes item 6 exactly: "Unless you have a legal duty to do so, you must not disclose any information relating to a client's affairs to a third party without your client's permission." |
| C6 | secondary | Wording changed to "respect the confidentiality of" (R114.1). The primary text couldn't be rendered. |
| C7 | secondary | Added APP 11.2's conditions (no longer needed for any permitted purpose, not a Commonwealth record, no legal duty to keep) and APP 11.3 (2024): reasonable steps include "technical and organisational measures". |
| C8 | **rescoped** | Too broad: CPS 234 para 20 legally binds APRA-regulated entities to classify. Now reads: no law requires a firm that is **neither APRA-regulated nor a Commonwealth entity** to classify, label or use particular names. Its duties come from adopted frameworks and from contracts that pass down CPS 234 or PSPF obligations. |
| C9 | fetched | Exact text: "An APRA-regulated entity must classify its information assets, including those managed by related parties and third parties, by criticality and sensitivity." The paragraph number was inferred, not visible on the page. |
| C10 | fetched | Para 16: "the APRA-regulated entity must assess the information security capability of that party". The contract route is inferred, consistent with CPG 234. |
| C11 | fetched | Wording changed to "material arrangements". |
| C12 | fetched (absence holds) | Phrased as "not required by CPS 234 itself"; a client contract may still impose it. |
| C13 | secondary | — |
| C14 | secondary + fix | Added the full s1043F elements: (a) arrangements that could reasonably be expected to ensure the information wasn't passed to the decision-maker and no advice was given by anyone holding it; (b) it wasn't in fact passed on; (c) no such advice was given. |
| C15 | secondary + fix | Changed to "physical separation" and added disciplinary sanctions. |
| C16 | secondary | Core wording, date and penalty confirmed via AUSTRAC. "Officers, employees or agents" wasn't re-confirmed. |
| C17 | **unverified** | Rests on the scout's reading of the Act (S10). Presented with that caveat. |
| C18 | secondary + fix | Changed to "acting as (or arranging) a director, secretary, partner, trustee or nominee shareholder, or providing a registered office". Audit, tax and bookkeeping aren't listed. |
| C19 | secondary | CPA Australia: commenced 31 Mar 2026, applies from 1 Jul 2026; enrolment 31 Mar to 29 Jul 2026. |
| C20 | secondary | AUSTRAC: "You must adopt and maintain AML/CTF policies in your AML/CTF program to prevent tipping off". |
| C21 | secondary / **numbers unverified** | Requirement numbers 0039–0048 removed. Finance panel terms ("Service providers must comply with the Protective Security Policy Framework") support reach by contract. |
| C22 | secondary | Requirement 61 wording as quoted by Microsoft (PSPF 2026). |
| C23 | secondary (version) | "IMMs optional" is confirmed for PSPF 2024 only, not re-confirmed for 2026. |
| C24 | secondary | — |
| C25 | fetched + fix | ISM-0270 also requires markings to be applied to emails. |
| C26 | fetched | ISM-0272 regulates the marking tool; not publishing the labels is how that's met. |
