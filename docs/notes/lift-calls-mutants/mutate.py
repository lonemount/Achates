#!/usr/bin/env python3
"""Mutants of the static-call code of frontend/lift (M2-T1e, docs/notes/lift.md "Static calls, the closure and linking"): apply one
textual edit at a time, run the fast tests of the module (and of frontend/structure for the ones that only its tests can see), restore
the file. Usage: docs/notes/lift-calls-mutants/mutate.py [ids...]   (no ids: all). Each run takes 20 to 70 s on a loaded host.
`mutants.json` has, for each mutant, the file, the text replaced, the text put in its place, what it means and the outcome of the run
that was kept: "killed", or "equivalent" (with the argument in docs/notes/lift.md)."""
import json, os, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..'))
SRC = ROOT + '/frontend/lift/src/main/java/achates/lift/'
mutants = json.load(open(HERE + '/mutants.json'))
want = sys.argv[1:]
for m in mutants:
    if want and m['id'] not in want:
        continue
    path = SRC + m['file']
    orig = open(path).read()
    if orig.count(m['old']) != 1:
        print(m['id'], 'SKIP: the text to replace occurs', orig.count(m['old']), 'times')
        continue
    open(path, 'w').write(orig.replace(m['old'], m['new']))
    try:
        try:
            tasks = [':frontend:lift:test'] + ([':frontend:structure:test'] if m.get('structure') else [])
            r = subprocess.run(['./gradlew', '-q'] + tasks, cwd=ROOT, capture_output=True, text=True, timeout=300)
            out = r.stdout + r.stderr
            status = 'SURVIVED' if r.returncode == 0 else ('compile error' if 'error:' in out else 'killed')
        except subprocess.TimeoutExpired:
            status = 'killed (timeout)'
        print(m['id'], status, '|', m['what'], '| kept outcome:', m['outcome'], flush=True)
    finally:
        open(path, 'w').write(orig)
