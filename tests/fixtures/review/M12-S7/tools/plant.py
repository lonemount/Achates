#!/usr/bin/env python3
"""Builds the planted package from the control package: in Funs.lean, in every block of an `rv.Plant` method (its function
and its loop, outline and join functions), the constant 777 becomes 778; nothing else changes (`rv.Ctl` keeps 777, Ir.lean
keeps the document). Then `#print axioms` is appended for every rv.Ctl theorem. Usage: plant.py <control dir> <planted dir>."""
import pathlib
import re
import shutil
import sys

control, planted = (pathlib.Path(a) for a in sys.argv[1:3])
planted.mkdir(parents=True)
for name in ("Types", "Consts", "Funs", "Ir", "Tv"):
    shutil.copyfile(control / f"{name}.lean", planted / f"{name}.lean")
shutil.copyfile(control / "lean-toolchain", planted / "lean-toolchain")
lakefile = (control / "lakefile.toml").read_text()
lakefile = re.sub(r'^roots = .*$', 'roots = ["Types", "Consts", "Funs", "Ir", "Tv"]', lakefile, flags=re.M)
lakefile = re.sub(r'^defaultTargets = .*\n', '', lakefile, flags=re.M)
# Since C2-T1n a planted method with reference parameters stops at its two directional commands and at its theorem: three
# errors a plant, which reaches the number Lean reports by default (100; `maxErrors`), after which it stops reading the file and
# the later theorems have no result. The planted package's own lakefile lifts that cap on reported errors (`-DmaxErrors=0`, "no
# limit": Lean's report reads the option from its command line, not from the file or `leanOptions`), so that every error is
# judged; no option of a proof changes.
capped = re.sub(r"^(leanOptions = .*\n)", r'\1moreLeanArgs = ["-DmaxErrors=0"]\n', lakefile, count=1, flags=re.M)
if capped == lakefile:
    print("FAIL plant: the package's lakefile.toml has no leanOptions line to put moreLeanArgs after"); sys.exit(1)
lakefile = capped
(planted / "lakefile.toml").write_text(lakefile)
out, plant, changed = [], False, {}
for line in (planted / "Funs.lean").read_text().splitlines():
    if line.startswith("-- ") and not line.startswith("--   "):
        m = re.match(r"-- (rv\.(?:Ctl|Plant)#\S+)", line)
        plant = bool(m) and m[1].startswith("rv.Plant#")
        method = m[1] if m else None
    if plant and "777#" in line:
        line = line.replace("777#", "778#")
        changed[method] = changed.get(method, 0) + 1
    out.append(line)
(planted / "Funs.lean").write_text("\n".join(out) + "\n")
tv = (planted / "Tv.lean").read_text()
names = re.findall(r'^theorem (rv\.Ctl\.\S+\.tv) : ', tv, re.M)
# theorems one at a time: a failure's line is then its own theorem's (M12-T5c's planter does the same)
tv = re.sub(r"\A((?:import [^\n]*\n)+)", lambda m: m[1] + "set_option Elab.async false\n", tv)
(planted / "Tv.lean").write_text(tv + "\n" + "".join(f"#print axioms {n}\n" for n in names))
if not changed or not names:
    print("FAIL nothing planted or no control theorem"); sys.exit(1)
print(f"ok planted: 777 -> 778 in the models of {len(changed)} rv.Plant methods ({sum(changed.values())} lines); {len(names)} control theorems")
