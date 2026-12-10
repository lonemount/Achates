#!/usr/bin/env python3
"""Check the reviewer's fixed deep-generator document, without plants or coverage activation."""
from pathlib import Path
import json
import re
import subprocess

root = Path(__file__).resolve().parents[4]
out = root / 'build/m12-t5a/round2/gap-replay'
out.mkdir(parents=True, exist_ok=True)
subprocess.run([str(root / 'scripts/lake.sh'), '--check'], check=True)

def run(args, log):
    with (out / log).open('w') as stream:
        p = subprocess.run([str(a) for a in args], cwd=root, stdout=stream, stderr=subprocess.STDOUT)
    if p.returncode:
        raise SystemExit(f'{log}: exit {p.returncode}')

run(['python3', root / 'tests/fixtures/review/M12-T5a/tools/gen.py', out / 'Rv.ir.json'], 'gen.log')
run([root / 'bin/achates', 'check', '--out', out / 'Rv.manifest.json', out / 'Rv.ir.json'], 'check.log')
run([root / 'bin/achates', 'lean', f'--manifest={out}/Rv.manifest.json', f'--out={out}/pkg', out / 'Rv.ir.json'], 'emit.log')
pkg = out / 'pkg'
source = (pkg / 'Tv.lean').read_text()
for name, descriptor in [('bin4', '(II)I'), ('if4', '(I)I'), ('sw4', '(I)I')]:
    if f'theorem rv.Gap.{name}.tv :' not in source:
        source += (f'theorem rv.Gap.{name}.tv : Sem.tv Ir.doc "rv.Gap#{name}{descriptor}" '
                   f'rv.Gap.{name} [] [.clinitOk, .noStackOverflow, .noOom] := by achates_tv\n')
timer = '''import Lean
open Lean Elab Command
elab "tv_cost " id:str " in " body:command : command => do
  let start ← IO.monoNanosNow
  elabCommand body
  let finish ← IO.monoNanosNow
  logInfo m!"tv-cost: {id.getString} {(finish-start).toFloat / 1000000000.0}"
set_option Elab.async false
'''
source = source.replace('import Funs\n', 'import Funs\n' + timer, 1)
lines = []
for line in source.splitlines():
    if line.startswith('theorem '):
        method = re.search(r'Sem\.tv .*? "([^"]+)"', line)[1]
        lines.append('tv_cost ' + json.dumps(method) + ' in')
    lines.append(line)
assert sum(l.startswith('theorem ') for l in lines) == 37
(pkg / 'TvFull.lean').write_text('\n'.join(lines) + '\n')
config = pkg / 'lakefile.toml'
config.write_text(config.read_text().replace('"Tv",', '"Tv", "TvFull",'))
run([root / 'scripts/lake.sh', '-C', pkg, 'build', 'TvFull'], 'full.log')
text = (out / 'full.log').read_text()
costs = [(m, float(s)) for m, s in re.findall(r'tv-cost: (\S+) ([0-9.]+)', text)]
assert len(costs) == 37 and not re.search(r'^(error|warning):', text, re.M), text
(out / 'costs.json').write_text(json.dumps(costs, indent=2) + '\n')
print(f'37/37 unplanted Sem.tv theorems pass; total {sum(t for _, t in costs):.6f}s')
for method, seconds in costs:
    if method.startswith('rv.Gap#'):
        print(f'{method} {seconds:.6f}s')
