"""Read-only source/pin census for the M6-T1a text repair.

Run from the repo root: python3 docs/notes/m6-t1a-text-round2-search.py
It searches tracked fixtures, including review generators and pins, not the text's
inventory or the reviewer's required-part list. No compiler, checker or store is run.
The output is a candidate-file census, not a prediction of changed verdicts.
"""
import json
from pathlib import Path
import subprocess

pattern = (r"[A-Za-z_][A-Za-z_0-9./$]*(?:<[^\n]*>)?\?|"
           r"[\"']?nullable[\"']?\s*[:=]\s*(?:true|True)|flags=\[[^\n]*nullable|"
           r"NULLABLE_FIELD|NULL_ELEMENTS|aconst_null|const null|"
           r'"value"\s*:\s*(?:null|"null")|(?<![=!])=\s*null\b|'
           r"checkNotNull\(Ljava/lang/Object;Ljava/lang/String;\)V|"
           r"U\+0085|u\\\{85\\\}")
tracked = subprocess.run(["git", "ls-files", "-z", "--", "tests/fixtures"],
                         check=True, capture_output=True, text=True).stdout.split("\0")[:-1]
# No suffix, hidden-file, ignore-file or binary-content filter. Batches only keep
# the argument vector below the OS limit; every tracked path is searched.
files = []
for start in range(0, len(tracked), 256):
    hits = subprocess.run(["rg", "-l", "--null", "--text", "--hidden", "--no-ignore",
                           "--pcre2", pattern, "--", *tracked[start:start + 256]],
                          capture_output=True, text=True)
    if hits.returncode not in (0, 1):
        raise SystemExit(hits.stderr)
    files.extend(hits.stdout.split("\0")[:-1])
files.sort()
print("PATTERN", pattern)
print("TRACKED", len(tracked), "CANDIDATE FILES", len(files))
for p in files:
    print("file", p)
# All recorded NULL_* methods, preserving owners and compilers (unlike a stem-only
# or constructor-name-only inventory). Check the IR before interpreting a reason:
# refused methods have no checker body or params/ret slots.
count = 0
for p in sorted(Path("tests/fixtures/expected/manifest").rglob("*.json")):
    d = json.loads(p.read_text())
    ip = Path(str(p).replace("/manifest/", "/ir/").replace(".manifest.json", ".ir.json"))
    methods = {m["id"]: m for m in json.loads(ip.read_text())["methods"]}
    for m in d["methods"]:
        reasons = [r["code"] for r in m.get("reasons", [])
                   if r["code"] in {"NULLABLE_FIELD", "NULL_ELEMENTS"}]
        if reasons:
            count += 1
            kind = "refused" if "refused" in methods[m["id"]] else "lifted"
            print("record", p, m["id"], kind, ",".join(sorted(set(reasons))))
print("NULL REASON RECORDS (compiler variants separate)", count)
