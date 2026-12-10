import re,json,sys,copy
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from irlib import spec_examples
span=re.compile(r"`([a-z0-9-]+): (set|delete|insert) (/[^ `]*)(?: ([^`]*))?`")
lines=open('docs/ir-spec.md',encoding='utf-8').read().split('\n')
ex={n:json.loads(t) for n,t in spec_examples().items()}
sec='';inS=False;per={};bad=0;n=0
def apply(doc,op,ptr,val):
    d=copy.deepcopy(doc)
    toks=ptr[1:].split('/')
    par=d
    for t in toks[:-1]:
        t=t.replace('~1','/').replace('~0','~')
        par=par[int(t)] if isinstance(par,list) else par[t]
    last=toks[-1].replace('~1','/').replace('~0','~')
    v=json.loads(val) if val is not None else None
    if op=='set':
        if isinstance(par,list): par[int(last)]=v
        else: par[last]=v
    elif op=='delete':
        if isinstance(par,list): del par[int(last)]
        else: del par[last]
    else: par.insert(int(last),v)
    return d
res=[]
for l in lines:
    if l.startswith('## '):
        inS=l.startswith('## 10c.'); 
    if not inS or not l.startswith('| `V-'): continue
    cells=l.split(' | ')
    rule=cells[0][2:].replace('`','')
    for m in span.finditer(cells[-1]):
        n+=1
        name,op,ptr,val=m.groups()
        try:
            d=apply(ex[name],op,ptr,val); res.append((rule,name,op,ptr,d))
        except Exception as e:
            bad+=1; print('FAIL',rule,name,op,ptr,e)
print(n,'patches',bad,'fail to apply')
import mini
for rule,name,op,ptr,d in res:
    if name.startswith('m4-'):
        try: errs=[e[:60] for e in mini.check_doc(d)][:3]
        except Exception as e: errs=['(the scratch checker cannot read the patched document: %s)'%type(e).__name__]
        print(rule,name,op,ptr[:50],'->',errs)
