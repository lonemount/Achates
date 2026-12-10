#!/usr/bin/env python3
# Default-limit, sequential probes of round 3 F6–F8; generated inputs stay in build/.
from pathlib import Path
import json
import os
import re
import shutil
import subprocess
import sys
import time

subprocess.run(["bash", os.path.join(Path(__file__).resolve().parents[4], "scripts/lake.sh"), "--root", Path(__file__).resolve().parents[4], "--check"]).returncode == 0 or sys.exit(1)
ROOT = Path(__file__).resolve().parents[4]
OUT = ROOT / 'build/m12-t5a/round4/probes'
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
# Same shapes as the reviewer's generator, extended only to the requested sizes.
def asg(name, value): return dict(k='assign', local=name, value=value)
def check(value): return dict(k='check.divisor', divisor=value)
for n in (100, 200, 400, 800):
    shapes[f'fresh{n}'] = [asg('l0', ld('p0'))] + [
        asg(f'l{i}', binary('iadd', ld(f'l{i-1}'), ld('p1')))
        for i in range(1, n+1)] + [ret(ld(f'l{n}'))]
    shapes[f'divs{n}'] = [assign(ld('p0'))] + [stmt for i in range(n)
        for stmt in [check(ld('p1')), assign(binary('iadd',
            binary('idiv', ld('x'), ld('p1')), lit(i)))]] + [ret(ld('x'))]
for n in (50, 100, 150):
    shapes[f'live{n}'] = [asg(f'l{i}', binary('iadd', ld('p1'), lit(i))) for i in range(n)] + [
        asg('p0', binary('iadd', ld('p0'), ld(f'l{i}'))) for i in range(n)] + [ret(ld('p0'))]
for n in sorted(set(range(200, 301, 5)) | set(range(228, 258))):
    shapes[f'body{n}'] = [assign(ld('p0'))] + [assign(binary(
        ['iadd', 'imul', 'ixor'][i % 3], ld('x'), ld('p1' if i % 3 != 1 else 'p0')))
        for i in range(n-2)] + [ret(ld('x'))]
    assert len(shapes[f'body{n}']) == n
expr = ld('l0')
for i in range(1, 63): expr = binary('iadd', expr, ld(f'l{i}'))
shapes['deep64'] = [asg(f'l{i}', binary('iadd', ld('p0'), lit(i))) for i in range(64)] + [
    assign(ld('p1'))] + [assign(binary(['iadd', 'imul', 'ixor'][i % 3],
    ld('x'), ld('p1' if i % 3 != 1 else 'p0'))) for i in range(119)] + [
    ret(binary('iadd', expr, ld('x')))]
# O9 is measured through javac and the lifter, preserving the reviewer's source shape.
shapes['allLive400'] = []
assert len(shapes) == 66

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
results = OUT/'results.json'
records = json.loads(results.read_text()) if results.exists() else []
selected = set(sys.argv[1:])
if sys.argv[1:] == ['--remaining']:
    selected = set(shapes) - {r['name'] for r in records if r['exit'] == 0 and not r['errors']}
for name, body in shapes.items():
    if sys.argv[1:] and name not in selected: continue
    folder = OUT / name
    if folder.exists(): shutil.rmtree(folder)
    folder.mkdir(parents=True)
    locals_ = list(dict.fromkeys(s['local'] for s in body
        if s['k'] == 'assign' and s['local'] not in ('p0', 'p1')))
    if name == 'nested16switch': locals_ = ['x']
    method = dict(id=f'rv.Gap#{name}(II)I', compiler='assembler',
                  params=[dict(name=p, type='I', nullable=False, unsigned=False) for p in ('p0', 'p1')],
                  ret=dict(type='I', nullable=False, unsigned=False),
                  locals=[dict(name=n, type='I') for n in locals_], body=body)
    ir = folder / 'Input.ir.json'
    if name == 'allLive400':
        source = folder/'AllLive.java'
        source.write_text('package rv; public class AllLive { public static int f(int a) {\n' +
            ''.join(f'int x{i} = a + {i};\n' for i in range(400)) +
            'return ' + ' + '.join(f'x{i}' for i in range(400)) + '; } }\n')
        classes = folder/'classes'
        classes.mkdir()
        assert run(['javac', '-g', '-d', str(classes), str(source)], folder/'javac.log') == 0
        assert run([str(ROOT/'bin/achates'), 'extract', '--classpath', str(classes),
                    '--entry', 'rv.AllLive#f(I)I', '--compiler', 'javac', '--out', str(ir)], folder/'extract.log') == 0
        method = next(m for m in json.loads(ir.read_text())['methods'] if m['id'] == 'rv.AllLive#f(I)I')
    else:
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
    assert tv.read_text().count('theorem ') == 1
    assert 'set_option maxRecDepth 16384\n' in tv.read_text()
    assert 'maxHeartbeats' not in tv.read_text()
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
    record['body_statements'] = len(method['body'])
    record['kinds'] = re.findall(r'^-- tv-kinds: (.*)$', text, re.M)
    import hashlib
    raw = (folder/'proof.log').read_bytes()
    record.update(bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest())
    if len(costs) != 1: record['errors'].append('expected exactly one theorem cost')
    records = [r for r in records if r['name'] != name] + [record]
    print(json.dumps(record), flush=True)
    results.write_text(json.dumps(records, indent=2)+'\n')
raise SystemExit(any(r['exit'] or r['errors'] for r in records))
