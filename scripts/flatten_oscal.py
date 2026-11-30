"""Flatten ISM and NIST 800-53 OSCAL catalogs into TSV files for searching.
Usage: python -I flatten.py <dl_dir> <out_dir>
"""
import json, sys, os, re

dl, out = sys.argv[1], sys.argv[2]
os.makedirs(out, exist_ok=True)

def clean(s):
    return re.sub(r"\s+", " ", re.sub(r"\[([^\]]+)\]\(#[^)]+\)", r"\1", s or "")).strip()

# ---------- ISM ----------
ism = json.load(open(os.path.join(dl, "ism", "ism_catalog.json"), encoding="utf-8"))["catalog"]
rows = []
def walk_ism(groups, path):
    for g in groups:
        p = path + [g.get("title", "")]
        for c in g.get("controls", []) or []:
            props = {}
            for pr in c.get("props", []) or []:
                props.setdefault(pr["name"], []).append(pr["value"])
            stmt = " ".join(clean(pt.get("prose", "")) for pt in c.get("parts", []) or [] if pt.get("name") == "statement")
            rows.append([c.get("id", ""), c.get("title", ""), " > ".join(p), ",".join(props.get("applicability", [])),
                         ",".join(props.get("essential-eight-applicability", props.get("essential-eight", []))),
                         ",".join(props.get("revision", [])), ",".join(props.get("updated", [])), stmt,
                         ";".join(f"{k}={'|'.join(v)}" for k, v in props.items() if k not in ("applicability",))])
        walk_ism(g.get("groups", []) or [], p)
walk_ism(ism["groups"], [])
with open(os.path.join(out, "ism_controls.tsv"), "w", encoding="utf-8") as f:
    f.write("id\ttitle\tpath\tapplicability\te8\trevision\tupdated\tstatement\tprops\n")
    for r in rows:
        f.write("\t".join(x.replace("\t", " ") for x in r) + "\n")
print("ISM controls:", len(rows), "version", ism["metadata"].get("version"))

# ---------- NIST ----------
nist = json.load(open(os.path.join(dl, "nist", "nist_catalog.json"), encoding="utf-8"))["catalog"]
base = {}
for b in ("low", "mod", "high", "privacy"):
    prof = json.load(open(os.path.join(dl, "nist", f"nist_{b}.json"), encoding="utf-8"))["profile"]
    for imp in prof["imports"]:
        for inc in imp.get("include-controls", []):
            for cid in inc.get("with-ids", []):
                base.setdefault(cid, []).append(b)

def stmt_text(parts):
    acc = []
    for pt in parts or []:
        if pt.get("name") in ("statement", "item"):
            lbl = next((p["value"] for p in pt.get("props", []) or [] if p["name"] == "label"), "")
            if pt.get("prose"):
                acc.append((lbl + " " if lbl else "") + clean(pt["prose"]))
            acc.append(stmt_text(pt.get("parts")))
    return " ".join(a for a in acc if a)

nrows = []
def walk_nist(ctrls, fam):
    for c in ctrls or []:
        status = next((p["value"] for p in c.get("props", []) or [] if p["name"] == "status"), "")
        label = next((p["value"] for p in c.get("props", []) or [] if p["name"] == "label"), c["id"])
        parts = [pt for pt in c.get("parts", []) or [] if pt.get("name") == "statement"]
        nrows.append([label, c["id"], fam, c.get("title", ""), status, ",".join(base.get(c["id"], [])), stmt_text(parts)])
        walk_nist(c.get("controls"), fam)
for g in nist["groups"]:
    walk_nist(g.get("controls"), g.get("title", ""))
with open(os.path.join(out, "nist_controls.tsv"), "w", encoding="utf-8") as f:
    f.write("label\tid\tfamily\ttitle\tstatus\tbaselines\tstatement\n")
    for r in nrows:
        f.write("\t".join(x.replace("\t", " ") for x in r) + "\n")
print("NIST controls+enh:", len(nrows), "version", nist["metadata"].get("version"))
