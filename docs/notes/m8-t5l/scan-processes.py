#!/usr/bin/env python3
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "scripts/lake.sh"), "--root", os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "--check"]).returncode == 0 or sys.exit(1)
"""Run each import group in a fresh Lean process; don't retain imported IR."""
from pathlib import Path
import re
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[3]
MODE, TABLE = sys.argv[1:]
TABLE = str(Path(TABLE).resolve())
OUT = ROOT / 'build/m8-t5l'
DRIVER = ROOT / 'docs/notes/m8-t5l/scan.lean'
CMD = ['lake', 'env', 'lean', '--run', str(DRIVER)]
plan = subprocess.check_output(CMD + ['--headers-census', TABLE], cwd=ROOT / 'lean', text=True)
files, groups, failures = map(int, re.search(r'headers: (\d+) files, (\d+) import environments, (\d+) refusals', plan).groups())
assert failures == 0, plan
kinds, scanned, commands, refused = {}, 0, 0, 0
start = time.monotonic()
for i in range(groups):
    path = OUT / (MODE.removeprefix('--') + f'-group{i:02d}.log')
    with path.open('w') as output:
        run = subprocess.run(CMD + [MODE, TABLE, str(i)], cwd=ROOT / 'lean', stdout=output, stderr=subprocess.STDOUT)
    text = path.read_text()
    if run.returncode:
        raise SystemExit(f'group {i} failed ({run.returncode}): {path}')
    for line in text.splitlines():
        row = line.split('\t')
        if len(row) == 3 and row[0] == 'kind':
            kinds.setdefault(row[1], row[2])
    if MODE.startswith('--measure'):
        n, c, _, r = map(int, re.search(r'scan: (\d+) files, (\d+) commands, (\d+) kinds, (\d+) refusals', text).groups())
        commands += c
    else:
        n, r = map(int, re.search(r'scan: (\d+) files, (\d+) refusals', text).groups())
    scanned += n
    refused += r
    print(f'group {i + 1}/{groups}: {n} files, {r} refusals', flush=True)
assert scanned == files, (scanned, files)
for name, path in kinds.items():
    print(f'kind\t{name}\t{path}')
if MODE.startswith('--measure'):
    print(f'scan: {scanned} files, {commands} commands, {len(kinds)} kinds, {refused} refusals, {groups} import environments; wall {time.monotonic() - start:.2f}s', flush=True)
else:
    print(f'scan: {scanned} files, {refused} refusals, {groups} import environments; wall {time.monotonic() - start:.2f}s', flush=True)
