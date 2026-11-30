"""Flatten the NIST CSF 2.0 Reference Tool export (xlsx) into a TSV for searching.

Source: https://csrc.nist.gov/extensions/nudp/services/json/csf/download?olirids=all
        (NIST CSF 2.0 Reference Tool, "all informative references" export)

Usage:  python -I flatten_csf.py <csf_export.xlsx> <out_dir>

Output: <out_dir>/csf-2.0_core.tsv, one row per Function, Category and Subcategory:
  id, level, function, category, statement, sp800_53_r5_2_0, iso27001_2022, csf_v1_1, examples
  level = function | category | subcategory | withdrawn (expected 6 / 22 / 106 / 91 = 79 subcategories + 12 categories from CSF 1.1)
"""
import os, re, sys, warnings
import openpyxl

warnings.filterwarnings("ignore")   # NIST workbook has no default style
src, out = sys.argv[1], sys.argv[2]
os.makedirs(out, exist_ok=True)

ws = openpyxl.load_workbook(src, read_only=True)["CSF 2.0"]

def refs(text, prefix):
    """Return the identifiers for one reference source, e.g. 'SP 800-53 Rev 5.2.0: AC-16' -> 'AC-16'."""
    ids = []
    for line in (text or "").splitlines():
        if line.startswith(prefix + ":"):
            v = line[len(prefix) + 1:].strip()
            # ISO 27001 forms: "Annex A Controls: 5.9", "Control 5.10", "Mandatory Clause: 4.2(b)".
            # NIST's export also contains "Mandatory Clause:  6.1," (stray comma), "Annex A Controls:" (empty)
            # and "Mandatory Clause: 7.1, 7.2" (two values in one) - normalise those.
            kind = None
            if re.match(r"^(Annex A Controls:|Control\b)", v):
                kind, v = "A.", re.sub(r"^(Annex A Controls:|Control)\s*", "", v)
            elif v.startswith("Mandatory Clause:"):
                kind, v = "Cl.", v[len("Mandatory Clause:"):]
            parts = [p.strip() for p in v.split(",")] if kind else [v]
            for p in parts:
                if not p or p == "None":
                    continue
                ids.append(f"{kind}{p}" if kind else p)
    return ";".join(dict.fromkeys(ids))

def clean(s):
    return re.sub(r"\s+", " ", s or "").strip()

rows, function, category = [], "", ""
for r in ws.iter_rows(min_row=3, values_only=True):
    f, c, s, ex, ref = (list(r) + [None] * 5)[:5]
    if f:
        level, text = "function", clean(f); function = text.split(":")[0]
    elif c:
        level, text = "category", clean(c); category = text.split(":")[0]
    elif s:
        level, text = "subcategory", clean(s)
    else:
        continue
    m = re.match(r"^(.*?\(([A-Z]{2}(?:\.[A-Z]{2})?)\)|([A-Z]{2}\.[A-Z]{2}-\d{2})):?\s*(.*)$", text)
    ident = (m.group(2) or m.group(3)) if m else text[:12]
    if "[Withdrawn" in text:
        level = "withdrawn"          # CSF 1.1 IDs kept by NIST as pointers to their CSF 2.0 home
    if any(x[0] == ident for x in rows):
        continue                     # the export repeats each Function name without its description
    rows.append([ident, level, function, category, text,
                 refs(ref, "SP 800-53 Rev 5.2.0"), refs(ref, "ISO/IEC 27001:2022"), refs(ref, "CSF v1.1"),
                 clean(ex).replace("\t", " ")])

path = os.path.join(out, "csf-2.0_core.tsv")
with open(path, "w", encoding="utf-8", newline="\n") as fh:
    fh.write("id\tlevel\tfunction\tcategory\tstatement\tsp800_53_r5_2_0\tiso27001_2022\tcsf_v1_1\texamples\n")
    for row in rows:
        fh.write("\t".join(x.replace("\t", " ") for x in row) + "\n")

counts = {lvl: sum(1 for r in rows if r[1] == lvl) for lvl in ("function", "category", "subcategory", "withdrawn")}
print(f"wrote {path}: {counts}")
