# round 2 of M3-T4b (docs/reviews/M3-T4b.md): compares the M3-T1c judge's product documents (no closure) with the committed IR goldens, and lists the judge's FAIL lines
import json,os,re,sys,glob,collections
import os; here=os.environ.get('R2_OUT','build/review-probes/r2')+'/o1c'
pairs=set(tuple(p) for p in json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'pairs.json'))))
def gdir(g): return g.replace('_','/',1)
tot=collections.Counter(); diffs=[]
for log in sorted(glob.glob(f'{here}/*/*.log')):
    comp=log.split('/')[-2]; group=os.path.basename(log)[:-4]
    for ln in open(log):
        if ln.startswith('FAIL'): print('JUDGE FAIL',comp,group,ln.strip()[:200])
    for f in sorted(glob.glob(f'{here}/{comp}/{group}/*.ir.json')):
        name=os.path.basename(f)[:-8]; key=gdir(group)+'/'+name
        gold=f'tests/fixtures/expected/ir/{comp}/{key}.ir.json'
        if not os.path.exists(gold): tot['no golden']+=1; continue
        new=(comp,key) in pairs
        a=open(f,'rb').read(); b=open(gold,'rb').read()
        if a==b: tot['same new' if new else 'same old']+=1; continue
        # closure records: in the golden but not in the judge's document
        try:
            ja=json.load(open(f)); jb=json.load(open(gold))
        except Exception as e: diffs.append((comp,key,'unparsable: '+str(e)[:80])); continue
        ida={m['id']:m for m in ja['methods']}; idb={m['id']:m for m in jb['methods']}
        extra=[i for i in idb if i not in ida]; missing=[i for i in ida if i not in idb]
        same_common=all(json.dumps(ida[i],sort_keys=True)==json.dumps(idb[i],sort_keys=True) for i in ida if i in idb)
        if not missing and same_common and extra:
            tot['closure records only']+=1; diffs.append((comp,key,'golden has closure records '+str(extra)))
        else:
            tot['DIFFER']+=1
            bad=[i for i in ida if i in idb and json.dumps(ida[i],sort_keys=True)!=json.dumps(idb[i],sort_keys=True)]
            diffs.append((comp,key,f'DIFFER missing={missing} extra={extra} changed={bad[:5]}'))
print(dict(tot))
for d in diffs: print(' ',*d)
