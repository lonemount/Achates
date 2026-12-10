# round 2 of M3-T4b (docs/reviews/M3-T4b.md): compares the M3-T3b judge's .own.txt lines with the committed manifest goldens; classifies the judge's problem lines
import json,os,re,sys,glob,collections
import os; here=os.environ.get('R2_OUT','build/review-probes/r2')+'/o3b'
pairs=set(tuple(p) for p in json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'pairs.json'))))
def gdir(g): return g.replace('_','/',1)
def lst(s): s=s.strip('[]'); return [x.strip() for x in s.split(',')] if s else []
tot=collections.Counter(); probs=collections.Counter(); out=[]
for log in sorted(glob.glob(f'{here}/*/*.log')):
    comp=log.split('/')[-2]; group=os.path.basename(log)[:-4]
    for ln in open(log):
        if ln.startswith('     ') and not ln.startswith('     note') and not ln.startswith('\tat '):
            s=ln.strip()
            if 'parameter types are not the kit' in s: k='kit: non-int types'
            elif 'the lifter refuses it' in s and 'the fixture expects REJECT' in s: k='judge: lifter refusal where the fixture expects REJECT'
            elif 'model crashed' in s or 'OutOfMemory' in s: k='kit: model crash'
            elif 'JVM differ' in s and re.search(r'JVM \[+[BSCJZ]@',s): k='kit: array result of a non-int type'
            elif 'JVM differ' in s and 'model [' in s and re.search(r'\(.*\[\[',s): k='kit: multi-dim result'
            else: k='OTHER'
            probs[k]+=1
            if k=='OTHER': out.append((comp,group,s[:300]))
    for f in sorted(glob.glob(f'{here}/{comp}/{group}/*.own.txt')):
        name=os.path.basename(f)[:-8]; key=gdir(group)+'/'+name
        gold=f'tests/fixtures/expected/manifest/{comp}/{key}.manifest.json'
        if not os.path.exists(gold): tot['no golden']+=1; continue
        new=(comp,key) in pairs
        man={m['id']:m for m in json.load(open(gold))['methods']}
        seen=set()
        for ln in open(f):
            ln=ln.rstrip('\n')
            if ln.startswith('DOCUMENT REFUSED'): tot['document refused']+=1; out.append((comp,key,ln)); break
            mid,rest=ln.split(' ',1); seen.add(mid)
            m=man.get(mid)
            if m is None: tot['method not in golden']+=1; out.append((comp,key,'not in golden: '+mid)); continue
            if rest.startswith('ACCEPT'):
                if m['status']!='ACCEPTED': tot['VERDICT DIFF']+=1; out.append((comp,key,mid+' judge ACCEPT golden '+m['status'])); continue
                if rest=='ACCEPT (prototype)': tot['accept (prototype)']+=1; continue
                d=dict(re.findall(r'(\w+)=(\[[^\]]*\]|\S+)',rest))
                g={'lean':m['lean'],'reads':str(m['reads']).replace("'",''),'writes':str(m['writes']).replace("'",''),'ret':m['returns']['kind'],
                   'callees':str(m['callees']).replace("'",''),'assumes':str(m['assumes']).replace("'",''),'hazards':str(m['hazards']).replace("'",'')}
                diff=[k for k in g if d.get(k)!=g[k]]
                if diff: tot['MEMBER DIFF']+=1; out.append((comp,key,mid+' members differ '+str([(k,d.get(k),g[k]) for k in diff])))
                else: tot['accept same' if new else 'accept same (old)']+=1
            else:
                verb,rs=rest.split(' ',1)
                if m['status']!='REJECTED': tot['VERDICT DIFF']+=1; out.append((comp,key,mid+' judge '+verb+' golden '+m['status'])); continue
                gr=sorted(q['code']+(':'+q['detail'] if 'detail' in q else '')+('@'+str(q['line']) if 'line' in q else '') for q in m['reasons'])
                jr=sorted(lst(rs))
                if verb=='REFUSED':
                    # the kit's lifter refused it: compare codes only (lines and at differ in the kit's rendering)
                    jc=sorted(set(x.split('#')[0].split(':')[0].split('@')[0] for x in jr)); gc=sorted(set(q['code'] for q in m['reasons']))
                    if jc==gc: tot['refused, same codes']+=1
                    else: tot['REFUSED CODES DIFF']+=1; out.append((comp,key,mid+' refused '+str(jr)+' golden '+str(gr)))
                elif jr==gr: tot['reject same' if new else 'reject same (old)']+=1
                else: tot['REASON DIFF']+=1; out.append((comp,key,mid+' judge '+str(jr)+' golden '+str(gr)))
        missing=[i for i in man if i not in seen]
        if missing: tot['golden methods the judge lacks']+=len(missing); out.append((comp,key,'judge lacks '+str(missing)))
print('lines',dict(tot)); print('problems',dict(probs))
for o in out: print(' ',*o)
