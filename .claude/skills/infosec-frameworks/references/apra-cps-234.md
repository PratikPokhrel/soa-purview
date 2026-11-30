# APRA CPS 234 Information Security: reference

**Source:** apra.gov.au/standards/cps-234 (effective 1 July 2019); CPG 234 (June 2019, guidance only). Paragraph numbers below were inferred from section order, because the HTML page doesn't show them.

## Who it binds
- It binds **APRA-regulated entities** (banks, insurers, super funds). It does **not** bind their service providers directly.
- It reaches a service provider (such as this firm) through the **regulated entity's own duties** and its **contracts**. CPG 234 says security "considerations are appropriately captured in contractual obligations". That's guidance ("should"), not a CPS requirement.

## Key requirements on the regulated entity
| Topic | Requirement (verified wording where quoted) |
|---|---|
| Classification (para 20) | "An APRA-regulated entity must classify its information assets, including those managed by related parties and third parties, by criticality and sensitivity." |
| Third-party capability (para 16) | Where assets are managed by a related or third party, "the APRA-regulated entity must assess the information security capability of that party" |
| Controls (para 21) | Controls are commensurate with vulnerabilities, threats, criticality and sensitivity, including over third-party-managed assets |
| Testing (para 27) | "must test the effectiveness of its information security controls through a systematic testing program" |
| Incident notification | APRA notified "no later than 72 hours" after becoming aware of a material incident |
| Control weakness | APRA notified "no later than 10 business days" after becoming aware of a material control weakness **that it expects it won't be able to fix in a timely manner** |

## What clients typically ask a service provider for (via contract)
- Evidence of information security capability (policies, certifications, test results).
- Classification and handling of the client's data in line with the client's criticality and sensitivity.
- Prompt incident notification, so the client can meet its 72-hour deadline.
- Rights to review or test controls, and remediation of weaknesses.

## How this project treats it
- An **obligation (the client's)**, mapped to SoA rows by analyst judgement. APRA publishes no mapping to ISO or NIST; BSI's third-party mapping is for ISO 27001:2013.
- The *Confidential \ Regulated Client (APRA)* label is a **design choice** that supports the client's para-20 classification and reporting. CPS 234 itself doesn't require it.
- CPS 230 (operational risk) is **out of scope** under the user's 8-framework rule.
