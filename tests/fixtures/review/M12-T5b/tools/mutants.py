#!/usr/bin/env python3
"""The deep part's link from each patch to its pinned text: the patched file compiled against the installed CLI's jars
(frontend/cli/build/install/achates/lib), the CLI run with the mutant class first on the class path over the set's document,
and its products compared with the control's: the changed lines are exactly the rows of expected/plants.tsv of that patch,
each in both twins (rv.Ctl and rv.Plant), and nothing else changes. Usage: mutants.py <repo root> <set dir> <scratch dir>
(the scratch holds Rv.ir.json, Rv.manifest.json and the control package pkg/)."""
import pathlib
import re
import shutil
import subprocess
import sys

root, here, scratch = (pathlib.Path(a).resolve() for a in sys.argv[1:4])
lib = root / "frontend/cli/build/install/achates/lib"
rows = {}
for line in (here / "expected/plants.tsv").read_text().splitlines():
    if line and not line.startswith("#"):
        patch, method, file, old, new, use = line.split("\t")
        rows.setdefault(patch, set()).add((file, old, new))
bad = 0
for patch in sorted((here / "patches").glob("*.patch")):
    name = patch.stem
    text = patch.read_text()
    file = re.search(r"^\+\+\+ b/(\S+)$", text, re.M)[1]
    minus = [l[1:] for l in text.splitlines(True) if l.startswith("-") and not l.startswith("---")]
    plus = [l[1:] for l in text.splitlines(True) if l.startswith("+") and not l.startswith("+++")]
    work = scratch / "mutants" / name
    if work.exists():
        shutil.rmtree(work)
    src = work / "src/achates/emit" / pathlib.Path(file).name
    src.parent.mkdir(parents=True)
    (work / "classes").mkdir()
    original = (root / file).read_text()
    if original.count(minus[0]) != 1:
        print(f"FAIL {name}: the deleted line is not exactly once in {file}"); bad += 1; continue
    src.write_text(original.replace(minus[0], plus[0]))
    r = subprocess.run(["javac", "--release", "21", "-nowarn", "-cp", f"{lib}/*", "-d", str(work / "classes"), str(src)],
                       capture_output=True, text=True)
    if r.returncode != 0:
        print(f"FAIL {name}: javac: {r.stderr[-600:]}"); bad += 1; continue
    r = subprocess.run(["java", "-cp", f"{work / 'classes'}:{lib}/*", "achates.cli.Main", "lean", f"--lean-dir={root / 'lean'}",
                        "--manifest=Rv.manifest.json", f"--out={work / 'pkg'}", "Rv.ir.json"], cwd=scratch, capture_output=True, text=True)
    if r.returncode != 0:
        print(f"FAIL {name}: achates lean (mutant): {r.stderr[-600:]}"); bad += 1; continue
    expected = set()
    for file_, old, new in rows.get(name, ()):
        for twin in ("Ctl", "Plant"):
            o = old.replace("rv.Plant", f"rv.{twin}"); n = new.replace("rv.Plant", f"rv.{twin}")
            expected.add((file_, o, n))
    changed = set()
    for file_ in ("Funs", "Tv", "Ir"):
        control = (scratch / "pkg" / f"{file_}.lean").read_text().splitlines()
        mutant = (work / "pkg" / f"{file_}.lean").read_text().splitlines()
        # Ir.lean's entries change with the theorem's words under the same mutation: compared by its theorem rows
        if file_ == "Ir":
            if (control != mutant) != any(f == "Tv" for f, _, _ in expected):
                print(f"FAIL {name}: Ir.lean {'changes' if control != mutant else 'is unchanged'}"); bad += 1
            continue
        import difflib
        for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, control, mutant, autojunk=False).get_opcodes():
            if tag == "equal":
                continue
            olds, news = control[i1:i2], mutant[j1:j2]
            if tag == "delete":
                for o in olds: changed.add((file_, o, ""))
            elif tag == "replace" and len(olds) == len(news):
                for o, n in zip(olds, news): changed.add((file_, o, n))
            else:
                changed.add((file_, "\n".join(olds), "\n".join(news)))
    if changed != expected:
        print(f"FAIL {name}: changed lines differ from the pins"); bad += 1
        for c in sorted(changed - expected): print("  unexpected:", c)
        for c in sorted(expected - changed): print("  missing:", c)
        continue
    print(f"ok {name}: {len(expected)} changed lines, as pinned")
sys.exit(1 if bad else 0)
