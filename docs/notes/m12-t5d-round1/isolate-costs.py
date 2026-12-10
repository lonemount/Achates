"""Paired sequential checkpoint-102/current package and single-theorem costs.
Run on lane S1 after extracting `git archive a3271b97c lean` under
build/m12-t5d-r1/isolation/source102 and building its AchatesProof through
scripts/lake.sh. No tracked model, theorem, option or limit is changed.
"""
import subprocess
subprocess.run(['scripts/lake.sh', '--check'], check=True)
import argparse, hashlib, json, pathlib, re, resource, shutil, sys, time
ROOT = pathlib.Path.cwd()
OUT = ROOT/'build/m12-t5d-r1/isolation'
OLD = 'a3271b97c'
TIMER = re.search("TIMER = '''(.*?)'''", (ROOT/'docs/notes/m12-t5a/check-stage.py').read_text(), re.S)[1]
PACKAGES = [f'{c}/{lang}/spec/NamesOverloadClass' for c,lang in [('ecj','java'),('javac','java'),('kotlinc','kotlin')]] + ['javac/review/M2-T3b/Long','kotlinc/kotlin/tricky/KtDefaultArgs']
TARGETS = ['#callAll(', '#inLoop(', 'tricky.Box#<init>()V', '#useFill(', '#useWide(', '#useOffsetOne(', '#useScale(']
BASE = ROOT/'tests/fixtures/expected/lean'
def source(version,key,name):
 p = f'tests/fixtures/expected/lean/{key}/{name}.lean'
 return subprocess.check_output(['git','show',f'{OLD}:{p}'],text=True) if version=='102' else (ROOT/p).read_text()
def instrument(text,selected):
 text = text.replace('import AchatesProof\n','import AchatesProof\nimport TvTimer\n',1)
 text = text.replace('-- Translation validation,','set_option Elab.async false\n\n-- Translation validation,',1)
 result=[]; methods=[]; method=None; skip=False
 for line in text.splitlines():
  if line.startswith('-- tv-method: '):
   method=json.loads(line.removeprefix('-- tv-method: ')); skip=False
  if line.startswith('theorem '):
   skip=selected is not None and method!=selected
   if not skip:
    result.append(f'tv_cost {len(methods)} in');methods.append(method)
  if not skip: result.append(line)
 return '\n'.join(result)+'\n', methods
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('mode',choices=['paired','package','single'])
parser.add_argument('--label')
parser.add_argument('--version',action='append',choices=['102','current'])
parser.add_argument('--package',action='append')
parser.add_argument('--method',help='select a method substring for a diagnostic')
parser.add_argument('--once',action='store_true',help='one diagnostic observation rather than the paired two')
args=parser.parse_args()
records=[]
label=args.label or args.mode
modes=['package','single'] if args.mode=='paired' else [args.mode]
if label=='single' and (OUT/'paired-records.json').is_file():
 records=[r for r in json.loads((OUT/'paired-records.json').read_text()) if r['mode']=='single']
for mode in modes:
 for key in PACKAGES:
  if args.package and key not in args.package: continue
  full=source('current',key,'Tv')
  ids=[json.loads(m) for m in re.findall(r'^-- tv-method: (.*)$',full,re.M)]
  targets=[m for m in ids if any(t in m for t in TARGETS)]
  if args.method: targets=[m for m in targets if args.method in m]
  selections=[None] if mode=='package' else targets
  for selection in selections:
   for rep in range(1 if args.once else 2):
    for version in (args.version or (['102','current'] if rep==0 else ['current','102'])):
     if any(r['mode']==mode and r['package']==key and r['selection']==selection and r['version']==version and r['rep']==rep for r in records): continue
     pkg=OUT/'packages'/version/key
     pkg.mkdir(parents=True,exist_ok=True)
     library=OUT/'source102/lean' if version=='102' else ROOT/'lean'
     for name in ['Types','Consts','Funs','Ir']:
      (pkg/f'{name}.lean').write_text(source(version,key,name))
     shutil.copyfile(ROOT/'lean/lean-toolchain',pkg/'lean-toolchain')
     (pkg/'TvTimer.lean').write_text(TIMER)
     (pkg/'lakefile.toml').write_text(f'name = "tvstage"\nleanOptions = {{ autoImplicit = false }}\n[[require]]\nname = "Achates"\npath = "{library}"\n[[lean_lib]]\nname = "Stage"\nroots = ["Types", "Consts", "Funs", "Ir", "TvTimer", "Tv"]\n')
     text,methods=instrument(source(version,key,'Tv'),selection)
     (pkg/'Tv.lean').write_text(text+f'\n-- isolated run {mode} {rep}\n')
     token='all' if selection is None else hashlib.sha256(selection.encode()).hexdigest()[:12]
     log=OUT/f'{label}-{mode}-{version}-{key.replace("/","_")}-{token}-{rep}.log'
     start=time.monotonic(); usage=resource.getrusage(resource.RUSAGE_CHILDREN); load=(pathlib.Path("/proc/loadavg").read_text().strip())
     with log.open('w') as f:
      run=subprocess.run([str(ROOT/'scripts/lake.sh'),'-C',str(pkg),'build','Tv'],stdout=f,stderr=subprocess.STDOUT)
     output=log.read_text(); times={int(i):float(t) for i,t in re.findall(r'tv-cost: (\d+) ([0-9.eE+-]+)',output)}
     record=dict(mode=mode,package=key,selection=selection,version=version,rep=rep,exit=run.returncode,wall=time.monotonic()-start,cpu=(resource.getrusage(resource.RUSAGE_CHILDREN).ru_utime+resource.getrusage(resource.RUSAGE_CHILDREN).ru_stime-usage.ru_utime-usage.ru_stime),load=load,costs=[[m,times.get(i)] for i,m in enumerate(methods)],log=str(log.relative_to(ROOT)),bytes=log.stat().st_size,sha256=hashlib.sha256(log.read_bytes()).hexdigest())
     records.append(record)
     (OUT/f'{label}-records.json').write_text(json.dumps(records,indent=2)+'\n')
     print(json.dumps({k:record[k] for k in ['mode','package','selection','version','rep','exit','wall']}),flush=True)
     if (run.returncode or len(times)!=len(methods)) and mode=='package': raise SystemExit(f'failed/incomplete: {log}')
