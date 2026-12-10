#!/usr/bin/env python3
r"""Text round 1 (F1): the inventory of docs/ownership.md 6.2 (rule 3 (c)) names every kotlinc part on record with a `T?`
parameter, return or field, and every pin that the text's new rules move, with its recorded selector.

Reads expected/nullable-parts.txt: one part per line, `<path relative to the repo> <selector> [<name>]`, '#' comments. A part
is *named* when one line of section 6.2 (from the `### 6.2` heading to the next `## ` heading of docs/ownership.md) holds both
the file's name (the last path element without its extension, or <name> when given) and the selector, verbatim, as the
section's own entries do (`- \`kotlin/ownership/OwnNullStoreRow.kt\` — \`clear([[I)V\``). Prints one line per part, `named`
or `MISSING`, and exits 1 when any part is missing or a pinned path does not exist. Usage: python3 tools/inventory.py <repo root>
"""
import os
import re
import sys

root = sys.argv[1] if len(sys.argv) > 1 else "."
here = os.path.dirname(os.path.abspath(__file__))
text = open(os.path.join(root, "docs", "ownership.md"), encoding="utf-8").read().split("\n")
start = next((i for i, l in enumerate(text) if l.startswith("### 6.2")), None)
if start is None:
    print("MISSING docs/ownership.md has no '### 6.2' heading")
    sys.exit(1)
end = next((i for i in range(start + 1, len(text)) if text[i].startswith("## ")), len(text))
section = text[start:end]

bad = 0
for raw in open(os.path.join(here, "..", "expected", "nullable-parts.txt"), encoding="utf-8"):
    line = "" if raw.lstrip().startswith("#") else raw.strip()
    if not line:
        continue
    fields = line.split()
    path, selector = fields[0], fields[1]
    name = fields[2] if len(fields) > 2 else re.sub(r"\.[^.]*$", "", os.path.basename(path))
    if not os.path.exists(os.path.join(root, path)):
        print(f"MISSING {path} {selector}: the pinned path does not exist")
        bad += 1
        continue
    hit = any(name in l and selector in l for l in section)
    print(f"{'named  ' if hit else 'MISSING'} {path} {selector} (as {name})")
    bad += 0 if hit else 1
print(f"inventory: {bad} missing")
sys.exit(1 if bad else 0)
