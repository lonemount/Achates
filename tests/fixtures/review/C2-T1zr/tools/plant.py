#!/usr/bin/env python3
"""Plant a table's substitutions in a generated Funs.lean (C2-T1zr review).

Usage: python3 -I plant.py PLANTS.tsv FUNS.lean
Each line of PLANTS.tsv is `<method id> TAB <old text> TAB <new text>`; the two characters `\\n` in a text stand
for a line end. Every old text must stand exactly once
in FUNS.lean (the emitter's text moved otherwise: cut the plant again); it is replaced in place. Prints one
line per plant, exit 0; exit 1 with the plant that does not apply.
"""
import sys

plants, funs = sys.argv[1], sys.argv[2]
text = open(funs, encoding="utf-8").read()
for n, line in enumerate(open(plants, encoding="utf-8").read().splitlines(), 1):
    if not line.strip():
        continue
    cells = line.split("\t")
    if len(cells) != 3:
        sys.exit(f"FAIL plants line {n}: {len(cells)} cells, want 3")
    method, old, new = cells[0], cells[1].replace("\\n", "\n"), cells[2].replace("\\n", "\n")
    count = text.count(old)
    if count != 1 or old == new:
        sys.exit(f"FAIL plant of {method} does not apply: its old text stands {count} time(s) in {funs}")
    text = text.replace(old, new)
    print(f"planted {method}")
open(funs, "w", encoding="utf-8").write(text)
