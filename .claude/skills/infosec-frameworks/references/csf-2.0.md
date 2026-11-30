# NIST CSF 2.0: reference

**Source:** NIST CSWP 29 (Feb 2024); CSF FAQs; CSF 2.0 Reference Tool export (local: `data/csf/`).

## What it is
- "The CSF does not prescribe how outcomes should be achieved. Rather, it links to online resources that provide additional guidance on practices and controls…" (CSWP 29, p.2, fetched via `scripts/pdf_text.py`).
- NIST FAQ: outcomes "are non-prescriptive and can be accomplished through any number of activities"; control sets such as SP 800-53 "serve distinct but complementary purposes from the Cybersecurity Framework".
- It is voluntary.

## Structure
- **6 Functions:** GOVERN (GV), IDENTIFY (ID), PROTECT (PR), DETECT (DE), RESPOND (RS), RECOVER (RC).
- **22 Categories and 106 Subcategories** (the local file also keeps 91 withdrawn CSF 1.1 IDs as pointers).
- **Informative References** link subcategories to other standards. The local file has two: SP 800-53 r5.2.0 (OLIR 186) and ISO/IEC 27001:2022 (OLIR 218/154).
- **Organizational Profile:** "describes an organization's current and/or target cybersecurity posture in terms of cybersecurity outcomes from the CSF Core" (SP 1301).
- **Tiers** (1–4) describe how rigorously risk is managed.

## Coverage map vs Organizational Profile
SoA §4.11 is a **coverage map**: which SoA rows address which subcategories. To be a real **Organizational Profile**, it needs:
- a **Current** state per in-scope subcategory (e.g. Not / Partially / Largely / Fully achieved);
- a **Target** state and a **priority**;
- notes on the gap and the owning programme.

## Subcategories most relevant to a Purview data-protection programme
| ID | Outcome (short) |
|---|---|
| ID.AM-05 | Assets prioritised by classification, criticality, resources, impact |
| ID.AM-07 | Inventories of data and metadata maintained |
| ID.AM-08 | Systems and data managed through their life cycles |
| PR.AA-05 | Access permissions defined, managed, enforced, reviewed (least privilege) |
| PR.AT-01/02 | Awareness and role-based training |
| PR.DS-01 / 02 / 10 | Confidentiality, integrity and availability of data at rest / in transit / in use |
| PR.DS-11 | Backups |
| PR.PS-04 | Log records generated and available |
| DE.CM-03 / 09 | Monitor personnel activity / computing environments and data |
| GV.PO-01/02 | Policy established and reviewed |
| GV.OC-03 | Legal, regulatory and contractual requirements understood |
| RS.MA, RS.AN, RS.CO | Incident management, analysis, communication |

Always read exact wording from `data/csf/csf-2.0_core.tsv` (column `statement`).
