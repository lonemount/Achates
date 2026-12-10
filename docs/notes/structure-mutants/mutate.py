#!/usr/bin/env python3
"""Mutants of frontend/structure/src/main (M2-T2a, docs/notes/structure.md): apply one textual edit at a time, run the fast tests of
the module, restore the file. Usage: docs/notes/structure-mutants/mutate.py [ids...]   (no ids: all). Each run takes 15 to 25 s.
`mutants.json` has, for each mutant, the file, the text replaced, the text put in its place, what it means and the outcome of the run
that was kept: "killed", or "equivalent" (with the argument in docs/notes/structure.md). R9 is left out of "all" because it hangs:
the units of a region are then not in a topological order and the dominator iteration does not end (a run is killed by its timeout)."""
import json, os, re, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..'))
SRC = ROOT + '/frontend/structure/src/main/java/achates/structure/'
mutants = json.load(open(HERE + '/mutants.json'))
want = sys.argv[1:]
for m in mutants:
    if (want and m['id'] not in want) or (not want and m['id'] == 'R9'):
        continue
    path = SRC + m['file']
    orig = open(path).read()
    if orig.count(m['old']) != 1:
        print(m['id'], 'SKIP: the text to replace occurs', orig.count(m['old']), 'times')
        continue
    open(path, 'w').write(orig.replace(m['old'], m['new']))
    try:
        try:
            r = subprocess.run(['./gradlew', '-q', ':frontend:structure:test'], cwd=ROOT, capture_output=True, text=True, timeout=180)
            out = r.stdout + r.stderr
            status = 'SURVIVED' if r.returncode == 0 else ('compile error' if 'error:' in out else 'killed')
        except subprocess.TimeoutExpired:
            status = 'killed (timeout)'
        print(m['id'], status, '|', m['what'], '| kept outcome:', m['outcome'], flush=True)
    finally:
        open(path, 'w').write(orig)
