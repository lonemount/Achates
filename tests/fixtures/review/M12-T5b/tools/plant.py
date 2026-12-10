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
# A method's model is its own function and its loop, outline and join functions (docs/naming.md, "Control flow (M2)"); a
# plant whose line occurs k times among them (one exit text at several exits) has k identical rows and changes every one.
rows = {}
for line in (here / "expected/plants.tsv").read_text().splitlines():
    if not line or line.startswith("#"):
        continue
    patch, method, file, old, new, use = line.split("\t")
    if use != "plant":
        continue
    if f'-- tv-method: "{method.split(" ")[0]}"' not in texts["Tv"]:
        continue  # not in this package (the gate part's subset, gen.py --gate)
    rows[(method, file, old, new)] = rows.get((method, file, old, new), 0) + 1
for (method, file, old, new), k in rows.items():
    text = texts[file]
    if file == "Funs":
        # the row names the function: `<id> (assembler)`, `<id> loop n`, `<id> outline n` or `<id> join n` (its header)
        blocks = list(re.finditer(r"^-- " + re.escape(method) + r"\n(.*?)(?=\n\n|\Z)", text, re.S | re.M))
        lines = blocks[0][1].split("\n") if len(blocks) == 1 else []
        count = sum(1 for l in lines if l == old)
        if len(blocks) != 1 or count != k:
            print(f"FAIL plants.tsv: {method}: the old line is {count} time(s) in its function ({len(blocks)} found), {k} row(s): {old}"); bad += 1; continue
        b = blocks[0]
        changed = "\n".join(l for l in (new if l == old else l for l in lines) if not (new == "" and l == ""))
        texts[file] = text[:b.start(1)] + changed + text[b.end(1):]
    else:
        if text.count(old) != 1:
            print(f"FAIL plants.tsv: {method}: the old theorem line is not exactly once in Tv.lean"); bad += 1; continue
        texts[file] = text.replace(old, new)
axioms = "".join(f"#print axioms {m[1]}.tv\n" for m in re.finditer(r"^theorem (rv\.Ctl\.\S+)\.tv ", texts["Tv"], re.M))
texts["Tv"] += "\n" + axioms
# The theorems build together, as the tool's package builds (C2-T1n's review, 2026-11-27; decision "C2-T1u", item 2: "built
# together as before the cut"). From M12-S7's review until then the planter put `set_option Elab.async false` under the
# maxRecDepth line, one theorem at a time.
for n, t in texts.items():
    (planted / f"{n}.lean").write_text(t)
sys.exit(1 if bad else 0)
