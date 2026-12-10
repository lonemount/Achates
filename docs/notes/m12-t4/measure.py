#!/usr/bin/env python3
"""Elaborate each fixture's Ir.lean, including .ilean output, through the checked Lake route."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import json
import os
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / 'build/m12-t4/elaboration'
OUT.mkdir(parents=True, exist_ok=True)
FILES = sorted((ROOT / 'tests/fixtures/expected/lean').rglob('Ir.lean'))
if not FILES:
    raise SystemExit('no Ir.lean fixture products')


def elaborate(item):
    label, source = item
    log = OUT / f'{label}.log'
    start = time.monotonic()
    with log.open('w') as stream:
        process = subprocess.Popen([
            str(ROOT / 'scripts/lake.sh'), 'env', 'lean', str(source), '-i', str(OUT / f'{label}.ilean'),
        ], cwd=ROOT, stdout=stream, stderr=subprocess.STDOUT)
        _, status, usage = os.wait4(process.pid, 0)
        process.returncode = os.waitstatus_to_exitcode(status)
    return dict(path=str(source.relative_to(ROOT)), bytes=source.stat().st_size,
                exit=process.returncode, wall=round(time.monotonic() - start, 3),
                cpu=round(usage.ru_utime + usage.ru_stime, 3), log=str(log.relative_to(ROOT)))


largest = max(FILES, key=lambda p: sum(f.stat().st_size for f in p.parent.glob("*.lean")))
record = elaborate(('largest-package', largest))
record['package_bytes'] = sum(f.stat().st_size for f in largest.parent.glob('*.lean'))
print('largest: ' + json.dumps(record), flush=True)
if '--largest-only' in sys.argv:
    raise SystemExit(record['exit'])
if record['exit']:
    raise SystemExit('largest package failed; see its log')
largest_ir = elaborate(('largest-ir', max(FILES, key=lambda p: p.stat().st_size)))
print('largest Ir: ' + json.dumps(largest_ir), flush=True)
if largest_ir['exit']:
    raise SystemExit('largest Ir failed; see its log')
start = time.monotonic()
with ThreadPoolExecutor(max_workers=3) as pool:
    results = list(pool.map(elaborate, ((str(i), p) for i, p in enumerate(FILES))))
wall = time.monotonic() - start
(OUT / 'records.json').write_text(json.dumps(results, indent=2) + '\n')
failures = [r for r in results if r['exit']]
summary = dict(packages=len(results), bytes=sum(r['bytes'] for r in results),
               wall=round(wall, 3), cpu=round(sum(r['cpu'] for r in results), 3),
               failures=len(failures), largest=record, largest_ir=largest_ir,
               slowest=max(results, key=lambda r: r['wall']))
(OUT / 'summary.json').write_text(json.dumps(summary, indent=2) + '\n')
print('whole fixture set: ' + json.dumps(summary), flush=True)
for failure in failures:
    print('FAILED: ' + json.dumps(failure), flush=True)
raise SystemExit(bool(failures))
