# Microsoft Purview Solutions - Technical Reference

Verified against Microsoft Learn on 2026-11-28 (page dates in brackets). Portal: https://purview.microsoft.com. PowerShell: `Connect-IPPSSession` (Security & Compliance) and `Connect-ExchangeOnline`.

---

## 1. Audit
[audit-solutions-overview; audit-log-retention-policies; service description 2026-11-19]

| Item | Audit (Standard) - BP/E3 | Audit (Premium) - E5 / Purview Suite / PS-BP |
|---|---|---|
| Default retention | 180 days | 1 year for Exchange, SharePoint, OneDrive, Entra ID records; other record types 180 days unless a policy sets otherwise |
| Custom retention policies | No | Yes - by record type, activity, user; up to 1 year; **10 years with the 10-year audit retention add-on per user (not retroactive)** |
| Search | Portal Audit search, `Search-UnifiedAuditLog`, Office 365 Management Activity API, Graph Audit Log Query API | Same + higher API bandwidth, intelligent-insight events |
| Copilot interactions | Logged (when Copilot licensed) | Logged |

**Key facts for controls**
- Unified audit log (UAL) is a central, Microsoft-hosted, customer-immutable log for Microsoft 365 workloads. Records use a common JSON schema (CreationTime, Operation, UserId, Workload, ObjectId, ClientIP, plus workload fields).
- Check ingestion is on: `Get-AdminAuditLogConfig | fl UnifiedAuditLogIngestionEnabled` (Exchange Online PowerShell).
- Records are not real-time - availability latency can be up to hours; stream to Sentinel (Microsoft 365 / Defender XDR connectors) for near-real-time analytics and long-term retention.
- Covers label apply/change/remove (with justification), DLP rule matches, endpoint DLP file activities, eDiscovery actions, retention/disposition actions, admin changes.

## 2. Information Protection (sensitivity labels)
[service description; ANZ PSPF guide 2026-09-01]

- **Labels** = persistent metadata on files, emails, meetings, sites/groups/Teams (container labels), Power BI, Fabric and (via Data Map) Azure data. Up to 500 labels per tenant; sublabels for caveats/IMMs.
- **Label policies** publish labels to users/groups; settings: default label (documents/emails/meetings/sites separately), **mandatory labelling**, **justification to remove or lower a label**, custom help link, inherit label from attachments (email).
- **Content marking**: header, footer, watermark; colour.
- **Encryption** (Azure Rights Management, AES-256): assign permissions now (users/groups/domains, usage rights, expiry, offline access) or let users assign (Do Not Forward / Encrypt-Only). DKE (E5) for highest-sensitivity on-prem key; Customer Key (E5) for service-encryption keys.
- **Container labels**: privacy (public/private), external sharing, guest access, unmanaged device access (via Entra CA), authentication context.
- **Auto-labelling (E5)**: client-side (recommend or automatically apply in Office apps) and service-side (SharePoint/OneDrive at rest, Exchange in transit), based on SITs, EDM, trainable classifiers, x-header/subject patterns.
- **Data classification**: Content explorer (where labelled/SIT-matched items are), Activity explorer (label & DLP activity), SITs (300+ built-in incl. Australian TFN, Medicare, passport, driver licence), EDM, trainable classifiers.
- **Message encryption**: Office 365 Message Encryption (BP/E3); Advanced Message Encryption (E5: branding, revocation, expiry).
- **Information protection scanner**: on-prem file shares/SharePoint - discovery with E3, labelling with E5.

## 3. Data Loss Prevention
[dlp-learn-about-dlp 2026-09-16]

| Location | Licence | Notes |
|---|---|---|
| Exchange, SharePoint, OneDrive | BP / E3 | Existing SPO/ODB items are scanned; existing mailbox items are not |
| Teams chat & channel | E5 / Purview Suite | Can hide/block message content |
| Endpoint (Windows 10/11, latest 3 macOS) | E5 / Purview Suite | Copy to USB/removable media, network share, print, clipboard, upload to cloud/unallowed browser, Bluetooth, RDP; removable-storage device groups; restricted app groups |
| On-prem repositories (scanner) | E5 | |
| Microsoft 365 Copilot / Copilot Chat | Prompt safeguarding: all Copilot users; restrict processing of labelled files/emails: E5 | Copilot location listed as preview on the DLP overview page |
| Edge for Business inline / network (unmanaged AI & cloud apps) | E5, pay-as-you-go | ChatGPT, Gemini, DeepSeek etc.; network option limited to Defender for Cloud Apps catalogue apps |
| Fabric / Power BI, non-Microsoft connected apps (Box, Dropbox, Google, Salesforce) | E5; connected apps preview | |

- **Conditions**: SITs, EDM, trainable classifiers, sensitivity labels, retention labels, x-header / subject / document property patterns, sender/recipient domains, content shared externally.
- **Actions**: policy tip, notify, block, **block with override + business justification**, restrict access/quarantine at rest (SPO/ODB), Exchange: set header, modify subject, redirect, deliver to hosted quarantine, encrypt.
- **Simulation mode** (no enforcement) - use it to demonstrate "exfiltration testing" before enforcement. Policies take ~1 hour to take effect.
- **Alerts**: only for rules with incident reports; alerts appear in Defender XDR (kept 6 months) and DLP alerts dashboard (30 days). Integrates with Adaptive Protection (risk-level conditions).

## 4. Insider Risk Management (E5 / Purview Suite)
[insider-risk-management-policy-templates 2026-05-05]

Templates: Data theft by departing users · Data leaks · Data leaks by priority users · Data leaks by risky users · Patient data misuse (preview) · Risky Agents (preview) · Risky AI usage · Risky browser usage (preview) · Security policy violations (+ by departing / priority / risky users - require Defender for Endpoint).
- Triggers/prereqs: HR connector (resignation/termination dates), high-severity DLP policy, Communication Compliance disgruntlement signals, browser extension (Edge/Chrome) for AI/browsing indicators.
- Privacy: pseudonymised usernames by default, role-based access (IRM Analysts/Investigators), forensic evidence (capacity add-on).
- **Adaptive Protection**: assigns users with Elevated/Moderate/Minor risk to DLP, DLM and Entra **Conditional Access** policies dynamically.
- Cases escalate to eDiscovery (Premium).

## 5. Communication Compliance (E5 / Purview Suite)
[communication-compliance 2026-11-26]

Monitors Teams (chat/channel; meeting transcripts preview), Exchange, Viva Engage, Copilot & Copilot Studio prompts/responses, connected AI apps, third-party sources. Templates: inappropriate text, inappropriate images, sensitive info types, financial regulatory compliance, conflict of interest, custom, user-reported messages. Remediation: resolve, tag, notify, escalate, remove Teams message, escalate to eDiscovery (Premium). Global Admin has no access by default.

## 6. Data Lifecycle Management & Records Management
[data-lifecycle-management; records-management 2026-06-25]

- **Retention policies** (BP/E3): Exchange, SharePoint, OneDrive, Microsoft 365 Groups, Teams chats/channels, Viva Engage, Copilot interactions; retain / delete / retain-then-delete. **Static scopes** on BP; **adaptive scopes** (attribute-based) need E5.
- **Retention labels**: item-level; published (BP) or **auto-applied** by SIT/keyword/property/trainable classifier (E5).
- **Records management (E5)**: mark as record (locked/unlocked) or **regulatory record** (cannot be removed even by Global Admin; retention extend-only; must be enabled via PowerShell; not auto-applicable). File plan, **event-based retention**, **disposition review** with **proof of disposition**.
- **Preservation Lock** on retention policies prevents weakening/deletion by admins.
- **Priority cleanup** (E5): expedited deletion of sensitive mailbox items even under holds (cannot override records).
- Archive mailboxes (auto-expanding; 1.5 TB BP/E3, 3 TB E5), inactive mailboxes, PST import.
- MRM tags / journaling are legacy - don't design on them.

## 7. eDiscovery
[edisc; ediscovery legacy - classic experiences retired 31 Aug 2025]

Single unified eDiscovery experience in the Purview portal; Content Search lives inside it as a "Content search" case.
- **Standard features**: cases, search (KQL / condition builder), statistics, holds (case holds on mailboxes, sites, Teams), export.
- **Premium (E5)**: custodians & notifications, review sets, analytics (near-duplicates, email threading, themes), tagging, redaction, Copilot interaction search, advanced indexing automatic.
- **Search & purge** of spilled email (soft/hard delete) for data-spill response.
- All eDiscovery actions are audited.

## 8. Data Security Posture Management (current, GA May 2026)
[data-security-posture-management-learn-about 2026-06-25]

Objectives-based workspace: *Prevent data exposure in Copilot and agent interactions · Prevent oversharing of sensitive data · Prevent exfiltration to risky destinations · Discover sensitive data*. Aggregates DLP, IRM, labels and DSI signals; covers Microsoft 365, Azure, Fabric, AI apps/agents; third-party (GCP, Snowflake, Databricks; partners Varonis, Cyera, BigID, OneTrust) in preview. AI observability for agents; Data Security Posture Agent and triage agents (actions require approval, are audited). Earlier products renamed **DSPM (classic)** and **DSPM for AI (classic)**. Role: Compliance Administrator.

## 9. Data Security Investigations
Pay-as-you-go (storage meter + compute units), no per-user licence; requires Azure subscription in the same tenant. AI-assisted analysis of data involved in an incident; audit search GA (Mar 2026), notifications GA (Jun 2026).

## 10. Compliance Manager
Included with BP (Microsoft Data Protection Baseline). E5/A5/G5: three premium regulation templates free; others purchasable. Check `compliance-manager-regulations-list` for current ISM and NIST 800-53 template names. Improvement actions provide Microsoft-managed (inherited) vs customer-managed split - useful SoA evidence.

---

## Adjacent (non-Purview) products frequently needed to close controls
| Product | Closes |
|---|---|
| Entra ID P1/P2, ID Governance | Conditional Access (incl. insider-risk condition from Adaptive Protection), authentication context, PIM, access reviews, lifecycle workflows, OAuth consent settings |
| Defender for Office 365 | Malicious content filtering of email/attachments (ISM-1234, 0657) |
| Defender for Endpoint / Intune | Device control, BitLocker, removable media enforcement (ISM-1059, 0459), onboarding for Endpoint DLP |
| Defender for Cloud Apps | Shadow-IT/cloud app discovery & session control |
| Microsoft Sentinel | Central SIEM, correlation (AU-6(3)), long-term log retention (ISM-1989) |
| Exchange Online | TLS / MTA-STS / SPF / DKIM / DMARC (ISM-0572, 1589, 0574, 0861, 1540), mail flow rules |
| Microsoft 365 Backup | Backups (ISM-1511, 2151; CP-9) |
