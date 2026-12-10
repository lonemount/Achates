"""Round-3 F4/F5 acceptances, sequentially with default heartbeats.
Every package is fresh. The unchanged round-2 timer measures the five statements.
"""
import json, pathlib, re, resource, subprocess, sys, time
root = pathlib.Path.cwd()
subprocess.run([str(root/'scripts/lake.sh'), '--check'], check=True)
out = root/'build/m12-t5d-r4'/(sys.argv[1] if len(sys.argv) > 1 else 'probes')
out.mkdir(parents=True, exist_ok=False)
tools = root/'tests/fixtures/review/M12-T5d/tools'
def run(command, log, cwd=root):
    with log.open('w') as stream:
        subprocess.run(list(map(str, command)), cwd=cwd, stdout=stream, stderr=subprocess.STDOUT, check=True)
base = out/'base'
base.mkdir()
run([sys.executable,tools/'gen.py',base/'Rv.ir.json'],base/'generate.log')
run([root/'bin/achates','check','--out','Rv.manifest.json','Rv.ir.json'],base/'check.log',base)
run([root/'bin/achates','lean','--manifest=Rv.manifest.json','--out=pkg','Rv.ir.json'],base/'lean.log',base)
for name,program,count,extra in [
    ('rows470','padr.py',300,['rv.Ctl#pad','both']),
    ('rows1749','padr.py',1579,['rv.Ctl#pad','both']),
    ('classes313','padc.py',300,[])]:
    run([sys.executable,tools/program,root,base/'Rv.ir.json',out/name,count,*extra],out/(name+'-generate.log'))
methods = ['rv.Ctl#rdK(I)I','rv.Ctl#rdT(I)I','rv.Ctl#absI(I)I','rv.Ctl#areaNew(I)I','rv.Ctl#k()I']
results = []
for name in ['base','rows470','rows1749','classes313']:
    case = out/name
    pkg = case/'five'
    run([sys.executable,tools/'mini.py',case/'pkg',pkg,*methods],case/'mini.log')
    run([sys.executable,root/'docs/notes/m12-t5d-round2/instrument.py',pkg],case/'instrument.log')
    a = resource.getrusage(resource.RUSAGE_CHILDREN)
    start = time.monotonic()
    log = case/'five.log'
    with log.open('w') as stream:
        completed = subprocess.run([str(root/'scripts/lake.sh'),'-C',str(pkg),'build','Tv'],stdout=stream,stderr=subprocess.STDOUT)
    b = resource.getrusage(resource.RUSAGE_CHILDREN)
    text = log.read_text()
    ids = json.loads((pkg/'tv-timer-methods.json').read_text())
    costs = {int(i):float(t) for i,t in re.findall(r'tv-cost: (\d+) ([0-9.eE+-]+)',text)}
    standard = text.count('depends on axioms: [propext, Classical.choice, Quot.sound]')
    row = dict(case=name,exit=completed.returncode,wall_seconds=time.monotonic()-start,
        cpu_seconds=b.ru_utime+b.ru_stime-a.ru_utime-a.ru_stime,standard_axiom_closures=standard,
        theorem_seconds=sum(costs.values()),methods=[dict(method=json.loads(mid),seconds=costs.get(i)) for i,mid in enumerate(ids)])
    row['passed'] = completed.returncode == 0 and standard == 5 and len(costs) == 5 and 'error:' not in text
    results.append(row)
    (out/'summary.json').write_text(json.dumps(results,indent=2)+'\n')
    print(json.dumps(row),flush=True)
if not all(r['passed'] for r in results):
    sys.exit(1)
