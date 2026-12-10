#!/usr/bin/env python3
"""Builds the planted package from the control package: every row of expected/plants.tsv replaces its old line, in the
block of its rv.Plant method (Funs.lean) or its theorem line (Tv.lean), exactly once. Then appends `#print axioms` for every
rv.Ctl theorem. Usage: plant.py <control package dir> <planted package dir> <set dir>."""
import pathlib
import re
import shutil
import sys

control, planted, here = (pathlib.Path(a) for a in sys.argv[1:4])
if planted.exists():
    shutil.rmtree(planted)
planted.mkdir(parents=True)
for name in ("Types", "Consts", "Funs", "Ir", "Tv"):
    shutil.copyfile(control / f"{name}.lean", planted / f"{name}.lean")
shutil.copyfile(control / "lean-toolchain", planted / "lean-toolchain")
lakefile = (control / "lakefile.toml").read_text()
lakefile = re.sub(r'^roots = .*$', 'roots = ["Types", "Consts", "Funs", "Ir", "Tv"]', lakefile, flags=re.M)
lakefile = re.sub(r'^defaultTargets = .*\n', '', lakefile, flags=re.M)
(planted / "lakefile.toml").write_text(lakefile)
texts = {n: (planted / f"{n}.lean").read_text() for n in ("Funs", "Tv")}
bad = 0
for line in (here / "expected/plants.tsv").read_text().splitlines():
    if not line or line.startswith("#"):
        continue
    patch, method, file, old, new, use = line.split("\t")
    if use != "plant":
        continue
    if f'-- tv-method: "{method}"' not in texts["Tv"]:
        continue  # not in this package (the gate part's subset, gen.py --gate)
    text = texts[file]
    if file == "Funs":
        block = re.search(r"^-- " + re.escape(method) + r" \(assembler\)\n(.*?)(?=\n\n|\Z)", text, re.S | re.M)
        if block is None or block[1].count(old) != 1:
            print(f"FAIL plants.tsv: {method}: the old line is not exactly once in its model: {old}"); bad += 1; continue
        changed = block[1].replace(old + "\n", "") if new == "" else block[1].replace(old, new)
        if new == "" and changed == block[1]:
            changed = block[1].replace(old, "")
        texts[file] = text[:block.start(1)] + changed + text[block.end(1):]
    else:
        if text.count(old) != 1:
            print(f"FAIL plants.tsv: {method}: the old theorem line is not exactly once in Tv.lean"); bad += 1; continue
        texts[file] = text.replace(old, new)
axioms = "".join(f"#print axioms {m[1]}.tv\n" for m in re.finditer(r"^theorem (rv\.Ctl\.\S+)\.tv ", texts["Tv"], re.M))
texts["Tv"] += "\n" + axioms
for n, t in texts.items():
    (planted / f"{n}.lean").write_text(t)
sys.exit(1 if bad else 0)
