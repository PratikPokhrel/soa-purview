# NOTES — What is Microsoft Purview?

Evidence log for `REPORT.md`. Lead: main session. Run: `/research` (standard), 2026-11-29.

## 0. Sharpened question

**As asked:** "what is perview"

**In my own words:** The user wants a clear, accurate, current explanation of **Microsoft Purview**, the platform this project is building on:
- what it is;
- what it is made of;
- what licences unlock which parts;
- how it is assured for Australian use.

They want it from sources, not from memory, so it can underpin the project's SoA and portfolio write-up.

**Feeds:** project deliverables (SoA, build scripts). It is also a reference explainer for the lab.

**Success criteria**
1. A one-paragraph definition with the current product scope, including how it relates to the former Azure Purview / Microsoft 365 compliance branding.
2. A current list of the solution areas, each in a sentence, using the names Microsoft uses now.
3. A licensing overview that a reader can act on (which plans unlock which capabilities), with versions and dates.
4. The Australian assurance position (IRAP, ASD guidance) and how Purview relates to ISM, NIST SP 800-53 and CSF 2.0, without overstating it.

**Scope and assumptions**
- Product: Microsoft Purview as it stands in late 2026. This covers both Microsoft 365 data security and compliance and the unified data governance side (formerly Azure Purview).
- Jurisdiction: Australia first; US frameworks where they apply.
- Versions: latest Microsoft Learn pages; ISM Sept 2026; SP 800-53 r5.2.0; CSF 2.0.
- Out of scope: step-by-step configuration (already in the project's scripts), pricing amounts, competitor comparisons.

**Organisational context** (for the lead and reviewer only; not given to scouts):
- Lab for a fictional Australian audit, tax and advisory firm.
- Tenant has M365 E5, O365 E3 + M365 E5 Compliance, and Entra P2.
- Authorised up to OFFICIAL: Sensitive.
- Frameworks in play: ISM, PSPF, NIST SP 800-53, CSF 2.0, APRA CPS 234.

## 1. Sub-questions

| # | Sub-question |
|---|---|
| Q1 | What is Microsoft Purview: definition, the product families it covers, and its history (Azure Purview, Microsoft 365 compliance center, the Microsoft Purview portal)? |
| Q2 | What solution areas does Purview include today (data security, data governance, risk and compliance; AI and Copilot features), and what does each do? |
| Q3 | How is Purview licensed? Which Microsoft 365 / Purview plans unlock which capabilities (E3, E5, E5 Compliance, Purview Suite, Business Premium, pay-as-you-go)? |
| Q4 | How is Purview assured and positioned for Australian use (IRAP, ASD Blueprint for Secure Cloud, ISM/PSPF), and what doesn't it cover? |

## 2. Sources

All accessed 2026-11-29. "Read via" says how the scout saw the page: **page** (fetched), **summary** (the fetch tool summarised it), **snippet** (search result only).

| ID | Title | Publisher | Version / date | Type | Read via | URL |
|---|---|---|---|---|---|---|
| S1 | Learn about Microsoft Purview | Microsoft Learn | ms.date 2026-05-15, upd. 2026-06-26 | primary | page | https://learn.microsoft.com/en-us/purview/purview |
| S2 | Learn about the Microsoft Purview portal | Microsoft Learn | ms.date 2026-08-05 | primary | page | https://learn.microsoft.com/en-us/purview/purview-portal |
| S3 | The future of compliance and data governance is here: introducing Microsoft Purview | Microsoft Security Blog | 2022-04-19 | primary | summary | https://www.microsoft.com/en-us/security/blog/2022/04/19/the-future-of-compliance-and-data-governance-is-here-introducing-microsoft-purview/ |
| S4 | Azure Purview is now generally available | Azure Updates | 2021-09-28 | primary | snippet | https://azure.microsoft.com/en-us/updates/azure-purview-is-now-generally-available/ |
| S5 | Learn about data governance with Microsoft Purview | Microsoft Learn | ms.date 2026-10-13, upd. 2026-11-12 | primary | page | https://learn.microsoft.com/en-us/purview/data-governance-overview |
| S6 | Microsoft Purview data security solutions | Microsoft Learn | ms.date 2026-05-01, upd. 2026-06-25 | primary | page | https://learn.microsoft.com/en-us/purview/purview-security |
| S7 | Learn about data loss prevention | Microsoft Learn | ms.date 2026-06-26, upd. 2026-09-16 | primary | page | https://learn.microsoft.com/en-us/purview/dlp-learn-about-dlp |
| S8 | What's new in Microsoft Purview | Microsoft Learn | ms.date 2026-10-16 | primary | page (partial) | https://learn.microsoft.com/en-us/purview/whats-new |
| S9 | Learn about Microsoft Purview DSPM | Microsoft Learn | ms.date 2026-05-01, upd. 2026-06-25 | primary | page | https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about |
| S10 | Help dynamically mitigate risks with Adaptive Protection | Microsoft Learn | ms.date 2026-06-26 | primary | page | https://learn.microsoft.com/en-us/purview/insider-risk-management-adaptive-protection |
| S11 | Learn about Data Security Investigations | Microsoft Learn | ms.date 2026-06-22, upd. 2026-09-24 | primary | page | https://learn.microsoft.com/en-us/purview/data-security-investigations |
| S12 | Microsoft Purview data compliance solutions | Microsoft Learn | ms.date 2026-06-04 | primary | page | https://learn.microsoft.com/en-us/purview/purview-compliance |
| S13 | Learn about auditing solutions in Microsoft Purview | Microsoft Learn | ms.date 2026-05-18, upd. 2026-07-08 | primary | page | https://learn.microsoft.com/en-us/purview/audit-solutions-overview |
| S14 | Retirement of legacy eDiscovery tools | Microsoft Learn | ms.date 2024-10-31, upd. 2026-06-11 | primary | page (verifier) | https://learn.microsoft.com/purview/ediscovery-legacy-retirement |
| S15 | Learn about Microsoft Purview billing models | Microsoft Learn | ms.date 2026-01-05, upd. 2026-10-30 | primary | page | https://learn.microsoft.com/en-au/purview/purview-billing-models |
| S16 | Microsoft Purview service description (licensing guidance) | Microsoft Learn | ms.date 2026-11-18, upd. 2026-11-19 | primary | page | https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description |
| S17 | Introducing new security and compliance add-ons for Microsoft 365 Business Premium | Microsoft Tech Community | 2025-09-03, upd. 2025-09-12 | primary | summary | https://techcommunity.microsoft.com/blog/microsoft-security-blog/introducing-new-security-and-compliance-add-ons-for-microsoft-365-business-premi/4449297 |
| S18 | Microsoft Purview licensing guidance | Microsoft Licensing | — | primary | page (verifier; no rename mention) | https://www.microsoft.com/licensing/guidance/Microsoft-Purview |
| S19 | Now Available: 2026 Independent IRAP Assessments of Microsoft's Azure, Dynamics365 and Microsoft 365 | Microsoft News (Asia) | 2026-03-26 | primary (vendor) | summary | https://news.microsoft.com/source/asia/2026/03/26/irap-au-2026/ |
| S20 | Australia IRAP offering (Azure-specific) | Microsoft Learn | ms.date 2023-04-20, upd. 2024-10-10 | primary | page (verifier) | https://learn.microsoft.com/en-us/azure/compliance/offerings/offering-australia-irap |
| S21 | ASD's Blueprint for Secure Cloud (home) | ASD | undated | primary | summary | https://blueprint.asd.gov.au/ |
| S22 | Blueprint — Microsoft Purview (design) | ASD | undated | primary | page | https://blueprint.asd.gov.au/design/shared-services/purview/ |
| S23 | Blueprint — Microsoft Purview (configuration) | ASD | undated | primary | page | https://blueprint.asd.gov.au/configuration/purview/ |
| S24 | Blueprint — Add PSPF X-header and subject marking (DLP policy) | ASD | undated (header VER=2025.1) | primary | page | https://blueprint.asd.gov.au/configuration/purview/data-loss-prevention/policies/add-pspf-x-header-and-subject-marking/ |
| S25 | Blueprint — Email handling (Purview design) | ASD | undated | primary | summary | https://blueprint.asd.gov.au/design/shared-services/purview/email-handling/ |
| S26 | PSPF requirements to Microsoft Purview capability mapping | Microsoft Learn | ms.date 2025-06-23, upd. 2026-09-01 | primary (vendor) | page | https://learn.microsoft.com/en-us/compliance/anz/pspf-requirements |
| S27 | Microsoft Purview Information Protection guide for the Australian Government — PSPF | Microsoft Learn | ms.date 2025-06-23, upd. 2026-09-11 | primary (vendor) | page | https://learn.microsoft.com/en-us/compliance/anz/pspf-overview |
| S28 | ISM v2026.09.4 controls (local OSCAL extract) | ASD (local copy) | Sept 2026 | primary | file | `data/oscal/ism_v2026.09.4_controls.tsv` |
| S29 | MC939918 — Purview classic compliance portal will retire | Message Center mirror | — | secondary | snippet | https://mc.merill.net/message/MC939918 |

Secondary sources the scouts saw but didn't rely on (Atlan, Dawiso, Petri, RCPmag) are left out of the table.

## 3. Claims

Verification tags are added in step 4.

**What it is (Q1)**
- C1. Microsoft defines Purview as "a comprehensive set of solutions that helps your organization govern, protect, and manage data in the era of AI, wherever your data lives." [S1]
- C2. Purview is grouped into three solution areas: data security, data governance and data compliance. The portal labels the last one "risk and compliance". [S1][S2]
- C3. The Microsoft Purview portal (purview.microsoft.com) replaces the retired Microsoft Purview compliance portal and the classic Microsoft Purview governance portal. Some features moved or were retired. [S2]
- C4. "Microsoft Purview" was announced on 19 April 2022. It combined the former Azure Purview with the Microsoft 365 compliance portfolio, and Microsoft Information Protection became Microsoft Purview Information Protection. [S3]
- C5. Azure Purview (data governance) became generally available on 28 September 2021. [S4]
- C6. Unified Catalog and the classic data governance capabilities (formerly Azure Purview) are being retired as Microsoft consolidates data governance in Microsoft Fabric. No new data governance accounts can be created, existing ones stay in maintenance mode through 12 November 2027, and Purview data security and compliance are not affected. [S5]

**Solution areas (Q2)**
- C7. Data security solutions: Data Loss Prevention, Data Security Investigations, Information Barriers, Information Protection, Insider Risk Management and Privileged Access Management. [S1][S6]
- C8. Microsoft calls sensitivity labels "the foundational capability" of Information Protection. They apply encryption, access restrictions and visual markings, and other Purview solutions use them. [S6]
- C9. DLP covers Microsoft 365 workloads, Windows and macOS endpoints, on-premises file shares, Fabric/Power BI and non-Microsoft cloud apps, with Microsoft 365 Copilot as a preview location. It also covers inline web traffic through Edge for Business and network data security. [S7]
- C10. The new Data Security Posture Management (DSPM) became generally available in May 2026. The earlier versions are now called "DSPM (classic)" and "DSPM for AI (classic)". Partner (non-Microsoft) data sources remain in preview. [S8][S9]
- C11. Adaptive Protection (part of Insider Risk Management) uses machine-learning insider risk levels to apply DLP, Data Lifecycle Management and Entra Conditional Access controls dynamically. The Conditional Access and Data Lifecycle Management integrations are in preview. [S10]
- C12. Data Security Investigations uses generative AI to analyse data involved in security incidents, and is billed pay-as-you-go or by capacity. [S11]
- C13. Data compliance solutions: Audit, Communication Compliance, Compliance Manager, Data Lifecycle Management, eDiscovery and Records Management. [S1][S12]
- C14. Audit (Standard) keeps logs for 180 days (changed from 90 days for logs generated from 17 October 2023). Audit (Premium) keeps them for 1 year by default, and for up to 10 years with an add-on licence. [S13][S16]
- C15. Microsoft retired all classic eDiscovery experiences on 31 August 2025. [S14]

**Licensing (Q3)**
- C16. Purview has two billing models: per-user licences for Microsoft 365 and endpoints, and pay-as-you-go for non-Microsoft 365 data sources and some other capabilities. Pay-as-you-go needs the tenant linked to an Azure subscription. [S15]
- C17. Manual sensitivity labelling is included in Microsoft 365 E3 and Business Premium. Automatic (policy-based) labelling requires Microsoft 365 E5 or Information Protection and Governance (IPG). [S16]
- C18. DLP for Exchange, SharePoint and OneDrive is included in E3 and Business Premium. DLP for Teams and Endpoint DLP are licensed with E5, Purview Suite or IPG. [S16]
- C19. Insider Risk Management is licensed with E5, the Microsoft Purview Suite or the E5 Insider Risk Management mini-suite, not with E3. [S16]
- C20. eDiscovery (Premium) is included in E5, the Purview Suite and the E5 eDiscovery & Audit mini-suite. It is not included in E3. [S16]
- C21. The licensing guidance now lists "Microsoft Purview Suite" where "Microsoft 365 E5 Compliance" used to appear. [S16][S18]
- C22. Since September 2025, a "Microsoft Purview Suite for Business Premium" add-on can be bought on top of Business Premium, capped at 300 seats. [S16][S17]
- C23. DLP that restricts Microsoft 365 Copilot from processing labelled files and emails is not included in E3 or Business Premium. It is included in E5, Purview Suite and IPG. [S16]

**Australian assurance (Q4)**
- C24. Microsoft 365 (with Azure and Dynamics 365) was IRAP-assessed in 2026 for workloads up to and including PROTECTED. Reports are on the Microsoft Service Trust Portal. The assessment covers Microsoft's controls, not a customer's tenant configuration. [S19][S20]
- C25. ASD's Blueprint for Secure Cloud covers Purview Information Protection, DLP, Compliance Manager, Data Lifecycle Management and Auditing, and its guidance is "largely focussed on email". [S22]
- C26. In the Blueprint, a DLP policy sets the X-Protective-Marking header and subject marking from the email's sensitivity label. [S24][S25]
- C27. The Blueprint says its Purview settings are a baseline, not prescriptive, and its PSPF-marking regexes don't support multiple Information Management Markers used together. [S23]
- C28. Microsoft maps Purview to PSPF requirements. Requirement 67 (the email protective marking standard) maps to x-headers set by DLP, subject markings and labelling on receipt. The mapping was written against PSPF Release 2024 and the ISM of March 2025. [S26]
- C29. Microsoft's PSPF guide treats Entra B2B (guest) configuration as out of scope, and relies on Conditional Access alongside labels. [S26][S27]
- C30. ISM v2026.09.4 says: ISM-0270, email markings reflect the highest classification of subject, body and attachments; ISM-0271, marking tools don't insert markings into emails automatically; ISM-0272, tools don't allow markings the system isn't authorised for; ISM-0565, email servers block, log and report emails with inappropriate markings. [S28]

**Conflicts and gaps the scouts reported**
- S1 (June 2026) still calls DSPM "in preview" and lists Unified Catalog as current. The newer S9 and S5 pages take precedence.
- S17 (the Business Premium add-on announcement) lists IRM, DLP, Records and eDiscovery Premium in the Business Premium Purview Suite. The S16 tables name that suite only for Audit (Premium). Its full scope is unconfirmed.
- ISM-0271 versus the Blueprint's automatic header stamping (C26): no source reconciles them.
- No official source lists what Purview *doesn't* cover for the ISM or Essential Eight. Any such limits are an inference.
- The IRAP report itself (its scope and services) is behind a sign-in and was not read.

## 4. Verification

The verifier re-opened each source. **28 fetched · 2 secondary · 0 unverified · 0 contradicted.**

| Claim | Tag | Correction applied in REPORT.md |
|---|---|---|
| C1–C4, C6–C13, C15, C16, C18, C19, C25–C29 | `[fetched]` | None. Notes: C3, S2 calls the governance portal "classic", not retired. C4, the MIP rename appears only in the blog's name table. C12, DSI needs no per-user licence. |
| C5 | `[secondary]` | The S4 page didn't render. The 28 Sep 2021 GA date is backed by search results and a Tech Community post. |
| C14 | `[fetched]` + fix | Audit (Premium) keeps **Entra ID, Exchange, OneDrive and SharePoint** records for 1 year by default; other records are kept 180 days unless a retention policy is set. 10 years needs a per-user 10-Year Audit Log Retention add-on and isn't retroactive. |
| C17 | `[fetched]` + fix | Auto-labelling is in M365 E5, Purview Suite, IPG and Office 365 E5. EMS E5 is client-side only. |
| C20, C23 | `[fetched]` + fix | Add Office 365 E5 to the plans that include them. |
| C21 | `[secondary]` + fix | S16 never states the rename and still has one "E5 Compliance" reference. The rename (E5 Compliance → Microsoft Purview Suite, no change to service or price) is backed only by search snippets of Microsoft product pages. |
| C22 | `[fetched]` + fix | The 300-seat cap is **across all Business Premium add-ons combined**. S17 and S16 disagree on what the BP Purview Suite includes: S16 names it only for Audit (Premium). Keep the caveat. |
| C24 | `[fetched]` + fix | S19 confirms the 2026 IRAP covers Azure, D365 and M365 "up to and including Protected", with reports on the STP, and says IRAP isn't a certification. **It doesn't list the services in scope or name Purview.** The "customer must assess their own implementation" point comes from the Azure-specific S20 (2024), so present it as that page's guidance. |
| C30 | `[fetched]` + fix | ism-0270: "highest sensitivity or classification". ism-0272: tools don't allow *selection* of unauthorised markings (revised Sep-26). |

Source metadata corrected in §2: S6, S13, S14, S18 and S20.

## 5. Review

The reviewer's verdict was **ready after fixes**, with no new research round. All 7 accepted points were applied to REPORT.md:
1. (high) Licensing: "the tenant unlocks everything" was reworded into three caveats: Copilot licence and M365 E3 base, Intune/Entra for the 6 O365 E3 users, and pay-as-you-go items.
2. (high) The licensing table separates M365 E3 from O365 E3, and gains a row for DLP on Copilot prompts (all Copilot users).
3. (medium) ISM-0271: added ASD's rationale (`[secondary]`, search result; page fetch timed out) and the limit of the reading. ISM-1089 and ISM-1988 were added to the mapping, with wording checked against the local ISM extract.
4. (medium) Added "How the rest maps": NIST/CSF anchors taken from NIST's mapping in data/csf, APP 11 and NDB, CPS 234, and the Essential Eight being outside Purview. The reviewer suggested pairing AC-16 with PR.DS-01, but NIST's mapping pairs it with PR.AA-05, so PR.AA-05 was used.
5. (medium) IRAP: the Capsule now attributes the shared-responsibility point and says Purview isn't confirmed in the public scope. Sources read via a tool summary (S3, S17, S19, S21, S25) are marked in the source table.
6. (low) Added a plain-English definition to the Capsule.
7. (low) SoA-28 advice now covers the licensed-users-only condition and SIEM streaming.

Rejected: the Purview Suite rename sourcing (already disclosed), the Business Premium add-on scope (not this tenant), pricing and competitors (out of scope), and the GA date (peripheral). Backlog items were moved to REPORT.md → Follow-ups.
