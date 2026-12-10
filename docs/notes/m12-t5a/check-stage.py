#!/usr/bin/env python3
"""Build stage-tagged and proof-regression Tv modules in scratch packages, recording each theorem's cost."""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor, as_completed
import argparse
import json
import re
import shutil
import subprocess
import sys
import time

def decode_literal(text):
    """Decode LeanNames.literal's quote, backslash and two-digit hex escapes."""
    if len(text) < 2 or text[0] != '"' or text[-1] != '"':
        raise ValueError('expected a complete emitted Lean string literal')
    out, i = [], 1
    while i < len(text) - 1:
        ch = text[i]
        i += 1
        if ch != '\\':
            out.append(ch)
            continue
        escape = text[i]
        i += 1
        if escape in ['"', '\\']:
            out.append(escape)
        elif escape == 'x':
            digits = text[i:i+2]
            if len(digits) != 2 or any(c not in '0123456789abcdefABCDEF' for c in digits):
                raise ValueError('invalid emitted Lean hex escape')
            out.append(chr(int(digits, 16)))
            i += 2
        else:
            raise ValueError(f'unexpected emitted Lean escape {escape!r}')
    return ''.join(out)

ROOT = Path(__file__).resolve().parents[3]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--all', action='store_true', help='select every golden with a Tv theorem')
parser.add_argument('--list', action='store_true')
parser.add_argument('--workers', type=int, help='reduce concurrency below the memory-derived cap')
parser.add_argument('keys', nargs='*')
args = parser.parse_args()
all_goldens, list_only, keys = args.all, args.list, args.keys
# Isolated ecj LocalsWide: 5,762,632 KiB peak process RSS (round3/memory-locals-wide-run.json).
# Reserve 7 GiB per package plus 2 GiB for the driver, Lake and shared dependencies.
# With no finite cgroup ceiling, remain sequential rather than guessing host availability.
memory_max = Path('/sys/fs/cgroup/memory.max')
limit = memory_max.read_text().strip() if memory_max.is_file() else 'max'
worker_cap = min(3, max(1, (int(limit) - 2 * 2**30) // (7 * 2**30))) if limit.isdigit() else 1
workers = worker_cap if args.workers is None else args.workers
if not 1 <= workers <= worker_cap:
    parser.error(f'workers must be between 1 and the memory cap {worker_cap}')
OUT = ROOT / ('build/m12-t5a/all' if all_goldens else 'build/m12-t5a/stage')
OUT.mkdir(parents=True, exist_ok=True)
subprocess.run([str(ROOT / 'scripts/lake.sh'), '--check'], check=True)
# Build shared proof dependencies once before the scratch-package workers use them.
subprocess.run([str(ROOT / 'scripts/lake.sh'), 'build', 'AchatesProof'], check=True)
GOLD = ROOT / 'tests/fixtures/expected/lean'
regression = set()
for source in (ROOT / 'lean/ProofRegression/Models').rglob('SOURCE'):
    for line in source.read_text().splitlines():
        if line.startswith('ir tests/fixtures/expected/ir/'):
            regression.add(line.removeprefix('ir tests/fixtures/expected/ir/').removesuffix('.ir.json'))
selected = []
for tv in sorted(GOLD.rglob('Tv.lean')):
    key = tv.parent.relative_to(GOLD).as_posix()
    methods = re.findall(r'^theorem (.+?)\.tv : .*?Sem\.tv .*? "([^"]+)"', tv.read_text(), re.M)
    if not methods:
        continue
    source = ROOT / 'tests/fixtures' / '/'.join(key.split('/')[1:])
    stage = any(p.is_file() and re.search(r'\bmilestone:\s*(?:M1|M2|M3|M4|M5|M6)\b', p.read_text())
                for p in (source.with_suffix(e) for e in ('.java', '.kt', '.asm', '.json')))
    if all_goldens or (key in keys if keys else stage or key in regression):
        selected.append((key, tv, methods))
print(f'stage: {len(selected)} packages, {sum(len(x[2]) for x in selected)} methods; workers={workers}, memory.max={limit}', flush=True)
if list_only:
    raise SystemExit(0)
TIMER = '''import Lean
open Lean Elab Command
elab "tv_cost " methodIndex:num " in " body:command : command => do
  let start ← IO.monoNanosNow
  elabCommand body
  let finish ← IO.monoNanosNow
  logInfo m!"tv-cost: {methodIndex.getNat} {(finish - start).toFloat / 1000000000.0}"
'''

def build(item):
    key, tv, methods = item
    package = OUT / 'packages' / key
    package.mkdir(parents=True, exist_ok=True)
    for name in ('Types', 'Consts', 'Funs', 'Ir'):
        shutil.copyfile(tv.parent / (name + '.lean'), package / (name + '.lean'))
    shutil.copyfile(ROOT / 'lean/lean-toolchain', package / 'lean-toolchain')
    (package / 'lakefile.toml').write_text(f'''name = "tvstage"
leanOptions = {{ autoImplicit = false }}
[[require]]
name = "Achates"
path = "{ROOT / 'lean'}"
[[lean_lib]]
name = "Stage"
roots = ["Types", "Consts", "Funs", "Ir", "TvTimer", "Tv"]
''')
    (package / 'TvTimer.lean').write_text(TIMER)
    text = tv.read_text().replace('import AchatesProof\n', 'import AchatesProof\nimport TvTimer\n', 1)
    text = text.replace('-- Translation validation,', 'set_option Elab.async false\n\n-- Translation validation,', 1)
    lines, timer_methods = [], []
    method = None
    for line in text.splitlines():
        if line.startswith('-- tv-method: '):
            method = decode_literal(line.removeprefix('-- tv-method: '))
        if line.startswith('theorem '):
            if method is None:
                raise ValueError(f'{key}: theorem has no method metadata')
            lines.append(f'tv_cost {len(timer_methods)} in')
            timer_methods.append(method)
        lines.append(line)
    if len(timer_methods) != len(methods):
        raise ValueError(f'{key}: timer inventory differs from the theorem inventory')
    (package / 'Tv.lean').write_text('\n'.join(lines) + '\n')
    # Force this run's theorem timings; keep shared dependencies cached.
    # Scratch products only, never source/golden files.
    for products in (package / '.lake/build/lib/lean', package / '.lake/build/ir'):
        if products.is_dir():
            for product in products.glob('Tv.*'):
                if product.is_file():
                    product.unlink()
    log = package / 'build.log'
    start = time.monotonic()
    with log.open('w') as out:
        result = subprocess.run([str(ROOT / 'scripts/lake.sh'), '-C', str(package), 'build', 'Tv'],
                                cwd=ROOT, stdout=out, stderr=subprocess.STDOUT)
    output = log.read_text()
    # Numeric log labels avoid Lean/string-log escaping changing a JVM name.
    # The canonical ID comes from the same metadata immediately before the
    # theorem; duplicate or out-of-range reports fail the run.
    costs, reported = [], set()
    for match in re.finditer(r'tv-cost: ([0-9]+) ([0-9.]+)', output):
        index = int(match[1])
        if index >= len(timer_methods) or index in reported:
            raise ValueError(f'{key}: invalid timer index {index}')
        reported.add(index)
        costs.append((timer_methods[index], float(match[2])))
    errors = [line for line in output.splitlines() if line.startswith(('error:', 'warning:'))]
    ok = result.returncode == 0 and not errors and len(costs) == len(methods)
    return dict(package=key, ok=ok, exit=result.returncode, methods=len(methods), costs=costs,
                wall=time.monotonic()-start, errors=errors, log=str(log.relative_to(ROOT)))

records = []
with ThreadPoolExecutor(max_workers=workers) as pool:
    futures = [pool.submit(build, item) for item in selected]
    for future in as_completed(futures):
        record = future.result()
        records.append(record)
        (OUT / 'records.json').write_text(json.dumps(records, indent=2) + '\n')
        print(f"{'ok' if record['ok'] else 'FAIL'} {record['package']} {record['methods']} methods {record['wall']:.3f}s", flush=True)
print(f"stage result: {sum(r['ok'] for r in records)}/{len(records)} packages ok", flush=True)
raise SystemExit(any(not r['ok'] for r in records))
