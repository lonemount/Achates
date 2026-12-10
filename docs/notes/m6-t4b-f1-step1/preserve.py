#!/usr/bin/env python3
"""Audit the approved step-1 preservation rules against the merged base.
Run from the repository root: python3 docs/notes/m6-t4b-f1-step1/preserve.py.
Hunks are read by BOTH header counts (an empty context line counts), and located
by their exact preimage, nearest the old header line. No source is patched.
"""
import ast
import difflib
import importlib.util
from pathlib import Path
import re
import subprocess
import sys

sys.dont_write_bytecode = True
BASE = 'afb69cb3e2e0e56f2d2477accf0b1981d98aad25'
OWN = 'frontend/own/src/main/java/achates/own/'

def original(path):
    return subprocess.check_output(['git', 'show', BASE + ':' + path], text=True)

protected = {}
placements = []
for patch in sorted(Path('mutation/patches').glob('*.patch')):
    lines = patch.read_text().split('\n')
    i, target = 0, None
    while i < len(lines):
        if lines[i].startswith('+++ b/'):
            target = lines[i][6:]
        head = re.match(r'@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@', lines[i])
        i += 1
        if not head:
            continue
        body, old_count, new_count = [], 0, 0
        no, nn = int(head[2] or 1), int(head[4] or 1)
        while old_count < no or new_count < nn:
            line = lines[i] or ' '
            i += 1
            if line.startswith('\\'):
                continue
            assert line[0] in ' +-'
            body.append(line)
            old_count += line[0] in ' -'
            new_count += line[0] in ' +'
        assert (old_count, new_count) == (no, nn)
        if not target or not target.startswith(OWN):
            continue
        source = original(target).split('\n')
        preimage = [line[1:] for line in body if line[0] in ' -']
        matches = [k for k in range(len(source) - len(preimage) + 1) if source[k:k + len(preimage)] == preimage]
        assert matches, (patch, target, head[1])
        start = min(matches, key=lambda k: (abs(k + 1 - int(head[1])), k)) + 1
        # At this base every preimage is unique, so git's offset search has no tie.
        assert len(matches) == 1, (patch, matches)
        minus, changed, line_no = set(), [], start
        for line in body:
            if line[0] == '-':
                minus.add(line_no)
                changed.append(line_no)
                line_no += 1
            elif line[0] == '+':
                changed.append(line_no - 0.5)
            else:
                line_no += 1
        first, last = min(changed), max(changed)
        protected.setdefault(target, []).append((patch.name, minus, first, last))
        placements.append(f'{target}\t{patch.name}\t{head[1]}\t{start}\t{first}\t{last}\t' + (','.join(map(str, sorted(minus))) or '-'))

bad = []
for target, hunks in protected.items():
    before = original(target).split('\n')
    after = Path(target).read_text().split('\n')
    for kind, i, j, k, l in difflib.SequenceMatcher(None, before, after, autojunk=False).get_opcodes():
        if kind == 'equal':
            continue
        for name, minus, first, last in hunks:
            for n in range(i + 1, j + 1):
                if n in minus or first <= n <= last:
                    bad.append((target, name, 'changed', n))
            if kind == 'insert' and (first < i + 0.5 < last or first == last == i + 0.5):
                bad.append((target, name, 'inserted', i + 0.5))
            if kind == 'replace' and first == last and i + 0.5 <= first <= j + 0.5:
                bad.append((target, name, 'replaced insertion site', first))

# Census by the rule: review tools naming own source, searched anew at this base.
# These are the four tools that search exact own plant preimages; other own users
# compile against or reflect on members, checked separately with javap below.
plants = []
for suite, tool in [('M4-T1d', 'plants1d.py'), ('M4-T2b', 'plants2b.py'), ('M4-T16d', 'plants16d.py')]:
    path = Path('tests/fixtures/review') / suite / 'tools' / tool
    spec = importlib.util.spec_from_file_location(tool[:-3], path)
    module = importlib.util.module_from_spec(spec)
    try:
        spec.loader.exec_module(module)
    except SystemExit:
        pass
    for name, edits in module.PLANTS.items():
        for edit in edits[0] if isinstance(edits[0], list) else [edits]:
            path, old = edit[:2]
            if '/' not in path:
                path = OWN + path
            if path.startswith(OWN):
                plants.append((suite, name, path, old))
lit = r'"((?:[^"\\]|\\.)*)"'
source = Path('tests/fixtures/review/M5-T1b/tools/Plants5.java').read_text()
for match in re.finditer(r'p\(\s*' + lit + r'\s*,\s*(\w+)\s*\+\s*' + lit + r'\s*,((?:\s*' + lit + r'\s*,?)+)\)', source):
    if 'own' not in match[2].lower():
        continue
    strings = [ast.literal_eval('"' + t + '"') for t in re.findall(lit, match[4])]
    for old in strings[0::2]:
        plants.append(('M5-T1b', match[1], OWN + match[3], old))
plant_rows = []
for suite, name, path, old in plants:
    before, after = original(path).count(old), Path(path).read_text().count(old)
    plant_rows.append(f'{suite}\t{name}\t{path}\t{before}\t{after}')
    if before != after:
        bad.append(('plant', suite, name, before, after))

out = Path('build/m6-t4bf1-step1')
out.mkdir(parents=True, exist_ok=True)
(out / 'hunks.tsv').write_text('\n'.join(placements) + '\n')
(out / 'plants.tsv').write_text('\n'.join(plant_rows) + '\n')
minus_count = sum(len(set().union(*(h[1] for h in hunks))) for hunks in protected.values())
print(f'Base {BASE}: {len(placements)} own hunks; {minus_count} distinct removed lines; {len(plants)} exact plant texts')
print(f'Protected changes: {len(bad)}')
for finding in bad:
    print(finding)

failures = []
patches = list(sorted(Path('mutation/patches').glob('*.patch')))
for patch in patches:
    check = subprocess.run(['git', 'apply', '--check', str(patch)], capture_output=True, text=True)
    if check.returncode:
        failures.append(patch.name)
print(f'Patch check: {len(patches) - len(failures)}/{len(patches)} apply unchanged; {len(failures)} fail on context only' if not bad else 'Patch check has protected-line violations')
for name in failures:
    print(name)
(out / 'context-only.txt').write_text('\n'.join(failures) + '\n')
if bad:
    sys.exit(1)
