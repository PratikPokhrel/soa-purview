# OAIC: Privacy Act APPs, NDB scheme, TFN Rule (reference)

**Source quality:** oaic.gov.au returned 403 and legislation.gov.au gave only tables of contents during research. The wording below is from OAIC guidance as quoted in search results and law-firm summaries. **Check the primary text before quoting it in a deliverable**, using `scripts/pdf_text.py` on the Privacy Act compilation PDF.

## Obligations in scope
| Obligation | What it requires (summary) | Typical Purview support |
|---|---|---|
| **APP 11.1** | Take reasonable steps to protect personal information from misuse, interference and loss, and from unauthorised access, modification or disclosure | Labels, DLP, access control, audit |
| **APP 11.2** | Destroy or de-identify personal information that is no longer needed for any permitted purpose, unless it is in a Commonwealth record or the law or a court/tribunal requires it to be kept | Retention and disposition |
| **APP 11.3** (from 11 Dec 2024, Privacy and Other Legislation Amendment Act 2024) | "Reasonable steps" include **technical and organisational measures** | Supports treating labels, DLP and encryption as APP 11 measures |
| **APP 8** | Cross-border disclosure: take reasonable steps so overseas recipients don't breach the APPs | DLP on external sharing to non-approved jurisdictions |
| **APP 1.7–1.9** (from 10 Dec 2026) | Privacy policies must describe substantially automated decisions that use personal information | DSPM for AI / Copilot governance (supporting) |
| **NDB scheme** (Part IIIC) | Assess a suspected eligible data breach within 30 days; notify the OAIC and affected individuals if eligible | Audit, eDiscovery, Activity explorer, DSI to scope the breach |
| **TFN Rule 2015** (Privacy (Tax File Number) Rule, made under the Privacy Act, administered by the OAIC) | Use TFNs only for permitted purposes, protect them, destroy them when no longer needed | TFN sensitive info type → DLP, auto-labelling, disposition |

## What OAIC references
OAIC's data-breach guidance lists ASD's ISM, the Essential Eight Maturity Model, and the AS/NZS ISO/IEC 27000 series as "other sources of information". These are **pointers, not a control mapping**. OAIC's *Guide to securing personal information* is non-binding and is being updated for the 2024 amendments.

## How this project treats it
- An **obligation**, mapped to SoA rows by analyst judgement. OAIC publishes no mapping.
- The Privacy Act **statutory tort** (court-enforced) is a **legal driver**, not an OAIC obligation.
