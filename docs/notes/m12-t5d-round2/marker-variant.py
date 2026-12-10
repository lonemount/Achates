"""Reproduce round 2's 23-theorem variant from its six-caller document.
Usage: marker-variant.py <six-caller-ir> <output-ir>.
Adds use3/5/7, fill3/5/7, ten plain scalar callees and plainTen.
"""
import copy, json, pathlib, sys
source, output = map(pathlib.Path, sys.argv[1:])
doc = json.loads(source.read_text())
methods = {m['id'].split('#')[1].split('(')[0]:m for m in doc['methods']}
def load(n): return dict(k='load',place=dict(k='local',name=n))
def total(n):
    e = load('r0')
    for i in range(1,n): e = dict(k='binop',op='iadd',left=e,right=load('r'+str(i)))
    return e
for n in (3,5,7):
    for stem in ('use','fill'):
        m = copy.deepcopy(methods[stem+'Ten'])
        m['id'] = m['id'].replace(stem+'Ten',stem+str(n))
        m['body'] = m['body'][:n] + (m['body'][10:] if stem=='fill' else [dict(k='return',value=total(n))])
        if stem=='use': m['locals'] = m['locals'][:n]
        doc['methods'].append(m)
for i in range(10):
    m = copy.deepcopy(methods[f'hs{i}$default'])
    m['id'] = f'rv.M#ps{i}(I)I'
    m['params'] = m['params'][:1]
    doc['methods'].append(m)
m = copy.deepcopy(methods['useTen'])
m['id'] = 'rv.M#plainTen(I)I'
for statement in m['body'][:10]:
    target = statement['value']['target']
    statement['value']['target'] = target.replace('hs','ps').replace('$default','').replace('ILjava/lang/Object;','I')
doc['methods'].append(m)
doc['methods'].sort(key=lambda m:m['id'])
assert len(doc['methods']) == 43
output.parent.mkdir(parents=True,exist_ok=True)
output.write_text(json.dumps(doc,indent=1)+'\n')
