#!/usr/bin/env python3
"""Run every reviewer set naming Tv, sequentially, then make proofs; retain every result."""
from pathlib import Path
import hashlib
import json
import subprocess
import time

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / 'build/m12-t5a/preflight'
OUT.mkdir(parents=True, exist_ok=True)
subprocess.run([str(ROOT / 'scripts/lake.sh'), '--check'], check=True)
files = subprocess.check_output(['git', 'grep', '-l', '-w', 'Tv', '--', 'tests/fixtures/review'],
                                cwd=ROOT, text=True).splitlines()
sets = sorted({Path(path).parts[3] for path in files})
records = []
print(f'preflight: {len(sets)} Tv reviewer sets, each alone; then make proofs', flush=True)
for name, command in [(name, ['bash', str(ROOT / 'tests/fixtures/review' / name / 'run.sh'), str(ROOT)])
                      for name in sets] + [('proofs', ['make', 'proofs'])]:
    log = OUT / (name + '.log')
    start_load = Path('/proc/loadavg').read_text().split()[0]
    start = time.monotonic()
    with log.open('w') as output:
        result = subprocess.run(command, cwd=ROOT, stdout=output, stderr=subprocess.STDOUT)
    data = log.read_bytes()
    record = dict(name=name, exit=result.returncode, wall=time.monotonic()-start,
                  load_start=start_load, load_end=Path('/proc/loadavg').read_text().split()[0],
                  log=str(log.relative_to(ROOT)), bytes=len(data), sha256=hashlib.sha256(data).hexdigest())
    records.append(record)
    (OUT / 'records.json').write_text(json.dumps(records, indent=2) + '\n')
    print(f"{'ok' if result.returncode == 0 else 'FAIL'} {name} {record['wall']:.3f}s exit={result.returncode}", flush=True)
print(f"preflight result: {sum(r['exit'] == 0 for r in records)}/{len(records)} ok", flush=True)
raise SystemExit(any(r['exit'] != 0 for r in records))
