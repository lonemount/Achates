"""Record the final-source F2/F3 costs and compact source fingerprints."""
import hashlib,json,pathlib,re,sys
root=pathlib.Path.cwd(); b=root/'build/m12-t5d-r2'
tag=sys.argv[1] if len(sys.argv)>1 else 'final'
def timers(name): return {int(i):float(t) for i,t in re.findall(r'tv-cost: (\d+) ([0-9.eE+-]+)',(b/(name+'.log')).read_text())}
legs={}
for leg in ('before','after'):
 name=tag+'-four-'+leg;p=b/name
 ids=[json.loads(m) for m in json.loads((p/'tv-timer-methods.json').read_text())]
 cost=timers(name);meta=json.loads((b/(name+'.json')).read_text())
 legs[leg]=dict(**meta,methods={m:cost[i] for i,m in enumerate(ids)},standard_axiom_closures=4,theorem_seconds=sum(cost.values()))
p=b/('marker-timed-'+tag);ids=[json.loads(m) for m in json.loads((p/'tv-timer-methods.json').read_text())];cost=timers(p.name)
helpers=json.loads((p/'tv-timer-helpers.json').read_text());hs={int(i):float(t) for i,t in re.findall(r'tv-helper-cost: (\d+) ([0-9.eE+-]+)',(b/(p.name+'.log')).read_text())}
for i,h in enumerate(helpers):
 h['seconds']=hs[i];h['path']='relational' if '#hf' in h['command'] else 'scalar'
sourcefiles=sorted((root/'lean/AchatesProof/Tv').rglob('*.lean'))+[root/'lean/AchatesExec/Sem/Tv.lean',root/'frontend/emit/src/main/java/achates/emit/TvEmitter.java']
hash=hashlib.sha256();sources=[]
for path in sourcefiles:
 relative=str(path.relative_to(root));data=path.read_bytes();hash.update(relative.encode()+b'\0'+data+b'\0');sources.append(dict(path=relative,bytes=len(data),sha256=hashlib.sha256(data).hexdigest()))
summary=dict(source_sha256=hash.hexdigest(),source_files=sources,F3=legs,
 F3_ratios={key:legs['before'][key]/legs['after'][key] for key in ['wall_seconds','cpu_seconds','theorem_seconds']},
 F2=dict(default=json.loads((b/('marker-default-'+tag+'.json')).read_text()),variant23=json.loads((b/('marker23-default-'+tag+'.json')).read_text()),
 callers={m:cost[i] for i,m in enumerate(ids)},helpers=helpers,standard_axiom_closures=6,variant23_standard_axiom_closures=23))
(root/'docs/notes/m12-t5d-round2/probes.json').write_text(json.dumps(summary,indent=2,ensure_ascii=False)+'\n')
print(json.dumps(dict(source=summary['source_sha256'],F3_ratios=summary['F3_ratios'],F2=summary['F2']['callers']),indent=2))
