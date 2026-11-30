# NIST SP 800-37 Rev 2 (RMF): reference

**Source:** NIST "About the RMF" page; SP 800-37r2 (Dec 2018); NIST CSF FAQ.

## What it is
- "The RMF provides a disciplined, structured, and flexible process for managing security and privacy risk" and "promotes near real-time risk management and ongoing information system and common control authorization".
- NIST: "SP 800-37 provides a methodology to select CSF outcomes". The RMF "can be applied to new and legacy systems, any type of system or technology".
- **Common control:** "A security or privacy control that is inherited by multiple information systems or programs" (SP 800-37r2 / 800-53r5). Example: Microsoft-operated encryption and log protection, inherited and evidenced by Microsoft's IRAP report.

## The 7 steps, and how this project uses each
| Step | NIST | This project (private Australian firm, M365 tenant) |
|---|---|---|
| Prepare | Organisation- and system-level preparation | ISMS context, roles, risk appetite (ISO cl. 4–6) |
| Categorize | "Categorize the system and information … based on an impact analysis" | **Tailored:** ISM/PSPF classification (up to OFFICIAL: Sensitive) plus business impact, **not** FIPS 199 / SP 800-60 |
| Select | "Select the set of NIST SP 800-53 controls … based on risk assessment(s)" | Selection basis is ISM at OFFICIAL: Sensitive, plus E8/Essentials and risk. Each control row carries one 800-53 ID as its mapping key. |
| Implement | Implement and document | Purview scripts in `purview/`, `entra/` |
| Assess | "determine if the controls are in place, operating as intended, and producing the desired results" | Evidence collected **once** per control (exports, screenshots, tests) |
| Authorize | "Senior official makes a risk-based decision to authorize the system" | **Tailored:** the authorising official is the firm's **Risk & Compliance partner** (not a federal AO) |
| Monitor | "Continuously monitor control implementation and risks" | Compliance Manager, audit, DSPM, quarterly ISM review |

## The ISM's variant
ASD's ISM risk framework *draws on* SP 800-37 r2, but has **6 steps**: define the system, select, implement, assess, authorise, monitor. It has no separate Prepare step, and "define the system" replaces Categorize. (Search snippet of ASD's Sept 2026 "Using the cyber security framework"; the page timed out.)
