#!/usr/bin/env python3
"""Builds the planted package from the control package: every `plant` row of expected/plants.tsv replaces its old line, in
the block of its rv.Plant function (Funs.lean), its class (Types.lean: the block under `-- <class>`) or its theorem line
(Tv.lean), exactly as many times as it has rows. Then appends `#print axioms` for every rv.Ctl and rv.Gap theorem.
Usage: plant.py <control package dir> <planted package dir> <set dir>."""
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
texts = {n: (planted / f"{n}.lean").read_text() for n in ("Types", "Consts", "Funs", "Tv", "Ir")}
bad = 0
rows = {}
for line in (here / "expected/plants.tsv").read_text().splitlines():
    if not line or line.startswith("#"):
        continue
    patch, function, file, old, new, use = line.split("\t")
    if use != "plant":
        continue  # pin-only rows and the `alone` row (tools/alone.py) are not planted here
    key = function.split(" ")[0]
    if file == "Types":
        if f"-- {key}\n" not in texts["Types"]:
            continue  # the class is not in this package (the gate part's subset)
    elif file == "Ir":
        if old.replace("\\n", "\n") not in texts["Ir"]:
            continue  # the helper's row is not in this package (gen.py --gate)
    elif file == "Consts":
        if old not in texts["Consts"]:
            continue  # the constant is not read in this package (gen.py --gate)
    elif file == "Funs":
        if f"-- {function}\n" not in texts["Funs"]:
            continue  # the function is not in this package (gen.py --gate); a marker helper has a block and no Tv record
    elif f'-- tv-method: "{key}"' not in texts["Tv"]:
        continue  # the method is not in this package (gen.py --gate)
    rows.setdefault((function, file), []).append((old, new))
for (function, file), pairs in rows.items():
    text = texts[file]
    if file in ("Tv", "Ir", "Consts"):
        # a theorem line of Tv.lean, a line of Ir.lean's tables (the Lean plants of the marker helpers: `\n` in a row is a line
        # break) or a constant's definition in Consts.lean (the twin's constants are its own: rv.PlantK)
        for old, new in pairs:
            old, new = old.replace("\\n", "\n"), new.replace("\\n", "\n")
            if text.count(old) != 1:
                print(f"FAIL plants.tsv: {function}: the old line is not exactly once in {file}.lean"); bad += 1; continue
            text = text.replace(old, new)
        texts[file] = text
        continue
    # Funs: the block under `-- <id> (assembler)`, `-- <id> loop n`, ...; Types: the class's declarations under `-- <class>`
    # up to the next class header
    header = "-- " + function + "\n"
    starts = [m.start() for m in re.finditer("^" + re.escape(header), text, re.M)]
    if len(starts) != 1:
        print(f"FAIL plants.tsv: {function}: {len(starts)} block(s) in {file}.lean"); bad += 1; continue
    start = starts[0] + len(header)
    end = re.compile(r"^-- (?!tv-)" if file == "Types" else r"^(?:\n\n|-- )", re.M).search(text, start)
    end = len(text) if end is None else end.start()
    block = text[start:end]
    lines = block.split("\n")
    pending = {}
    for old, new in pairs:
        pending.setdefault(old, []).append(new)
    for old, news in pending.items():
        count = sum(1 for l in lines if l == old)
        if count != len(news):
            print(f"FAIL plants.tsv: {function}: the old line is {count} time(s) in its block, {len(news)} row(s): {old}"); bad += 1
    if bad:
        continue
    # one pass: a block whose lines were moved is a chain of replacements, each old line changed where it stood
    changed = "\n".join(pending[l].pop(0) if l in pending and pending[l] else l for l in lines)
    texts[file] = text[:start] + changed + text[end:]
axioms = "".join(f"#print axioms {m[1]}.tv\n" for m in re.finditer(r"^theorem (rv\.Ctl\S*)\.tv ", texts["Tv"], re.M))
texts["Tv"] += "\n" + axioms
# the theorems elaborate one at a time: the set is judged by CPU seconds, and parallel elaboration multiplies them
texts["Tv"] = texts["Tv"].replace("\nset_option maxRecDepth 16384\n", "\nset_option maxRecDepth 16384\nset_option Elab.async false\n", 1)
for n, t in texts.items():
    (planted / f"{n}.lean").write_text(t)
sys.exit(1 if bad else 0)
