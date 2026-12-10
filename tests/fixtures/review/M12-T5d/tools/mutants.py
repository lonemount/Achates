#!/usr/bin/env python3
"""Each patch applied (git apply, its context selecting the line) to a copy of the one emitter file it names, compiled against
the installed CLI's jars (frontend/cli/build/install/achates/lib), the CLI run with the mutant class first on the class path
over the set's document, and its products compared with the control's. With --derive <tsv>: writes the rows (patch, function,
file, old line, new line) for expected/plants.tsv (the reviewer then marks each row's use); otherwise the changed lines must be
exactly the rows of expected/plants.tsv of that patch, nothing else. Usage: mutants.py <repo root> <set dir> <scratch dir>
[--derive <out.tsv>] (the scratch holds Rv.ir.json, Rv.manifest.json and the control package pkg/)."""
import difflib
import os
import pathlib
import re
import shutil
import subprocess
import sys

root, here, scratch = (pathlib.Path(a).resolve() for a in sys.argv[1:4])
derive = pathlib.Path(sys.argv[5]) if len(sys.argv) > 5 and sys.argv[4] == "--derive" else None
lib = root / "frontend/cli/build/install/achates/lib"
rows = {}
if not derive:
    for line in (here / "expected/plants.tsv").read_text().splitlines():
        if line and not line.startswith("#"):
            patch, function, file, old, new, use = line.split("\t")
            rows.setdefault(patch, set()).add((function, file, old, new))
bad = 0
out = []


def blocks(lines, file):
    """The file as blocks under headers: a Funs function (`-- rv.X#m(..) (kotlinc)`, `-- ... loop n`, ...), a Types class
    (`-- rv.XCls`), a Consts constant (`-- <class>.<name>`, when the emitter writes one), a Tv record (its method id), an Ir
    definition (`def entries`, `def helpers`); the lines before the first header under the key ``."""
    out, key = {}, ""
    for l in lines:
        m = re.match(r'^-- tv-method: "([^"]+)"', l) if file == "Tv" else None
        if m:
            key = m[1]
        elif file == "Ir":
            if l.startswith("def "): key = l.split(" ")[1]   # Ir.lean: the blocks are its definitions (doc, sha256, entries, helpers)
        elif l.startswith("-- ") and not l.startswith(("-- Generated", "-- No model", "--   ")):
            key = l[3:]
        out.setdefault(key, []).append(l)
    return out


def changes(control, mutant, file):
    """The changed lines of a file, as (block, file, old, new) rows: a block that keeps its length is compared line by line
    (the planter applies a block's rows in one pass, so a moved line is a chain of replacements); another by difflib."""
    rows = set()
    c, m = blocks(control, file), blocks(mutant, file)
    for key in sorted(set(c) | set(m)):
        a, b = c.get(key, []), m.get(key, [])
        if len(a) == len(b):
            for o, n in zip(a, b):
                if o != n: rows.add((key, file, o, n))
            continue
        for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
            if tag == "equal": continue
            olds, news = a[i1:i2], b[j1:j2]
            if tag == "delete":
                for o in olds: rows.add((key, file, o, ""))
            elif tag == "replace" and len(olds) == len(news):
                for o, n in zip(olds, news): rows.add((key, file, o, n))
            else:
                rows.add((key, file, "\\n".join(olds), "\\n".join(news)))
    return rows


for patch in sorted((here / "patches").glob("*.patch"), key=lambda p: int(p.stem.split("-")[0])):
    name = patch.stem
    text = patch.read_text()
    file = re.search(r"^\+\+\+ b/(\S+)$", text, re.M)[1]
    work = scratch / "mutants" / name
    if work.exists():
        shutil.rmtree(work)
    copy = work / "tree" / file
    copy.parent.mkdir(parents=True)
    shutil.copyfile(root / file, copy)
    env = dict(os.environ, GIT_CEILING_DIRECTORIES=str(work.parent.parent))
    r = subprocess.run(["git", "apply", "-p1", "--unsafe-paths", "--directory=" + str(work / "tree"), str(patch)], cwd=work, env=env, capture_output=True, text=True)
    if r.returncode != 0:
        print(f"FAIL {name}: does not apply: {r.stderr.strip()[-300:]}"); bad += 1; continue
    (work / "classes").mkdir()
    r = subprocess.run(["javac", "--release", "21", "-nowarn", "-cp", f"{lib}/*", "-d", str(work / "classes"), str(copy)], capture_output=True, text=True)
    if r.returncode != 0:
        print(f"FAIL {name}: javac: {r.stderr[-600:]}"); bad += 1; continue
    r = subprocess.run(["java", "-cp", f"{work / 'classes'}:{lib}/*", "achates.cli.Main", "lean", f"--lean-dir={root / 'lean'}",
                        "--manifest=Rv.manifest.json", f"--out={work / 'pkg'}", "Rv.ir.json"], cwd=scratch, capture_output=True, text=True)
    if r.returncode != 0:
        print(f"FAIL {name}: achates lean (mutant): {r.stderr[-600:]}"); bad += 1; continue
    changed = set()
    for file_ in ("Types", "Consts", "Funs", "Tv", "Ir"):
        control = (scratch / "pkg" / f"{file_}.lean").read_text().splitlines()
        mutant = (work / "pkg" / f"{file_}.lean").read_text().splitlines()
        changed |= changes(control, mutant, file_)
    if derive:
        for fn, file_, o, n in sorted(changed, key=lambda r: (r[0], r[1], r[2], r[3])):
            out.append(f"{name}\t{fn}\t{file_}\t{o}\t{n}\t?")
        print(f"derived {name}: {len(changed)} changed lines")
        continue
    expected = rows.get(name, set())
    if changed != expected:
        print(f"FAIL {name}: changed lines differ from the pins"); bad += 1
        for c in sorted(changed - expected): print("  unexpected:", c)
        for c in sorted(expected - changed): print("  missing:", c)
        continue
    print(f"ok {name}: {len(expected)} changed lines, as pinned")
if derive:
    derive.write_text("\n".join(out) + "\n")
sys.exit(1 if bad else 0)
