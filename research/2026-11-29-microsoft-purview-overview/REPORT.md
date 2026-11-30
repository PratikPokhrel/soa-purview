# What is Microsoft Purview?

> **Question:** What is Microsoft Purview? Covers its scope and history, its solution areas, which licences unlock what, and how it is assured and positioned for Australian use (late 2026).
> **Date:** 2026-11-29 · **Depth:** standard · **Evidence:** 28 fetched · 2 secondary · 0 unverified (30 claims; see [NOTES.md](NOTES.md)); 5 sources were read through a tool summary, not verbatim · **Reviewed:** red-team review applied (7 accepted points)
> **Scope:** Australia first, US frameworks where they apply. Latest Microsoft Learn pages, ISM Sept 2026, PSPF 2024. Excludes configuration steps, prices and competitors.

## Capsule

- **In plain terms, Purview is the part of Microsoft 365 that protects and governs information.** It labels sensitive files and email, stops them being shared where they shouldn't be, keeps or deletes content on a schedule, records who did what, and finds content for legal or breach investigations. Microsoft groups this into data security, data governance and data compliance, and describes the whole as a set of solutions to "govern, protect, and manage data in the era of AI, wherever your data lives". [S1][S2][S6][S12]
- **It was created in April 2022** by combining Azure Purview (data governance) with the Microsoft 365 compliance portfolio. It is now run from one portal, purview.microsoft.com. [S3][S2]
- **The data governance half is being retired:** Unified Catalog and the classic governance features (formerly Azure Purview) are moving to Microsoft Fabric. They are in maintenance mode until 12 Nov 2027. Data security and compliance, the parts this project uses, are not affected. [S5]
- **Licensing has two tiers.** E3 and Business Premium cover the basics: manual labels, DLP for Exchange/SharePoint/OneDrive, Audit (Standard) and eDiscovery (Standard). Auto-labelling, Teams and Endpoint DLP, Insider Risk Management, eDiscovery (Premium) and Audit (Premium) need E5, Microsoft Purview Suite (formerly the E5 Compliance add-on) or an E5 mini-suite. Copilot-related Purview features also need a Microsoft 365 Copilot licence. Pay-as-you-go billing covers non-Microsoft data, AI apps and some network features. [S15][S16]
- **For Australian use,** Microsoft 365 was IRAP-assessed up to PROTECTED in 2026, but the public announcement doesn't list the services in scope, so Purview isn't confirmed by name. ASD's Blueprint for Secure Cloud builds its labelling, DLP, retention and audit guidance on Purview. Microsoft's IRAP guidance says customers still have to get their own configuration assessed. [S19][S20][S22]

## Findings

### 1. What it is, and where the name came from

Microsoft defines Purview as "a comprehensive set of solutions that helps your organization govern, protect, and manage data in the era of AI, wherever your data lives." [S1] `[fetched]`

It has three solution areas: **data security**, **data governance** and **data compliance**. The portal labels the third one "risk and compliance". [S1][S2] `[fetched]`

The brand was announced on **19 April 2022**. It combined Azure Purview, a data governance service that reached general availability in September 2021, with the Microsoft 365 compliance portfolio. Products were renamed at the same time; for example, Microsoft Information Protection became Microsoft Purview Information Protection. [S3] `[fetched]`, [S4] `[secondary]`

The current **Microsoft Purview portal** (purview.microsoft.com) replaces the retired Purview compliance portal and the classic governance portal. Some features moved to other places in the process and some were retired. [S2] `[fetched]`

### 2. The solution areas today

| Area | Solutions (Microsoft's current names) | What they do |
|---|---|---|
| **Data security** | Information Protection, Data Loss Prevention (DLP), Insider Risk Management (IRM), Information Barriers, Privileged Access Management, Data Security Investigations (DSI), Data Security Posture Management (DSPM) | Classify and protect data, stop it leaving where it shouldn't, detect risky users, separate groups that mustn't share, and investigate incidents [S1][S6] `[fetched]` |
| **Data compliance** | Audit, eDiscovery, Data Lifecycle Management, Records Management, Communication Compliance, Compliance Manager | Log activity, find and hold content for legal matters, retain and delete content, manage records, monitor communications, and track compliance posture [S1][S12] `[fetched]` |
| **Data governance** *(being retired)* | Data Map, Unified Catalog | Scan and catalogue data estates. Moving to Microsoft Fabric; no new accounts; maintenance mode until 12 Nov 2027 [S5] `[fetched]` |

Key points within those areas:

- **Sensitivity labels are the foundation.** Microsoft calls them "the foundational capability". They apply encryption, access restrictions and visual markings, and DLP, IRM and other solutions act on them. [S6] `[fetched]`
- **DLP reaches well beyond email.** It covers Microsoft 365 workloads, Windows and macOS endpoints, on-premises file shares, Fabric and Power BI, and non-Microsoft cloud apps. It also inspects inline web traffic through Edge for Business and network data security. The Microsoft 365 Copilot location and some non-Microsoft connected apps (Box, Dropbox, Google Workspace, Salesforce) are in preview. [S7] `[fetched]`
- **DSPM has a new version.** It became generally available in **May 2026**. The earlier versions are now called "DSPM (classic)" and "DSPM for AI (classic)". Partner data sources and the Data Security Posture Agent remain in preview. [S8][S9] `[fetched]`
- **Adaptive Protection** is part of IRM. It uses machine-learning risk levels to tighten DLP automatically, and in preview also Data Lifecycle Management and Entra Conditional Access, for risky users. [S10] `[fetched]`
- **Data Security Investigations** uses generative AI to analyse the data involved in an incident. It is billed pay-as-you-go or by capacity, with no per-user licence. [S11] `[fetched]`
- **Audit retention.** Audit (Standard) keeps records for **180 days**; logs created before 17 Oct 2023 were kept for 90 days. Audit (Premium) keeps Entra ID, Exchange, OneDrive and SharePoint records for **1 year** by default, and other records for 180 days unless a retention policy says otherwise. **10 years** needs a per-user add-on and doesn't apply to records created earlier. [S13][S16] `[fetched]`
- **Classic eDiscovery has been retired.** Classic Content Search, eDiscovery (Standard) and eDiscovery (Premium) were retired on 31 Aug 2025 in favour of the unified eDiscovery experience. [S14] `[fetched]`

### 3. Licensing

Purview combines **per-user licences**, for Microsoft 365 and endpoints, with **pay-as-you-go** billing for non-Microsoft 365 data sources and some AI and network features. Pay-as-you-go needs the tenant linked to an Azure subscription. [S15] `[fetched]`

| Capability | M365 E3 / O365 E3 / Business Premium | Needs |
|---|---|---|
| Manual sensitivity labels | Included | — |
| DLP on Copilot and Copilot Chat *prompts* | Included (for all Copilot users) | A Copilot licence |
| Automatic (policy-based) labelling | Not included | M365 E5, Purview Suite, IPG mini-suite or Office 365 E5 (EMS E5: client-side only) |
| DLP for Exchange, SharePoint, OneDrive | Included | — |
| DLP for Teams; Endpoint DLP | Not included | M365 E5, Purview Suite or IPG |
| DLP that stops Copilot processing labelled files and email | Not included | M365 E5, Office 365 E5, Purview Suite or IPG |
| Insider Risk Management | Not included | M365 E5, Purview Suite or the IRM mini-suite |
| eDiscovery (Premium) | Not included | M365/O365 E5, Purview Suite or the eDiscovery & Audit mini-suite |
| Audit (Premium) | Not included | E5, Purview Suite, or the Business Premium add-ons |

Sources: [S16] `[fetched]`

**Microsoft 365 E3 and Office 365 E3 are not the same base.**
- Office 365 E3 has no Intune or Entra ID P1. Those matter for onboarding Endpoint DLP devices and for Adaptive Protection's Conditional Access integration.
- In S16, several Copilot-related Purview rights are listed as "Purview Suite + Microsoft 365 Copilot" with the footnote "Requires Microsoft 365 E3".
- So adding Purview Suite to an **Office 365** E3 base doesn't necessarily give exactly the same rights as E5. [S16] `[fetched, via reviewer]`

**Purview Suite:** Microsoft product pages describe "Microsoft Purview Suite" as the new name for the Microsoft 365 E5 Compliance add-on, with no change to the service or price. The service description uses the new name almost everywhere, but it never states the rename. [S16] `[secondary]`

**Business Premium add-ons:** since **September 2025**, Business Premium tenants can buy a "Microsoft Purview Suite for Business Premium" add-on. All Business Premium add-ons combined are capped at **300 seats**. [S16][S17] `[fetched]` Microsoft's announcement says the add-on includes IRM, DLP, eDiscovery (Premium) and more. The licensing service description, however, names it only for Audit (Premium), so its full scope is not confirmed. [S16][S17]

### 4. Australian assurance and positioning

- **IRAP:** Microsoft 365, Azure and Dynamics 365 were independently IRAP-assessed in 2026 for workloads "up to and including" PROTECTED. The reports are in the Service Trust Portal (aka.ms/au-irap). Microsoft notes that IRAP "is not a certification". [S19] `[fetched]` The public announcement doesn't list the services in scope, so whether Purview is named in the assessment isn't confirmed. Microsoft's Azure IRAP guidance says customers remain responsible for having their own implementation assessed. [S20] `[fetched]`
- **ASD Blueprint for Secure Cloud:** the Blueprint's Purview design covers Information Protection, DLP, Compliance Manager, Data Lifecycle Management and Auditing. ASD says its guidance is "largely focussed on email communications". [S22] `[fetched]` ASD describes its settings as "a baseline implementation" and says they "should not be considered as prescriptive". Its PSPF-marking regular expressions don't handle several Information Management Markers used together. [S23] `[fetched]`
- **Email protective markings:** in the Blueprint, a DLP policy reads the email's sensitivity label and writes the matching `X-Protective-Marking` header and `[SEC=…]` subject marking. On inbound mail, auto-labelling works the other way, turning those markings back into labels. [S24][S25] `[fetched]`
- **Microsoft's PSPF mapping:** Microsoft maps Purview capabilities to PSPF requirements. Requirement 67, the email protective marking standard, maps to DLP x-headers, subject markings and labelling email on receipt. The mapping was written against **PSPF Release 2024 and the March 2025 ISM**, which is older than the September 2026 ISM in force now. [S26] `[fetched]`
- **Limits stated by Microsoft:** the guide puts Entra B2B (guest) configuration out of scope and relies on Entra Conditional Access alongside labels. Purview doesn't cover identity on its own. [S26] `[fetched]`

## Framework mapping

These are the ISM controls most directly about Purview's labelling and email marking. The wording was checked against the local ISM v2026.09.4 catalogue [S28] `[fetched]`. Full ISM, NIST SP 800-53 and CSF 2.0 mappings for this project are in [deliverables/SoA-v0.1.md](../../deliverables/SoA-v0.1.md) §4 and §4.11.

| ISM control (Sept 2026) | Statement | Purview capability |
|---|---|---|
| ISM-0270 | Protective markings on emails "reflect the highest sensitivity or classification of the subject, body and attachments" | Sensitivity labels, label inheritance from attachments |
| ISM-0271 | "Protective marking tools do not automatically insert protective markings into emails" | Label policy with no default label for email; see Uncertainties |
| ISM-0272 | Tools "do not allow the selection of protective markings that a system has not been authorised to process, store or communicate" (revised Sep-26) | Publish only the labels the system is authorised for |
| ISM-1089 | When replying or forwarding, tools "do not allow the selection of protective markings lower than previously used" (revised Sep-26) | Partial: Purview can require a justification for downgrading a label but can't block it (project SoA-04, gap G1) |
| ISM-0565 | "Email servers are configured to block, log and report emails with inappropriate protective markings" | Exchange DLP rules matching header and subject markings |
| ISM-1988 | "Event logs are retained in a searchable manner for at least 12 months" | Audit (Premium) 1-year retention for the main workloads, a custom retention policy, or streaming to a SIEM |

**How the rest maps.** These are the project's own mappings, not Microsoft's or ASD's, and use NIST's CSF 2.0 → SP 800-53 r5.2.0 references (data/csf).
- **Labels:** NIST AC-16, which maps to CSF PR.AA-05.
- **DLP:** AC-04, mapping to PR.DS-10.
- **Audit retention:** AU-11, mapping to PR.PS-04.
- **Retention and disposal:** SI-12, mapping to ID.AM-08.
- **Privacy Act:** Purview supports APP 11 (keeping personal information secure, and destroying it when no longer needed) through DLP and retention. Through Audit, eDiscovery and DSI it also supports the 30-day assessment under the Notifiable Data Breaches scheme.
- **APRA CPS 234:** a firm serving APRA-regulated clients can use a dedicated label to identify and report on those clients' data.
- **What Purview doesn't cover:** the **Essential Eight and identity** (MFA, application control, patching, backups) are outside Purview. They belong to Entra ID, Intune and Defender.

## What this means here

For this lab, a fictional Australian audit and advisory firm authorised up to OFFICIAL: Sensitive, with M365 E5 and O365 E3 + E5 Compliance licences:

1. **The project's Purview choice is sound, with three licensing caveats.** It uses the data security and compliance half of Purview, which is unaffected by the governance retirement [S5]. All 30 users get E5-tier Purview *user rights*: auto-labelling, Teams and Endpoint DLP, IRM, eDiscovery (Premium) and Audit (Premium) [S16]. The caveats:
   - **Copilot features** (Copilot DLP for labelled content, Copilot retention, Communication Compliance on Copilot) also need a Microsoft 365 Copilot licence. Some are listed against a *Microsoft* 365 E3 base, which the 6 Office 365 E3 users don't have.
   - **For those 6 users,** check that Intune and Entra ID P1/P2 are licensed before relying on Endpoint DLP device onboarding or Adaptive Protection's Conditional Access integration.
   - **Some SoA items are pay-as-you-go,** not covered by licences: Edge inline DLP for third-party AI (SoA-40) and DSI. They need an Azure subscription. [S15]
2. **Correct audit evidence claims (SoA-28) for ISM-1988.** Audit (Premium) gives 1 year by default **only** for Entra ID, Exchange, OneDrive and SharePoint records, and only for users who hold the licence. Anything else needs a custom retention policy, or the logs streamed to a SIEM through the Management Activity API. [S13][S16]
3. **Update product names.** Use "DSPM" (generally available, May 2026) rather than "DSPM for AI", now called "(classic)", and refer to the unified eDiscovery experience. Classic eDiscovery has been retired. [S8][S9][S14]
4. **Cite IRAP carefully.** Microsoft 365's 2026 IRAP assessment up to PROTECTED is a valid inherited-control reference (SoA-38). Because the firm only needs OFFICIAL: Sensitive, a PROTECTED assessment more than covers it, **provided** the services in scope include the ones Purview uses. Check that in the full report. It also doesn't replace assessing the firm's own tenant configuration. [S19][S20]
5. **Correct the SoA's tiering for Copilot prompt DLP.** DLP on Copilot *prompts* (e.g. SoA-40's TFN-prompt rule) is available to every Copilot user, not only E5 or pay-as-you-go. [S16]
6. **The Blueprint is a baseline to adapt, not a standard.** It was written for government agencies ("not prescriptive"), so the firm should take its email-marking design and leave out agency defaults that don't fit, as the SoA already does. [S23]

## Uncertainties and conflicts

- **ISM-0271 vs DLP header stamping.** ISM-0271 says marking tools must not *automatically insert* markings into emails. The Blueprint uses DLP to write the `X-Protective-Marking` header automatically from the label the user chose.
  - **ASD's rationale points to user choice.** The ISM's email guidelines say "requiring user involvement in the protective marking of emails ensures a conscious decision is made by users" `[secondary: search result; the page fetch timed out]`.
  - **ASD and Microsoft both use header stamping.** The Blueprint, also an ASD publication, stamps the header, and Microsoft maps PSPF Requirement 67 to DLP x-headers. [S24][S26]
  - **A reasonable reading** (analysis, not a ruling): ISM-0271 is about automatic *choice* of a marking, not about converting a label the user chose into its standard header.
  - **Where that reading stops:** default email labels and service-side auto-labelling of outbound government email still fall under ISM-0271. That is why the project's government label policy has no default label (SoA-06).
  - Confirm with the firm's assessor.
- **Business Premium Purview Suite scope.** The announcement [S17] and the licensing service description [S16] disagree about what it includes.
- **IRAP service scope.** The public 2026 announcement doesn't list the assessed services. The full report on the Service Trust Portal needs an Entra sign-in and NDA acceptance.
- **Pages that lag behind.** The Purview overview page [S1], last updated June 2026, still calls DSPM "in preview" and lists Unified Catalog as current. Newer pages [S5][S8] take precedence.
- **Version lag.** Microsoft's PSPF mapping [S26] targets PSPF 2024 and the March 2025 ISM; ISM-0272 was revised in Sept 2026.
- **Things that will change soon.** The ISM is updated quarterly. Purview features move between preview and general availability every month (see [S8]).

## Follow-ups

- Read the 2026 IRAP report on the Service Trust Portal to confirm which Microsoft 365 services, including Purview, were in scope.
- Ask Microsoft or a licensing partner to confirm what the Business Premium Purview Suite add-on actually includes.
- Get the firm's assessor's view on ISM-0271 versus DLP header stamping.
- Update the SoA for Audit (Premium) retention scope, DSPM naming, the unified eDiscovery experience and the tiering of Copilot prompt DLP.
- Ask a licensing partner what Purview Suite rights the 6 users on Office 365 E3 + E5 Compliance actually get, including the Copilot-linked ones.
- Fetch the ISM September 2026 email guidelines in full to cite ASD's ISM-0271 rationale directly.
- **From the reviewer's backlog:**
  - Data residency: where Purview, DSI, DSPM and Copilot process Australian data (APP 8, government contracts, CPS 234).
  - The threat view: what Purview doesn't stop (compromised admins, devices that aren't onboarded, labels removed by justified downgrades, eDiscovery misused after an account compromise).
  - Running cost and effort for a 30-user firm: triaging IRM and Communication Compliance alerts, tuning DLP, and pay-as-you-go spend.
  - Whether ISM-1089 can be enforced more strongly than with justification-only (SoA gap G1).

## Sources

| ID | Title | Publisher | Version / date | Accessed | Type | URL |
|----|-------|-----------|----------------|----------|------|-----|
| S1 | Learn about Microsoft Purview | Microsoft Learn | 2026-05-15 (upd. 2026-06-26) | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/purview |
| S2 | Learn about the Microsoft Purview portal | Microsoft Learn | 2026-08-05 | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/purview-portal |
| S3 | Introducing Microsoft Purview | Microsoft Security Blog | 2022-04-19 | 2026-11-29 | primary (read via tool summary) | https://www.microsoft.com/en-us/security/blog/2022/04/19/the-future-of-compliance-and-data-governance-is-here-introducing-microsoft-purview/ |
| S4 | Azure Purview is now generally available | Azure Updates | 2021-09-28 | 2026-11-29 | secondary (page didn't render; search results) | https://azure.microsoft.com/en-us/updates/azure-purview-is-now-generally-available/ |
| S5 | Learn about data governance with Microsoft Purview | Microsoft Learn | 2026-10-13 (upd. 2026-11-12) | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/data-governance-overview |
| S6 | Microsoft Purview data security solutions | Microsoft Learn | 2026-05-01 (upd. 2026-06-25) | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/purview-security |
| S7 | Learn about data loss prevention | Microsoft Learn | 2026-06-26 (upd. 2026-09-16) | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/dlp-learn-about-dlp |
| S8 | What's new in Microsoft Purview | Microsoft Learn | 2026-10-16 | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/whats-new |
| S9 | Learn about Microsoft Purview DSPM | Microsoft Learn | 2026-05-01 (upd. 2026-06-25) | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/data-security-posture-management-learn-about |
| S10 | Adaptive Protection | Microsoft Learn | 2026-06-26 | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/insider-risk-management-adaptive-protection |
| S11 | Learn about Data Security Investigations | Microsoft Learn | 2026-06-22 (upd. 2026-09-24) | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/data-security-investigations |
| S12 | Microsoft Purview data compliance solutions | Microsoft Learn | 2026-06-04 | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/purview-compliance |
| S13 | Learn about auditing solutions in Microsoft Purview | Microsoft Learn | 2026-05-18 (upd. 2026-07-08) | 2026-11-29 | primary | https://learn.microsoft.com/en-us/purview/audit-solutions-overview |
| S14 | Retirement of legacy eDiscovery tools | Microsoft Learn | 2024-10-31 (upd. 2026-06-11) | 2026-11-29 | primary | https://learn.microsoft.com/purview/ediscovery-legacy-retirement |
| S15 | Learn about Microsoft Purview billing models | Microsoft Learn | 2026-01-05 (upd. 2026-10-30) | 2026-11-29 | primary | https://learn.microsoft.com/en-au/purview/purview-billing-models |
| S16 | Microsoft Purview service description | Microsoft Learn | 2026-11-18 (upd. 2026-11-19) | 2026-11-29 | primary | https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description |
| S17 | New security and compliance add-ons for Microsoft 365 Business Premium | Microsoft Tech Community | 2025-09-03 (upd. 2025-09-12) | 2026-11-29 | primary (read via tool summary) | https://techcommunity.microsoft.com/blog/microsoft-security-blog/introducing-new-security-and-compliance-add-ons-for-microsoft-365-business-premi/4449297 |
| S18 | Microsoft Purview licensing guidance | Microsoft Licensing | — | 2026-11-29 | primary | https://www.microsoft.com/licensing/guidance/Microsoft-Purview |
| S19 | 2026 Independent IRAP Assessments of Microsoft's Azure, Dynamics 365 and Microsoft 365 | Microsoft News | 2026-03-26 | 2026-11-29 | primary (vendor; read via tool summary) | https://news.microsoft.com/source/asia/2026/03/26/irap-au-2026/ |
| S20 | Australia IRAP offering (Azure) | Microsoft Learn | 2023-04-20 (upd. 2024-10-10) | 2026-11-29 | primary | https://learn.microsoft.com/en-us/azure/compliance/offerings/offering-australia-irap |
| S21 | ASD's Blueprint for Secure Cloud | ASD | undated | 2026-11-29 | primary (read via tool summary) | https://blueprint.asd.gov.au/ |
| S22 | Blueprint: Microsoft Purview (design) | ASD | undated | 2026-11-29 | primary | https://blueprint.asd.gov.au/design/shared-services/purview/ |
| S23 | Blueprint: Microsoft Purview (configuration) | ASD | undated | 2026-11-29 | primary | https://blueprint.asd.gov.au/configuration/purview/ |
| S24 | Blueprint: Add PSPF X-header and subject marking | ASD | undated (VER=2025.1) | 2026-11-29 | primary | https://blueprint.asd.gov.au/configuration/purview/data-loss-prevention/policies/add-pspf-x-header-and-subject-marking/ |
| S25 | Blueprint: Email handling | ASD | undated | 2026-11-29 | primary (read via tool summary) | https://blueprint.asd.gov.au/design/shared-services/purview/email-handling/ |
| S26 | PSPF requirements to Microsoft Purview mapping | Microsoft Learn | 2025-06-23 (upd. 2026-09-01) | 2026-11-29 | primary (vendor) | https://learn.microsoft.com/en-us/compliance/anz/pspf-requirements |
| S27 | Purview Information Protection guide for the Australian Government (PSPF) | Microsoft Learn | 2025-06-23 (upd. 2026-09-11) | 2026-11-29 | primary (vendor) | https://learn.microsoft.com/en-us/compliance/anz/pspf-overview |
| S28 | ISM v2026.09.4 controls (local OSCAL extract) | ASD | Sept 2026 | 2026-11-29 | primary | `data/oscal/ism_v2026.09.4_controls.tsv` |
