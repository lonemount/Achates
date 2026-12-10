#!/usr/bin/env python3
# Default-limit, sequential probes of round 2 F5; generated inputs stay in build/.
from pathlib import Path
import json
import os
import re
import shutil
import subprocess
import sys
import time

subprocess.run(["bash", os.path.join(Path(__file__).resolve().parents[3], "scripts/lake.sh"), "--root", Path(__file__).resolve().parents[3], "--check"]).returncode == 0 or sys.exit(1)
ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / 'build/m12-t5a/round3/lengths'
OUT.mkdir(parents=True, exist_ok=True)

def ld(n): return dict(k='load', place=dict(k='local', name=n))
def lit(n): return dict(k='const', type='I', value=str(n))
def assign(e): return dict(k='assign', local='x', value=e)
def ret(e): return dict(k='return', value=e)
def binary(op, a, b): return dict(k='binop', op=op, left=a, right=b)
def branch(i, yes, no):
    return dict(k='if', cond=dict(k='cmp', op='icmplt', left=ld('p0'), right=lit(i)), then_=yes, else_=no)
def ite(i, yes, no):
    b = branch(i, yes, no)
    b['then'] = b.pop('then_'); b['else'] = b.pop('else_')
    return b

def switch(i, returning=False):
    finish = ret if returning else assign
    return dict(k='switch', selector=ld('p1'),
                cases=[dict(keys=[str(i), str(i+1), str(i+2)], body=[finish(lit(i))])],
                default=[finish(ld('p0'))])

shapes = {}
for n in (100, 200, 400, 800):
    shapes[f'chain{n}'] = [assign(ld('p0'))] + [assign(binary(
        ['iadd', 'imul', 'ixor'][i % 3], ld('x'), ld('p1' if i % 3 != 1 else 'p0')))
        for i in range(n)] + [ret(ld('x'))]
shapes['ifs64'] = [assign(ld('p0'))] + [ite(i,
    [assign(binary('iadd', ld('x'), ld('p1')))],
    [assign(binary('ixor', ld('x'), ld('p0')))]) for i in range(64)] + [ret(ld('x'))]
shapes['switch100'] = [dict(k='switch', selector=ld('p0'),
    cases=[dict(keys=[str(i)], body=[ret(binary('iadd', ld('p1'), lit(i)))]) for i in range(100)],
    default=[ret(ld('p0'))])]
# IR's level-32 cap counts statements: the innermost if has empty arms.
body = []
for i in range(32): body = [ite(i, body, [])]
shapes['nested32'] = body + [ret(ld('p0'))]
body = [ret(ld('x'))]
for i in range(16): body = [ite(i, [switch(3*i)] + body, [switch(3*i, returning=True)])]
shapes['nested16switch'] = body
TIMER = '''import Lean
open Lean Elab Command
elab "tv_cost " id:str " in " body:command : command => do
  let start ← IO.monoNanosNow
  elabCommand body
  let finish ← IO.monoNanosNow
  logInfo m!"tv-cost: {id.getString} {(finish-start).toFloat / 1000000000.0}"
'''

def run(cmd, log):
    with log.open('w') as out:
        return subprocess.run(cmd, cwd=ROOT, stdout=out, stderr=subprocess.STDOUT).returncode

subprocess.run([str(ROOT / 'scripts/lake.sh'), 'build', 'AchatesProof'], check=True)
records = []
for name, body in shapes.items():
    if sys.argv[1:] and name not in sys.argv[1:]: continue
    folder = OUT / name
    folder.mkdir(parents=True, exist_ok=True)
    method = dict(id=f'rv.Gap#{name}(II)I', compiler='assembler',
                  params=[dict(name=p, type='I', nullable=False, unsigned=False) for p in ('p0', 'p1')],
                  ret=dict(type='I', nullable=False, unsigned=False), locals=([dict(name='x', type='I')] if name.startswith('chain') or name in ('ifs64', 'nested16switch') else []), body=body)
    ir = folder / 'Input.ir.json'
    ir.write_text(json.dumps(dict(schema='achates-ir/0.1', methods=[method]))+'\n')
    manifest = folder / 'Input.manifest.json'
    for args, log in [(['check', '--out', str(manifest), str(ir)], 'check.log'),
                      (['lean', '--manifest='+str(manifest), '--out='+str(folder/'pkg'), str(ir)], 'emit.log')]:
        if run([str(ROOT/'bin/achates'), *args], folder/log):
            raise SystemExit(f'{name}: {log} failed')
    pkg = folder / 'pkg'
    shutil.copyfile(ROOT / 'lean/lean-toolchain', pkg / 'lean-toolchain')
    (pkg / 'lakefile.toml').write_text(f'''name = "lengthcost"
leanOptions = {{ autoImplicit = false }}
[[require]]
name = "Achates"
path = "{ROOT / 'lean'}"
[[lean_lib]]
name = "Probe"
roots = ["Types", "Consts", "Funs", "Ir", "TvTimer", "Tv"]
''')
    (pkg / 'TvTimer.lean').write_text(TIMER)
    tv = pkg / 'Tv.lean'
    text = tv.read_text().replace('import AchatesProof\n', 'import AchatesProof\nimport TvTimer\n')
    text = text.replace('-- Translation validation,', 'set_option Elab.async false\n\n-- Translation validation,', 1)
    text = re.sub(r'^(theorem .*?)$', lambda m: 'tv_cost '+json.dumps(method['id'])+' in\n'+m[1], text, flags=re.M)
    tv.write_text(text)
    load = Path('/proc/loadavg').read_text().strip()
    start = time.monotonic()
    code = run([str(ROOT / 'scripts/lake.sh'), '-C', str(pkg), 'build', 'Tv'], folder/'proof.log')
    output = (folder/'proof.log').read_text()
    costs = re.findall(r'tv-cost: (\S+) ([0-9.]+)', output)
    errors = [l for l in output.splitlines() if l.startswith(('error:', 'warning:'))]
    record = dict(name=name, exit=code, costs=costs, wall=time.monotonic()-start, load=load, errors=errors)
    records.append(record)
    print(json.dumps(record), flush=True)
    (OUT/'results.json').write_text(json.dumps(records, indent=2)+'\n')
raise SystemExit(any(r['exit'] or r['errors'] for r in records))
