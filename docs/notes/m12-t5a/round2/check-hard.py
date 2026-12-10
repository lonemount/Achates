#!/usr/bin/env python3
"""The fixed 59 round-1 failures, with unchanged signatures and proof limits."""
from pathlib import Path
import json,re,subprocess,time,sys,shutil
root=Path(__file__).resolve().parents[4]
out=root/'build/m12-t5a/round2/hard'
subprocess.run([str(root/'scripts/lake.sh'),'--check'],check=True)
subprocess.run([str(root/'scripts/lake.sh'),'build','AchatesProof'],check=True)
groups={}
for x in json.loads((root/'docs/notes/m12-t5a/full-before-narrow.json').read_text())['failures']:
 groups.setdefault(x['package'],[]).append(json.loads(x['method']))
records=[]
for key,methods in groups.items():
 if sys.argv[1:] and key not in sys.argv[1:]:continue
 package=out/key
 package.mkdir(parents=True,exist_ok=True)
 gold=root/'tests/fixtures/expected/lean'/key
 for module in ('Types','Consts','Funs','Ir'):
  shutil.copyfile(gold/(module+'.lean'),package/(module+'.lean'))
 shutil.copyfile(root/'lean/lean-toolchain',package/'lean-toolchain')
 (package/'lakefile.toml').write_text(f'name = "tvbodies"\nleanOptions = {{ autoImplicit = false }}\n[[require]]\nname = "Achates"\npath = "{root}/lean"\n[[lean_lib]]\nname = "Bodies"\nroots = ["Types", "Consts", "Funs", "Ir", "TvFull"]\n')
 old=subprocess.check_output(['git','-C',str(root),'show',f'04374f53f:tests/fixtures/expected/lean/{key}/Tv.lean'],text=True)
 lines=[]
 for line in old.splitlines():
  if not line.startswith('theorem '):continue
  mid=re.search(r'Sem\.tv .*? "([^"]+)"',line)[1]
  if mid in methods:lines += [f'tv_cost {json.dumps(mid)} in',line,'  achates_tv']
 assert len(lines)==3*len(methods),(key,len(lines),len(methods))
 (package/'TvFull.lean').write_text('import AchatesProof.Tv.Tactic\nimport Ir\nimport Funs\nimport Lean\nopen Lean Elab Command\nelab "tv_cost " id:str " in " body:command : command => do\n  let start ← IO.monoNanosNow\n  elabCommand body\n  let finish ← IO.monoNanosNow\n  logInfo m!"tv-cost: {id.getString} {(finish-start).toFloat / 1000000000.0}"\nset_option Elab.async false\n'+'\n'.join(lines)+'\n')
 config=package/'lakefile.toml'
 text=config.read_text()
 if '"TvFull"' not in text:config.write_text(text.replace('"TvBodies"','"TvBodies", "TvFull"'))
 log=package/'full.log';start=time.monotonic()
 with log.open('w') as f:cp=subprocess.run([str(root/'scripts/lake.sh'),'-C',str(package),'build','TvFull'],stdout=f,stderr=subprocess.STDOUT)
 text=log.read_text();costs=[(a,float(b)) for a,b in re.findall(r'tv-cost: (\S+) ([0-9.]+)',text)]
 errors=[s for s in text.splitlines() if s.startswith(('error:','warning:'))]
 records.append(dict(package=key,methods=methods,ok=cp.returncode==0,costs=costs,errors=errors,wall=time.monotonic()-start,log=str(log.relative_to(root))))
 (out/'full-records.json').write_text(json.dumps(records,indent=2)+'\n')
 print(f'{"ok" if cp.returncode==0 else "FAIL"} {key}: {len(costs)}/{len(methods)} methods, {time.monotonic()-start:.3f}s',flush=True)
print(f'result: {sum(r["ok"] for r in records)}/{len(records)} packages; {sum(len(r["costs"]) for r in records)} methods',flush=True)
if not records: raise SystemExit('no packages selected')
raise SystemExit(any(not r['ok'] or r['errors'] or len(r['costs'])!=len(r['methods']) for r in records))
