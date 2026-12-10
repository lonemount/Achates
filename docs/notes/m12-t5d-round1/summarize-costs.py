"""Summarize tv-build's unchanged listing plus checkpoint 102's tv_cost records.
Usage: python3 .../summarize-costs.py <packages> <reports> <output dir> <baseline records.json>
Raw per-method evidence stays under build/; only summaries/hashes belong in git.
"""
import hashlib,json,pathlib,re,statistics,sys
packages,reports,out,baseline=map(pathlib.Path,sys.argv[1:]);out.mkdir(parents=True,exist_ok=True)
def literal(text):
 if len(text)<2 or text[0]!='"' or text[-1]!='"':raise ValueError('expected emitted Lean string')
 result='';i=1
 while i<len(text)-1:
  ch=text[i];i+=1
  if ch!='\\':result+=ch;continue
  esc=text[i];i+=1
  if esc in ['"','\\']:result+=esc
  elif esc=='x':result+=chr(int(text[i:i+2],16));i+=2
  else:raise ValueError('unknown emitted Lean escape')
 return result
old={(r['package'],m):s for r in json.loads(baseline.read_text()) for m,s in r['costs']}
rows=[];failures=[];counts={'packages':0,'accepted':0,'theorems':0,'memoized':0}
for result in sorted(reports.glob('*.result')):
 verdicts=result.read_text().splitlines();first=verdicts[0].split('\t')
 if first[0]!='ok':failures.append(first);continue
 _,unit,accepted,theorems=first;counts['packages']+=1;counts['accepted']+=int(accepted);counts['theorems']+=int(theorems)
 counts['memoized']+=any(l.startswith('memoized\t') for l in verdicts)
 pkg=packages/unit
 ids=[literal(s) for s in json.loads((pkg/'tv-timer-methods.json').read_text())]
 if len(ids)!=int(theorems):raise ValueError(f'{unit}: timer/listing theorem count differs')
 times={int(i):float(s) for i,s in re.findall(r'tv-cost: (\d+) ([0-9.eE+-]+)',result.with_suffix('.log').read_text())}
 if set(times)!=set(range(len(ids))):raise ValueError(f'{unit}: incomplete timer records')
 kinds={};current=None
 for line in (pkg/'Tv.unmeasured.txt').read_text().splitlines():
  if line.startswith('-- tv-method: '):current=literal(line.removeprefix('-- tv-method: '))
  elif line.startswith('-- tv-kinds: '):kinds[current]=line.removeprefix('-- tv-kinds: ').split(',')
 for i,method in enumerate(ids):rows.append(dict(package=unit,method=method,seconds=times[i],baseline=old.get((unit,method)),kinds=kinds[method]))
def stats(items):
 if not items:return {'methods':0}
 slow=max(items,key=lambda r:r['seconds'])
 return dict(methods=len(items),sum=sum(r['seconds'] for r in items),median=statistics.median(r['seconds'] for r in items),slowest=slow['seconds'],slowest_package=slow['package'],slowest_method=slow['method'])
common=[r for r in rows if r['baseline'] is not None]
regressed=sorted((r for r in common if r['seconds']>r['baseline']),key=lambda r:r['seconds']-r['baseline'],reverse=True)
groups={'static reads':{'place.static'},'JDK rows':{'call.jdk'},'CHA dispatch':{'call.cha'},'nullable boundaries':{'flag.nullable'},'unsigned boundaries':{'flag.unsigned'},'marker parameters':{'call.marker'},'closed trees':{'sealed','expr.test','narrow'}}
summary=dict(counts=counts,failures=failures,all=stats(rows),common=stats(common),baseline_common=stats([{**r,'seconds':r['baseline']} for r in common]),added=len(rows)-len(common),removed=len(old)-len(common),raw_slower=len(regressed),largest_raw_increases=regressed[:20],groups={name:stats([r for r in rows if set(r['kinds'])&ks]) for name,ks in groups.items()})
(out/'methods.json').write_text(json.dumps(rows,ensure_ascii=False)+'\n')
(out/'raw-increases.json').write_text(json.dumps(regressed,ensure_ascii=False)+'\n')
(out/'methods.tsv').write_text('package\tmethod\tseconds\tbaseline\tkinds\n'+''.join(f"{r['package']}\t{r['method']}\t{r['seconds']:.6f}\t{r['baseline']}\t{','.join(r['kinds'])}\n" for r in rows))
summary['evidence']={p.name:dict(bytes=p.stat().st_size,sha256=hashlib.sha256(p.read_bytes()).hexdigest()) for p in [out/'methods.json',out/'methods.tsv',out/'raw-increases.json',baseline]}
(out/'summary.json').write_text(json.dumps(summary,indent=2,ensure_ascii=False)+'\n')
print(json.dumps({k:v for k,v in summary.items() if k not in ['groups','largest_raw_increases','evidence']},indent=2))
