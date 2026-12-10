import json, sys
def ex(e):
    k = e['k']
    if k == 'load':
        p = e['place']
        if p['k'] == 'local': return p['name']
        if p['k'] == 'elem': return f"{p['array']['name']}[{ex(p['index'])}]"
        if p['k'] == 'field': return f"{p['base']['name']}.{p['name']}"
    if k == 'const': return str(e['value'])
    if k == 'alen': return f"alen({e['array']['name']})"
    if k == 'binop': return f"({ex(e['left'])} {e['op']} {ex(e['right'])})"
    if k == 'call': return f"call {e['target'].split('#')[1].split('(')[0]}({', '.join(ex(a) for a in e['args'])})"
    if k == 'newarray': return f"newarray {e.get('type','')}"
    if k == 'new': return f"new {e['class']}"
    if k == 'conv': return f"{e['op']}({ex(e['arg'])})"
    return k
def cond(c):
    if c['k'] == 'nullcmp': return f"{c['op']} {ex(c['arg'])}"
    return f"{ex(c['left'])} {c['op']} {ex(c['right'])}"
def st(ss, ind, out):
    for s in ss:
        k = s['k']; p = '  ' * ind
        if k == 'assign': out.append(f"{p}{s['local']} := {ex(s['value'])}")
        elif k == 'store': out.append(f"{p}store {ex({'k':'load','place':s['place']})} := {ex(s['value'])}")
        elif k == 'check.nonnull': out.append(f"{p}check.nonnull {s['place']['name']}")
        elif k == 'check.index': out.append(f"{p}check.index {s['array']['name']} {ex(s['index'])}")
        elif k == 'return': out.append(f"{p}return {ex(s['value']) if 'value' in s else ''}")
        elif k == 'call': out.append(f"{p}{ex(s)}")
        elif k == 'if':
            out.append(f"{p}if ({cond(s['cond'])})"); st(s['then'], ind+1, out); out.append(f"{p}else"); st(s['else'], ind+1, out)
        elif k in ('loop','block'): out.append(f"{p}{k} {s['id']}"); st(s['body'], ind+1, out)
        elif k in ('break','continue'): out.append(f"{p}{k} {s['target']}")
        else: out.append(f"{p}{k}")
ir = json.load(open(sys.argv[1])); man = json.load(open(sys.argv[2]))
by = {m['id']: m for m in man['methods']}
for m in ir['methods']:
    e = by[m['id']]
    r = ','.join(x['code'] for x in e.get('reasons', []))
    print(f"== {m['id'].split('#')[1]}  {e['status']} {r}")
    if 'body' in m:
        out = []; st(m['body'], 1, out); print('\n'.join(out))
