"""Summarize exact method and package costs; retain all raw deltas, no tolerance."""
import hashlib, json, pathlib, statistics, sys
paths=list(map(pathlib.Path,sys.argv[1:])); path=paths[-1]
unique={}
for raw in paths:
 for r in json.loads(raw.read_text()): unique[(r['mode'],r['package'],r['selection'],r['version'],r['rep'])]=r
rows=list(unique.values()); failures=[]
old={(r['package'],m):t for r in json.load(open('build/m12-t5a/all/records.json')) for m,t in r['costs']}
packages={}; methods={}
for r in rows:
 key=r['package']; version=r['version']; mode=r['mode']
 if r['exit'] or any(t is None for _,t in r['costs']):
  failures.append(r);continue
 if mode=='package':
  p=packages.setdefault(key,{}).setdefault(version,[])
  p.append(dict(rep=r['rep'],theorems=len(r['costs']),sum=sum(t for _,t in r['costs']),common_sum=sum(t for m,t in r['costs'] if (key,m) in old),first=r['costs'][0],wall=r['wall'],cpu=r['cpu'],load=r['load']))
 for m,t in r['costs']:
  slot=methods.setdefault((key,m),dict(package=key,method=m,historical102=old.get((key,m))))
  slot.setdefault('costs',{}).setdefault(mode,{}).setdefault(version,[]).append(t)
# Common sums compare the same final-source ids, excluding removed helpers.
for key,versions in packages.items():
 inventories={v:{m for r in rows if r['mode']=='package' and r['package']==key and r['version']==v and not r['exit'] for m,t in r['costs']} for v in versions}
 common=set.intersection(*inventories.values())
 for version,samples in versions.items():
  for sample in samples:
   r=next(r for r in rows if r['mode']=='package' and r['package']==key and r['version']==version and r['rep']==sample['rep'])
   sample['common_methods']=len(common)
   sample['common_sum']=sum(t for m,t in r['costs'] if m in common)
result=dict(raw=[dict(path=str(raw),bytes=raw.stat().st_size,sha256=hashlib.sha256(raw.read_bytes()).hexdigest()) for raw in paths],failures=failures,packages=packages,methods=list(methods.values()))
output=path.with_name(path.stem+'-summary.json');output.write_text(json.dumps(result,indent=2)+'\n')
for k,versions in packages.items():
 print(k, {v:[round(s['sum'],6) for s in ss] for v,ss in versions.items()})
for m in methods.values():
 if 'single' in m['costs']: print(m['package'],m['method'],m['costs'])
