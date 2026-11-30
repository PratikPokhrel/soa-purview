"""Build deliverables/SoA-v0.2.md from SoA-v0.1.md using the 8-framework operating model.

Usage: python -I scripts/build_soa_v02.py

Model (see .claude/knowledgebase/framework-operating-model.md and the infosec-frameworks skill):
  - one SP 800-53 anchor per row (mapping key)
  - ISM where an ISM control exists (else "no ISM equivalent")
  - CSF 2.0 + ISO 27001 Annex A checked against NIST data (data/csf/csf-2.0_core.tsv);
    a check mark means NIST's crosswalk links the item to the row's 800-53 anchor (ISO via CSF, two-hop)
  - E8 maturity tags from the ISM data
  - OAIC / CPS 234 = analyst mapping; legal drivers = why (not mapped or assessed)
  - adds an ISO 27001 Annex A applicability table (93 controls)
"""
import collections
import re
import sys
from pathlib import Path

sys.stdout.reconfigure(encoding="utf-8")
ROOT = Path(__file__).resolve().parent.parent
V1 = ROOT / "deliverables" / "SoA-v0.1.md"
V2 = ROOT / "deliverables" / "SoA-v0.2.md"

# ---------------------------------------------------------------- reference data
csf, csf_cat = {}, collections.OrderedDict()
by53 = collections.defaultdict(set)          # 800-53 base id -> CSF subcategories
iso_of = {}                                   # CSF subcategory -> set of ISO refs
for line in (ROOT / "data/csf/csf-2.0_core.tsv").read_text(encoding="utf-8").splitlines()[1:]:
    c = line.split("\t")
    if c[1] == "category":
        csf_cat[c[0]] = c[4].split(" (")[0]
    if c[1] != "subcategory":
        continue
    csf[c[0]] = c[4]
    iso_of[c[0]] = {x for x in c[6].split(";") if x.startswith("A.")}
    for ctl in filter(None, c[5].split(";")):
        by53[ctl.upper()].add(c[0])

ism = {}
for line in (ROOT / "data/oscal/ism_v2026.09.4_controls.tsv").read_text(encoding="utf-8").splitlines()[1:]:
    c = line.split("\t")
    ism[c[0].upper()] = {"e8": c[4], "appl": c[3]}

def base53(ctl):  # AC-16(06) -> AC-16
    m = re.match(r"([A-Z]{2})-(\d+)", ctl)
    return f"{m.group(1)}-{int(m.group(2)):02d}"

# ---------------------------------------------------------------- analyst choices per row
# anchor = single SP 800-53 control (mapping key); iso = primary Annex A (analyst, checked against NIST two-hop);
# ism = ISM controls (only where one exists); obl = OAIC / CPS 234 obligations (analyst mapping);
# why = legal drivers (not mapped or assessed)
R = {
 "01": ("AC-16",     "A.5.12; A.5.13", "",                 "APP 11.1",                        "TASA s30-10; APES 110 s114"),
 "02": ("AC-16(06)", "A.5.13",         "",                 "",                                ""),
 "03": ("AC-16(01)", "A.5.12; A.5.13", "",                 "APP 11.1; TFN Rule",              ""),
 "04": ("AC-16(02)", "A.5.13",         "ISM-1089",         "",                                "PSPF"),
 "05": ("AC-16",     "A.5.13",         "ISM-0270",         "",                                "PSPF"),
 "06": ("AC-16",     "A.5.13",         "ISM-0271",         "",                                "PSPF"),
 "07": ("AC-16",     "A.5.13; A.5.15", "ISM-0272",         "",                                "PSPF"),
 "08": ("CM-12",     "A.5.9",          "",                 "APP 1.2",                         ""),
 "09": ("AC-04",     "A.8.12; A.5.14", "",                 "APP 11.1",                        "TASA s30-10; APES 110 s114"),
 "10": ("AC-04",     "A.8.12",         "",                 "TFN Rule",                        ""),
 "11": ("AC-04",     "A.8.12",         "",                 "APP 11.1",                        ""),
 "12": ("MP-07",     "A.8.12; A.7.10", "ISM-1187; ISM-1586", "APP 11.1",                      ""),
 "13": ("AC-04",     "A.8.12",         "ISM-1779",         "",                                ""),
 "14": ("AC-04",     "A.8.12; A.5.14", "ISM-0565; ISM-1023", "",                              "PSPF"),
 "15": ("AC-22",     "A.5.14; A.5.15", "",                 "APP 11.1",                        ""),
 "16": ("AC-04",     "A.5.14",         "",                 "APP 8",                           ""),
 "17": ("AC-04",     "A.5.15; A.8.3",  "",                 "",                                "Corporations Act Pt 7.10 (s1043F); APES 110 Pt 4A"),
 "18": ("AC-03",     "A.5.15; A.8.3",  "ISM-1852",         "APP 11.1",                        "TASA s30-10; APES 110 s114"),
 "19": ("PM-12",     "A.8.16",         "ISM-1625",         "",                                ""),
 "20": ("AC-02(13)", "A.5.18",         "ISM-1591",         "",                                ""),
 "21": ("AC-03",     "A.5.15; A.8.3",  "",                 "",                                "AML/CTF Act s123"),
 "22": ("SI-12",     "A.5.33",         "",                 "",                                "Corporations Act s307B; ASA 230"),
 "23": ("SI-12",     "A.5.33",         "",                 "",                                "Corporations Act s286; ITAA 1936 s262A; AML/CTF Act"),
 "24": ("SI-12(03)", "A.8.10",         "",                 "APP 11.2; TFN Rule",              ""),
 "25": ("SI-12",     "A.5.33",         "",                 "APP 11.2",                        ""),
 "26": ("CP-09",     "A.8.13",         "ISM-1511",         "",                                ""),
 "27": ("AU-02",     "A.8.15",         "ISM-0585; ISM-1566", "NDB (evidence)",                ""),
 "28": ("AU-11",     "A.8.15",         "ISM-1988",         "",                                ""),
 "29": ("AU-11",     "A.8.15",         "ISM-1989",         "",                                "Corporations Act s307B; ASA 230"),
 "30": ("AU-09",     "A.8.15",         "ISM-1985; ISM-1815", "",                              ""),
 "31": ("AU-06",     "A.8.16",         "ISM-1405",         "",                                ""),
 "32": ("IR-09",     "A.5.26",         "ISM-0133",         "NDB 30-day assessment; APP 11.1", ""),
 "33": ("IR-04",     "A.5.28",         "ISM-0138",         "NDB",                             ""),
 "34": ("IR-05",     "A.5.25",         "ISM-1228",         "CPS 234 (72-h notification support)", ""),
 "35": ("IR-06",     "A.5.24; A.6.8",  "ISM-0125",         "NDB; CPS 234 (72-h notification support)", "Cyber Security Act 2024 (ransomware payments)"),
 "36": ("SC-28",     "A.8.24",         "ISM-1080",         "APP 11.1",                        ""),
 "37": ("SC-08",     "A.8.24; A.5.14", "ISM-0469",         "APP 11.1; CPS 234 (client data)", ""),
 "38": ("SA-09",     "A.5.23",         "ISM-1570",         "",                                ""),
 "39": ("AC-03",     "A.5.15",         "ISM-2093",         "APP 11.1",                        ""),
 "40": ("AC-04",     "A.8.12",         "ISM-2094",         "APP 11.1; TFN Rule; APP 1.7-1.9 (supporting)", ""),
 "41": ("SI-12",     "A.8.10",         "ISM-2123",         "APP 11.2",                        ""),
 "42": ("CA-07",     "A.5.36",         "",                 "",                                "ASQM 1"),
 "43": ("PM-05(01)", "A.5.34",         "",                 "APP 1; APP 11",                   ""),
 "44": ("RA-02",     "A.5.9; A.5.12",  "",                 "CPS 234 para 20 (client)",        ""),
 "45": ("AC-16",     "A.5.12",         "",                 "CPS 234 para 20 (client)",        ""),
 "46": ("AC-04",     "A.8.12; A.5.14", "ISM-0133",         "",                                "PSPF (need-to-know)"),
 "47": ("AT-02",     "A.6.3",          "ISM-0252",         "APP 11.3 (organisational measures)", ""),
 "48": ("RA-01",     "A.5.1; A.5.10; A.5.12", "ISM-0888",  "APP 11.3 (organisational measures)", ""),
}
STATUS = {"01": "Configured", "02": "Configured", "06": "Configured", "07": "Configured",
          "04": "Partially configured", "45": "Partially configured"}

# ---------------------------------------------------------------- parse v0.1
v1 = V1.read_text(encoding="utf-8")
rows = {}
for line in v1.splitlines():
    m = re.match(r"^\| SoA-(\d\d) \|", line)
    if m:
        c = [x.strip() for x in line.split("|")[1:-1]]
        rows[m.group(1)] = dict(id=c[0], drivers=c[1], control=c[2], applicable=c[3], impl=c[4],
                                coverage=c[5], licence=c[6], evidence=c[7], status=c[8])
assert len(rows) == 48, len(rows)
missing = set(rows) - set(R)
assert not missing, missing

def csf_cell(sid, anchor_base):
    curated = re.findall(r"\b[A-Z]{2}\.[A-Z]{2}-\d{2}\b", rows[sid]["drivers"])
    nist = by53.get(anchor_base, set())
    out = [f"{s} ✓" if s in nist else s for s in dict.fromkeys(curated)]
    return ", ".join(out) or "—", curated

def iso_cell(iso_primary, curated_csf, anchor_base):
    two_hop = set()
    for s in by53.get(anchor_base, set()) | set(curated_csf):
        two_hop |= iso_of.get(s, set())
    out = []
    for a in [x.strip() for x in iso_primary.split(";") if x.strip()]:
        out.append(f"{a} ✓" if a in two_hop else a)
    return ", ".join(out)

def e8_cell(ism_ids):
    tags = sorted({ism[i]["e8"] for i in ism_ids if i in ism and ism[i]["e8"]})
    return "; ".join(tags) if tags else ""

SECTION_OF = {}
section = None
for line in v1.splitlines():
    if line.startswith("### 4."):
        section = line
    m = re.match(r"^\| SoA-(\d\d) \|", line)
    if m:
        SECTION_OF[m.group(1)] = section

coverage_hits = collections.defaultdict(set)
row_lines = collections.OrderedDict()
for sid, r in rows.items():
    anchor, iso_p, ism_s, obl, why = R[sid]
    ab = base53(anchor)
    csf_s, curated = csf_cell(sid, ab)
    for s in curated:
        if s in csf:
            coverage_hits[s].add(f"SoA-{sid}")
    ism_ids = [x.strip().upper() for x in ism_s.split(";") if x.strip()]
    for i in ism_ids:
        if i not in ism:
            raise SystemExit(f"SoA-{sid}: {i} not in ISM data")
    e8 = e8_cell(ism_ids)
    ism_txt = ", ".join(ism_ids) if ism_ids else "no ISM equivalent"
    if e8:
        ism_txt += f" (E8 {e8})"
    status = STATUS.get(sid, r["status"])
    cells = [f"SoA-{sid}", r["control"], anchor, ism_txt, csf_s, iso_cell(iso_p, curated, ab),
             obl or "—", why or "—", r["impl"], r["coverage"], r["licence"], r["evidence"], status]
    row_lines.setdefault(SECTION_OF[sid], []).append("| " + " | ".join(cells) + " |")

HEAD = ("| ID | Control | SP 800-53 (anchor) | ISM (Sept 2026) | CSF 2.0 | ISO 27001 Annex A | OAIC / CPS 234 | Legal driver (why) "
        "| Purview implementation | Coverage | Licence | Evidence | Status |\n"
        "|---|---|---|---|---|---|---|---|---|---|---|---|---|")

# ---------------------------------------------------------------- Annex A (93)
ANNEX = [
 ("A.5.1","Policies for information security"),("A.5.2","Information security roles and responsibilities"),
 ("A.5.3","Segregation of duties"),("A.5.4","Management responsibilities"),("A.5.5","Contact with authorities"),
 ("A.5.6","Contact with special interest groups"),("A.5.7","Threat intelligence"),
 ("A.5.8","Information security in project management"),("A.5.9","Inventory of information and other associated assets"),
 ("A.5.10","Acceptable use of information and other associated assets"),("A.5.11","Return of assets"),
 ("A.5.12","Classification of information"),("A.5.13","Labelling of information"),("A.5.14","Information transfer"),
 ("A.5.15","Access control"),("A.5.16","Identity management"),("A.5.17","Authentication information"),
 ("A.5.18","Access rights"),("A.5.19","Information security in supplier relationships"),
 ("A.5.20","Addressing information security within supplier agreements"),
 ("A.5.21","Managing information security in the ICT supply chain"),
 ("A.5.22","Monitoring, review and change management of supplier services"),
 ("A.5.23","Information security for use of cloud services"),
 ("A.5.24","Information security incident management planning and preparation"),
 ("A.5.25","Assessment and decision on information security events"),("A.5.26","Response to information security incidents"),
 ("A.5.27","Learning from information security incidents"),("A.5.28","Collection of evidence"),
 ("A.5.29","Information security during disruption"),("A.5.30","ICT readiness for business continuity"),
 ("A.5.31","Legal, statutory, regulatory and contractual requirements"),("A.5.32","Intellectual property rights"),
 ("A.5.33","Protection of records"),("A.5.34","Privacy and protection of PII"),
 ("A.5.35","Independent review of information security"),
 ("A.5.36","Compliance with policies, rules and standards for information security"),("A.5.37","Documented operating procedures"),
 ("A.6.1","Screening"),("A.6.2","Terms and conditions of employment"),("A.6.3","Information security awareness, education and training"),
 ("A.6.4","Disciplinary process"),("A.6.5","Responsibilities after termination or change of employment"),
 ("A.6.6","Confidentiality or non-disclosure agreements"),("A.6.7","Remote working"),("A.6.8","Information security event reporting"),
 ("A.7.1","Physical security perimeters"),("A.7.2","Physical entry"),("A.7.3","Securing offices, rooms and facilities"),
 ("A.7.4","Physical security monitoring"),("A.7.5","Protecting against physical and environmental threats"),
 ("A.7.6","Working in secure areas"),("A.7.7","Clear desk and clear screen"),("A.7.8","Equipment siting and protection"),
 ("A.7.9","Security of assets off-premises"),("A.7.10","Storage media"),("A.7.11","Supporting utilities"),
 ("A.7.12","Cabling security"),("A.7.13","Equipment maintenance"),("A.7.14","Secure disposal or re-use of equipment"),
 ("A.8.1","User endpoint devices"),("A.8.2","Privileged access rights"),("A.8.3","Information access restriction"),
 ("A.8.4","Access to source code"),("A.8.5","Secure authentication"),("A.8.6","Capacity management"),
 ("A.8.7","Protection against malware"),("A.8.8","Management of technical vulnerabilities"),("A.8.9","Configuration management"),
 ("A.8.10","Information deletion"),("A.8.11","Data masking"),("A.8.12","Data leakage prevention"),("A.8.13","Information backup"),
 ("A.8.14","Redundancy of information processing facilities"),("A.8.15","Logging"),("A.8.16","Monitoring activities"),
 ("A.8.17","Clock synchronization"),("A.8.18","Use of privileged utility programs"),
 ("A.8.19","Installation of software on operational systems"),("A.8.20","Networks security"),
 ("A.8.21","Security of network services"),("A.8.22","Segregation of networks"),("A.8.23","Web filtering"),
 ("A.8.24","Use of cryptography"),("A.8.25","Secure development life cycle"),("A.8.26","Application security requirements"),
 ("A.8.27","Secure system architecture and engineering principles"),("A.8.28","Secure coding"),
 ("A.8.29","Security testing in development and acceptance"),("A.8.30","Outsourced development"),
 ("A.8.31","Separation of development, test and production environments"),("A.8.32","Change management"),
 ("A.8.33","Test information"),("A.8.34","Protection of information systems during audit testing"),
]
assert len(ANNEX) == 93
EXCLUDED = {  # justified exclusions (lab assumption: the firm does no in-house software development)
 "A.8.4": "No in-house software development; no source code held",
 "A.8.25": "No in-house software development", "A.8.27": "No in-house system engineering",
 "A.8.28": "No in-house software development", "A.8.29": "No in-house software development",
 "A.8.30": "No outsourced software development", "A.8.31": "No development or test environments",
 "A.8.33": "No development testing, so no test information",
}
INHERITED = {"A.8.14": "Microsoft-operated redundancy (inherited; Microsoft IRAP report)",
             "A.8.17": "Microsoft-operated time source (inherited)", "A.8.6": "Microsoft-operated capacity (inherited); tenant quotas monitored by IT"}
OWNER = lambda a: ("ISMS - Risk & Compliance partner" if a.startswith("A.5.") else
                   "HR + ISMS" if a.startswith("A.6.") else
                   "Facilities" if a.startswith("A.7.") else "IT & Security (Entra / Intune / Defender)")
OWNER_OVERRIDE = {"A.5.7": "IT & Security (Defender XDR threat intelligence)", "A.5.16": "IT & Security (Entra ID)",
                  "A.5.17": "IT & Security (Entra ID)", "A.5.18": "IT & Security (Entra ID access reviews)",
                  "A.5.23": "IT & Security", "A.7.10": "IT & Security (Intune / Endpoint DLP)",
                  "A.7.14": "IT & Security (Intune wipe) + Facilities", "A.6.7": "HR + IT & Security (Intune)"}

purview_rows = collections.defaultdict(list)
row_status = {}
for sid in rows:
    for a in [x.strip() for x in R[sid][1].split(";") if x.strip()]:
        purview_rows[a].append(f"SoA-{sid}")
    row_status[f"SoA-{sid}"] = STATUS.get(sid, rows[sid]["status"])

annex_lines = ["| Annex A | Title | Included | Justification / implementation | Purview rows | Owner | Status |",
               "|---|---|---|---|---|---|---|"]
for a, title in ANNEX:
    pr = purview_rows.get(a, [])
    if a in EXCLUDED:
        inc, just, st = "No", EXCLUDED[a] + " (revisit if this changes)", "Excluded"
    elif a in INHERITED:
        inc, just, st = "Yes", INHERITED[a], "Inherited"
    elif pr:
        inc, just = "Yes", "Implemented in Microsoft Purview / M365 (see rows)"
        sts = {row_status[x] for x in pr}
        st = "Configured" if sts == {"Configured"} else ("Partially configured" if sts & {"Configured", "Partially configured"} else "Planned")
    else:
        inc, just, st = "Yes", "Required for the firm-wide ISMS; implemented outside Purview", "Planned"
    owner = "Purview programme (IT & Security)" if pr and a not in EXCLUDED else OWNER_OVERRIDE.get(a, OWNER(a))
    annex_lines.append(f"| {a} | {title} | {inc} | {just} | {', '.join(pr) or '—'} | {owner} | {st} |")

# ---------------------------------------------------------------- CSF coverage map (recomputed)
cov = ["| Category | Addressed here (SoA rows) | Not addressed here |", "|---|---|---|"]
covered = 0
for cid, cname in csf_cat.items():
    subs = [s for s in csf if s.startswith(cid + "-")]
    got = [f"{s} ({', '.join(sorted(coverage_hits[s]))})" for s in subs if s in coverage_hits]
    covered += len(got)
    miss = [s for s in subs if s not in coverage_hits]
    cov.append(f"| **{cid}** {cname} | {'<br>'.join(got) or '—'} | {', '.join(miss) or '—'} |")

# ---------------------------------------------------------------- assemble
def between(text, start, end):
    i = text.index(start); j = text.index(end, i)
    return text[i:j].rstrip() + "\n"

sec1 = between(v1, "## 1. Business context", "## 2. Compliance obligations register")
sec3 = between(v1, "## 3. Classification scheme", "## 4. Statement of Applicability")
sec5 = between(v1, "## 5. Exclusions", "## 6. Gaps")
sec6 = between(v1, "## 6. Gaps", "## 7. Suggested build order")
sec7 = v1[v1.index("## 7. Suggested build order"):].rstrip() + "\n"
sec6 = sec6.replace("for all 35 users", "for all 30 staff (2 break-glass excluded)")

out = []
out.append("""# Statement of Applicability — Microsoft Purview (Lab) · v0.2

| | |
|---|---|
| **Organisation** | Meridian Partners Australia (fictional audit, tax and advisory firm) — lab |
| **Version** | v0.2 (2026-11-29) — restructured to the 8-framework operating model; supersedes v0.1 |
| **ISMS scope** | **The firm** (ISO/IEC 27001:2022). §8 is the ISO Annex A Statement of Applicability (93 controls). §4 is the detailed Purview / Microsoft 365 control register that implements part of it. |
| **System in scope (RMF)** | Microsoft 365 tenant: Exchange Online, SharePoint Online, OneDrive, Teams, Windows endpoints (Intune/Defender onboarded), Microsoft 365 Copilot. Categorised with ISM/PSPF classification (up to **OFFICIAL: Sensitive**) and business impact; authorising official: Risk & Compliance partner. |
| **Licensing** | 24 users Microsoft 365 E5; 6 users (Finance, HR, BSO) Office 365 E3 + Microsoft 365 E5 Compliance (Purview Suite); Entra ID P2; 30 staff + 2 break-glass. O365 E3 users lack Intune / Entra P1; Copilot-linked Purview rights need a Microsoft 365 Copilot licence. |
| **Frameworks (only these 8)** | ISO/IEC 27001:2022 (management system) · NIST SP 800-37 r2 (process) · NIST SP 800-53 r5.2.0 (mapping key) · ASD ISM Sept 2026 (Australian selection basis) · ASD Essential Eight → ASD Essentials (baseline) · OAIC — Privacy Act APPs, NDB, TFN Rule (obligation) · APRA CPS 234 (client obligation, by contract) · NIST CSF 2.0 (reporting). Model: `.claude/knowledgebase/framework-operating-model.md`. |
| **Legal drivers** | Laws that explain *why* a control exists — not mapped or assessed (§2c). |
| **Status key** | Planned → Configured (built and tested) → Evidenced (evidence filed) · Partially configured where part of the control is built. |

> Lab document. General guidance, not legal advice. Retention periods and legal obligations must be confirmed with the firm's legal/risk function before production use.

**How to read §4.** Each row has **one SP 800-53 anchor**. **✓** after a CSF subcategory or ISO Annex A control means NIST's own crosswalk data (`data/csf/csf-2.0_core.tsv`) links it to that anchor — ISO via CSF (two-hop), pending NIST's direct 800-53↔ISO crosswalk (OLIR 155). Items without ✓ are analyst mappings. ISM is cited only where an ISM control exists; ISM↔800-53, OAIC and CPS 234 links are analyst mappings. E8 = Essential Eight maturity tags carried by the ISM control.

---
""")
out.append(sec1 + "\n---\n")
out.append("""## 2. Frameworks, obligations and legal drivers

### 2a. Frameworks in scope (the only 8)

| Framework | Role | Where it shows up |
|---|---|---|
| ISO/IEC 27001:2022 | Management system for the firm; cl. 6.1.3 SoA | §8 Annex A SoA; ISMS documents |
| NIST SP 800-37 r2 (RMF) | Lifecycle for the M365 system, tailored for a private firm | §4.12 |
| NIST SP 800-53 r5.2.0 | Mapping key — one anchor per control | §4 anchor column |
| ASD ISM (Sept 2026) | Australian selection basis at OFFICIAL: Sensitive | §4 ISM column |
| ASD Essential Eight → ASD Essentials | Technical baseline (adjacent to Purview) | §4.13 |
| OAIC (Privacy Act APPs, NDB scheme, TFN Rule 2015) | Legal obligation | §2b; §4 OAIC column |
| APRA CPS 234 | APRA-regulated clients' obligation, reaching the firm by contract (CPG 234) | §2b; §4 CPS 234 entries |
| NIST CSF 2.0 | Outcomes and board reporting | §4 CSF column; §4.11 coverage map |

### 2b. Obligations (mapped to rows as analyst mappings)

| Obligation | Requirement (summary) |
|---|---|
| APP 1 / 1.7–1.9 | Open and transparent management of personal information; automated-decision transparency in privacy policies (from 10 Dec 2026) |
| APP 8 | Cross-border disclosure — reasonable steps so overseas recipients don't breach the APPs |
| APP 11.1 / 11.2 / 11.3 | Protect personal information; destroy/de-identify when no longer needed; reasonable steps include technical and organisational measures (from 11 Dec 2024) |
| NDB scheme (Pt IIIC) | Assess a suspected eligible data breach within 30 days; notify OAIC and individuals |
| TFN Rule 2015 | Use TFNs only for permitted purposes; protect; destroy when no longer needed |
| CPS 234 (client) | Client classifies assets incl. those held by third parties by criticality and sensitivity (para 20); assesses the firm's capability (para 16); tests controls; notifies APRA within 72 h (material incident) / 10 business days (material control weakness not expected to be remediated promptly) |

### 2c. Legal drivers (why controls exist — not mapped or assessed)

| Law / standard | Drives |
|---|---|
| Corporations Act Pt 7.10 (insider trading; s1043F Chinese wall) | *Deal – Inside Information* label; Information Barriers (SoA-17) |
| Corporations Act s286, s307B; ASA 230; ASQM 1 / APES 320 | 7-year records; locked audit files; quality management (SoA-22, 23, 29, 42) |
| ITAA 1936 s262A / TAA 1953 | 5-year tax records (SoA-23) |
| AML/CTF Act s123 (tipping off), Tranche 2 | *AML-SMR* label; AML/KYC retention (SoA-21, 23) |
| TASA 2009 s30-10; APES 110 s114 and Pt 4A | Client confidentiality; independence (SoA-01, 09, 17, 18) |
| PSPF (through government contracts) | OFFICIAL / OFFICIAL: Sensitive markings (SoA-04–07, 14, 46) |
| Cyber Security Act 2024 | 72-h ransomware-payment reporting (SoA-35) |
| Privacy Act statutory tort | Privacy controls generally |

Removed in v0.2 (outside the 8 frameworks): SOC 2; GDPR / NZ Privacy Act; CPS 230; ISO 27002; NIST 800-53 Moderate/Privacy baseline selection (selection now follows ISM at OFFICIAL: Sensitive plus risk).

---
""")
out.append(sec3 + "\n---\n")
out.append("## 4. Control register (Purview / Microsoft 365)\n\n" + "\n".join(
    f"{sec}\n\n{HEAD}\n" + "\n".join(lines) + "\n" for sec, lines in row_lines.items()))
out.append(f"""
### 4.11 NIST CSF 2.0 coverage map

Recomputed from the CSF column above. **{covered} of {len(csf)}** subcategories are addressed by at least one row. This is a *coverage map*; to become a CSF Organizational Profile it needs Current and Target states and priorities per subcategory (follow-up). Outcomes not covered here belong to the ISMS, Entra, Intune, Defender, BC/DR and HR programmes.

""" + "\n".join(cov) + "\n")
out.append("""
### 4.12 RMF lifecycle (NIST SP 800-37 r2, tailored for a private Australian firm)

| Step | What happens here | Evidence |
|---|---|---|
| Prepare | ISMS context, roles, risk appetite (ISO cl. 4–6); this SoA | ISMS documents |
| Categorize | M365 tenant categorised by ISM/PSPF classification (up to OFFICIAL: Sensitive) and business impact — not FIPS 199 | Categorisation record; Information Asset Register |
| Select | ISM controls at OFFICIAL: Sensitive + E8/Essentials + risk → rows in §4, each with one SP 800-53 anchor | This SoA |
| Implement | Scripts in `entra/`, `purview/` | Script outputs, configuration exports |
| Assess | Each control evidenced once (exports, screenshots, tests) and reused for ISO, CSF and client CPS 234 assurance | `deliverables/evidence/` |
| Authorize | Risk-based decision by the **Risk & Compliance partner** | Authorisation record |
| Monitor | Compliance Manager, Audit, DSPM; quarterly review against new ISM releases | Monitoring reports |

### 4.13 Essential Eight (adjacent baseline — outside Purview)

Interim baseline: **Essential Eight Maturity Model (Nov 2023)**. Target state: **ASD Essentials for enterprise IT** (launched 15 Oct 2026; priority phases, no maturity levels; E8 ratings don't convert; ASD has signalled E8 retirement within ~2 years). Not legally required for a private firm — the target comes from government contracts. Decision needed: date to move to Essentials.

| Strategy | Owner | Interim target | Status |
|---|---|---|---|
| Application control | IT & Security (Intune / Defender) | ML1 (confirm per contracts) | Planned |
| Patch applications | IT & Security (Intune) | ML1 | Planned |
| Configure Microsoft Office macro settings | IT & Security (Intune) | ML1 | Planned |
| User application hardening | IT & Security (Intune) | ML1 | Planned |
| Restrict administrative privileges | IT & Security (Entra PIM) | ML1 | Planned |
| Patch operating systems | IT & Security (Intune / Autopatch) | ML1 | Planned |
| Multi-factor authentication | IT & Security (Entra) | ML1 | Planned |
| Regular backups | IT & Security (Microsoft 365 Backup — see SoA-26) | ML1 | Planned |

---
""")
out.append(sec5 + "\n---\n")
out.append(sec6 + "\n---\n")
out.append(sec7 + "\n---\n")
out.append("""
## 8. ISO/IEC 27001:2022 Annex A — Statement of Applicability (cl. 6.1.3)

All 93 Annex A controls for the firm-wide ISMS. Titles only (the standard's text is copyright). Purview rows implement the controls they are listed against; everything else is owned by the programme shown. Exclusions rest on the lab assumption that the firm does no in-house software development.

""" + "\n".join(annex_lines) + "\n")
V2.write_text("\n".join(out), encoding="utf-8", newline="\n")

n_inc = sum(1 for l in annex_lines[2:] if "| Yes |" in l)
print(f"wrote {V2.relative_to(ROOT)}: 48 rows re-anchored; CSF coverage {covered}/{len(csf)}; Annex A {n_inc} included / {93 - n_inc} excluded")
checks = sum(l.count("✓") for ls in row_lines.values() for l in ls)
print(f"NIST-confirmed links (✓): {checks}")
