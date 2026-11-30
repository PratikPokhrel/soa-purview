# Build log: Meridian Partners Purview lab

A record of what was built, in order, including what went wrong and how it was fixed. Newest entries go at the bottom. Related: [framework-operating-model.md](framework-operating-model.md) · SoA: [deliverables/SoA-v0.2.md](../../deliverables/SoA-v0.2.md).

**Tenant:** `pratik2.onmicrosoft.com` · **Fictional firm:** Meridian Partners Australia (audit, tax, advisory) · **Authorised up to:** OFFICIAL: Sensitive

---

## Current status (2026-11-30)

| Area | Status | Notes |
|---|---|---|
| Entra users and groups | ✅ Done | 30 staff + 2 break-glass; dynamic groups; group-based licensing |
| Sensitivity labels (12 labels, 3 groups) | ✅ Configured and tested | SoA-01, 02, 06, 07 Configured; SoA-04, 45 partly configured |
| Label publishing policies (LP1, LP2, LP3, LP5) | ✅ Configured and tested | LP2/3/5 created in the Purview portal |
| Container labels (Teams/SharePoint sites) | ⏳ Script ready, not run | `entra/03-Enable-ContainerLabels.ps1` |
| Government-marking DLP | ⏳ Script ready, not run | `purview/02-New-GovMarkingDLP.ps1` (simulation mode) |
| Retention labels, other DLP, auto-labelling, Information Barriers, IRM | ⏳ Not started | SoA build order §7 |
| SoA | ✅ v0.2 | 8-framework model + ISO Annex A table |
| Evidence collection | ⏳ Not started | screenshots from label tests to be filed |

---

## 2026-11-28: Project set-up

1. **Scope agreed.** A Purview deployment for a fictional Australian audit, tax and advisory firm, aligned to the ISM and NIST, producing a Statement of Applicability.
2. **Skills installed** in `.claude/skills/`: `ism`, `nist-800-53`, `purview-controls`.
3. **Control catalogues loaded.** ASD ISM (Sept 2026, v2026.09.4) and NIST SP 800-53 r5.2.0 OSCAL were flattened to `data/oscal/*.tsv` by `scripts/flatten_oscal.py`.
4. **SoA v0.1 written** (`deliverables/SoA-v0.1.md`): obligations register plus 43 rows.
5. **Information Asset Register** (`deliverables/Information-Asset-Register.md`): 17 assets with sensitivity and criticality (CPS 234).
6. **Licensing corrected** from `Get-MgSubscribedSku`. The tenant has no Business Premium: it has 25× Microsoft 365 E5, 25× Office 365 E3, 25× M365 E5 Compliance, 25× Entra ID P2 and 1× Business Standard + Copilot (admin). Plan: `grp-lic-e5` = 24 users; `grp-lic-e3-compliance` = 6 users (Finance, HR, BSO).
7. **Users created** with `entra/01-New-LabUsers.ps1`: 30 fictional staff (attributes for department, employment type, IB segment and clearance) and 2 break-glass accounts.
8. **Groups created** with `entra/02-New-LabGroups.ps1`: dynamic licensing, employment-type and department groups; label-scope M365 groups `lbl-gov-cleared`, `lbl-aml-compliance`, `lbl-deal-insiders`; `grp-breakglass`.

## 2026-11-29: Sensitivity labels

9. **Label script, first run.** `purview/01-New-SensitivityLabels.ps1` failed in three ways:
   - *"is not a label group; a sub-label can only be created under a label group in the modern label scheme"*. **Fix:** parent labels are now created with `-IsLabelGroup`.
   - *"The name 'OFFICIAL: Sensitive' cannot … contain … :"*. **Fix:** label names became "OFFICIAL Sensitive". The visual marking still reads **OFFICIAL: Sensitive**.
   - The script printed "created" even when creation failed. **Fix:** `-ErrorAction Stop` on the remote cmdlets.
10. **Second run.** Labels were created, but publishing failed: *"Label group(s) … can not be published"*. **Fix:** label groups were removed from the policy label lists, so only sub-labels are published and their groups appear automatically.
11. **Label scope corrected to the firm's context** (the user challenged government-agency defaults):
    - **SECRET and TOP SECRET removed.** The firm isn't authorised for them (ISM-0272). DLP blocks those markings instead.
    - **PROTECTED and UNOFFICIAL removed.** The firm is authorised up to OFFICIAL: Sensitive only. UNOFFICIAL is redundant with Public and General.
    - The script now unpublishes and deletes retired labels automatically.
12. **Final label set:** 12 labels in 3 groups.

    | Group | Labels | Encryption |
    |---|---|---|
    | — | Public, General (default), OFFICIAL | None |
    | Confidential | Client, Regulated Client (APRA), Engagement Restricted | Engagement Restricted only (author chooses who) |
    | Highly Restricted | Deal - Inside Information, AML-SMR | Yes, to `lbl-deal-insiders` / `lbl-aml-compliance`; no print, copy or forward |
    | OFFICIAL Sensitive | OFFICIAL Sensitive, … Personal Privacy, … Legal Privilege, … Legislative Secrecy | None. It must flow to agencies; DLP and scoping enforce need-to-know. |

    *Why some labels are encrypted:* encryption is used only where a rule requires that only named people can open the content even after it leaves the firm (insider trading, tipping-off, engagement confidentiality). Everything else uses markings and DLP. Encryption cuts off external recipients, search, DLP inspection and Copilot, and encourages people to downgrade labels.
13. **Label policies.**
    - **LP1 Firm - All Staff** was created by the script.
    - **LP2, LP3 and LP5** failed in PowerShell with *"The specified recipient … couldn't be found"*. Both the group email and the Entra object ID were tried; Exchange did show the groups as GroupMailbox.
    - **Workaround:** created in the **Purview portal**, where the `lbl-*` groups could be selected. The cause is likely a lookup or sync limitation of the Security & Compliance cmdlets with dynamic M365 groups.

    | Policy | Scope | Settings |
    |---|---|---|
    | LP1 Firm - All Staff | All users | Mandatory; justification to downgrade; default General |
    | LP2 Highly Restricted - Deals | `lbl-deal-insiders` | As LP1, plus Deal - Inside Information |
    | LP3 Highly Restricted - AML | `lbl-aml-compliance` | As LP1, plus AML-SMR |
    | LP5 Government - Cleared | `lbl-gov-cleared` | Mandatory; justification; **no default label** (ISM-0271); plus OFFICIAL / OFFICIAL Sensitive |
14. **Tests (passed):**
    - Signed in as **Emma Wilson** (`ra.wilson`, Baseline clearance). Word showed *"Your organization requires you to label this document"* with no label pre-applied, so **LP5 wins**: mandatory labelling, no default (ISM-0271).
    - Emma's label menu showed OFFICIAL and OFFICIAL Sensitive, and not Highly Restricted.
    - Lesson: test as the user in an InPrivate window at office.com. An admin session opening the user's OneDrive gives "You need access".
15. **Design notes recorded:**
    - The base sub-label "OFFICIAL Sensitive" must stay, because a label group can't be applied.
    - Full names are kept because Office shows only the sub-label name once a label is applied.
    - Labels with **user-defined permissions** (Engagement Restricted) can't be used by service-side auto-labelling policies.

## 2026-11-29: Other build scripts (written, not yet run)

16. **`purview/02-New-GovMarkingDLP.ps1`** creates the policy *EXO - Government protective markings* in simulation mode:
    - R1: OFFICIAL Sensitive sent to uncleared staff, warn;
    - R2: PROTECTED/SECRET/TOP SECRET marking in the header, block;
    - R3: inbound OFFICIAL: Sensitive to uncleared staff, warn;
    - R4: unauthorised marking in the subject, block.
17. **`entra/03-Enable-ContainerLabels.ps1`** sets `EnableMIPLabels` on the Entra Group.Unified setting and syncs labels to Entra, so labels can apply to Teams and SharePoint sites.

## 2026-11-29: Framework alignment

18. **NIST CSF 2.0 added.** The official NIST CSF 2.0 Reference Tool export was saved to `data/csf/` and flattened by `scripts/flatten_csf.py` (106 subcategories, with NIST's SP 800-53 r5.2.0 and ISO 27001:2022 references). Every SoA row got CSF citations, plus a coverage map (35/106). SoA-47 (training) and SoA-48 (classification policy) were added for gaps found through the CSF.
19. **Framework scope fixed by the user to 8 frameworks:** NIST CSF 2.0, ASD ISM, Essential Eight, OAIC, NIST SP 800-53, APRA CPS 234, NIST SP 800-37, ISO 27001. Laws outside these (Corporations Act, AML/CTF Act, TASA, APES 110, PSPF, Cyber Security Act) are kept as **legal drivers** only.
20. **Operating model** (verified by the research agents; see [framework-operating-model.md](framework-operating-model.md)):
    - ISO 27001 = management system;
    - SP 800-37 = process;
    - **SP 800-53 = single mapping key**;
    - ISM (at OFFICIAL: Sensitive) and E8 = selection basis;
    - OAIC and CPS 234 = obligations;
    - CSF = reporting.

    Key findings:
    - Only four official crosswalks exist: CSF↔800-53, CSF↔ISO, 800-53↔ISO (NIST) and E8↔ISM (ASD).
    - **ASD Essentials** replaced the Essential Eight model on 15 Oct 2026. E8 (Nov 2023) is kept as an interim baseline only.
21. **Data fix.** The verifier found malformed ISO values in the CSF file, caused by quirks in NIST's export (stray commas, empty entries). `flatten_csf.py` now normalises them, with 0 malformed values left and the 800-53 column unchanged.

## 2026-11-30: SoA v0.2

22. **`deliverables/SoA-v0.2.md`** was generated by `scripts/build_soa_v02.py`. v0.1 is kept for history.
    - **All 48 rows re-anchored:** one SP 800-53 anchor; ISM where one exists ("no ISM equivalent" otherwise); CSF and ISO checked against NIST data (✓ = confirmed by NIST's crosswalk, ISO via CSF two-hop); OAIC / CPS 234 as analyst mappings; a legal-driver column.
    - **87 links are NIST-confirmed.** 23 rows have at least one analyst-only link, which is expected for ISM-, OAIC- and CPS 234-driven rows. SoA-10 and SoA-43 have no NIST-confirmed links.
    - **New sections:** §2 (frameworks / obligations / legal drivers), §4.12 RMF lifecycle (tailored: ISM/PSPF categorisation; authoriser = Risk & Compliance partner), §4.13 Essential Eight (adjacent, interim), and **§8 ISO 27001 Annex A SoA (93 controls: 85 included, 8 excluded** because there's no in-house software development).
    - **Statuses updated:** SoA-01, 02, 06, 07 Configured; SoA-04, 45 Partially configured.

## 2026-11-30: Container labels

23a. **`entra/03-Enable-ContainerLabels.ps1`, first run:** *"The term 'Get-MgDirectorySetting' is not recognized"*. The v1.0 Graph module doesn't include the directory-setting cmdlets. **Fix:** switched to the beta cmdlets (`Get-/New-/Update-MgBetaDirectorySetting`, `Get-MgBetaDirectorySettingTemplate`) from `Microsoft.Graph.Beta.Identity.DirectoryManagement` (installed: 2.41.2), which is what Microsoft's group/site labelling guidance uses. Syntax checked, not yet re-run.

## 2026-11-30: SharePoint/OneDrive file labelling (in progress)

23b. **`Connect-SPOService` fails** with *"Unable to load DLL 'msalruntime'"* and *"No valid OAuth 2.0 authentication session exists"*. It fails both plainly and with `-ModernAuth $true -AuthenticationUrl …/organizations`. The SharePoint Online module tries to use the Windows sign-in broker (WAM), and the broker DLL is missing. **Next:** try `-UseSystemBrowser $true`, or turn the setting on from the Purview portal banner, then set `EnableAIPIntegration` and `EnableSensitivityLabelforPDF`.

## Research and tooling (supporting)

23. **Research pipeline.**
    - Agents: `research-scout`, `research-verifier` and `research-reviewer` in `.claude/agents/`.
    - The `/research` plugin is in `plugins/research/` (local marketplace `infosec-lab`).
    - Agents read PDFs with `scripts/pdf_text.py`.
    - Runs so far (all in `research/`): Microsoft Purview overview, sensitivity-label rationale (verified; write-up pending), framework scope rationalisation.
24. **Skills.**
    - New **`infosec-frameworks`** skill: the operating model, plus a reference file for each of CSF 2.0, E8/Essentials, ISO 27001, RMF, CPS 234 and OAIC.
    - Existing skills fixed: `ism` now cites Sept 2026 and the supplier perspective; `nist-800-53` cites release 5.2.0 and no longer triggers on FedRAMP/CMMC; `purview-controls` has the correct licensing, with PSPF as a legal driver.
25. **Personal Claude Code rules** (user scope, in `~/.cursor/rules/`): `no-env-files` and `no-force-push`, enforced by a hook.

---

## Next steps

1. Run `entra/03-Enable-ContainerLabels.ps1` (labels for Teams and SharePoint sites; SoA-18).
2. Run `purview/02-New-GovMarkingDLP.ps1` (simulation mode; SoA-14, 46). If `lbl-gov-cleared` isn't found, create the policy in the portal.
3. File evidence for the Configured rows in `deliverables/evidence/`: label and policy exports, and the test screenshots.
4. Write the classification and handling policy (SoA-48), which completes ISO A.5.12/5.13.
5. Retention labels and file plan (SoA-22–25).
6. Main DLP policies (TFN, client data, Teams, Endpoint) and auto-labelling (SoA-03, 09–13).
7. Finish `sensitivity-label-rationale.md` (verified research is ready).
