import json, os, sys, collections
root = 'tests/fixtures/expected'
out = collections.defaultdict(list)
def stmts(body, acc):
    for s in body:
        acc.append(s)
        for k in ('then','else','body','default'):
            if k in s and isinstance(s[k], list): stmts(s[k], acc)
        for c in s.get('cases', []): stmts(c['body'], acc)
    return acc
def kinds_at(meth, line):
    acc = stmts(meth.get('body', []), [])
    for o in meth.get('outlines', []) or []: stmts(o['body'], acc)
    ks = []
    for s in acc:
        if s.get('line') == line:
            k = s['k']
            if k == 'if' and s['cond']['k'] == 'nullcmp': k = 'if-nullcmp'
            elif k == 'assign':
                v = s['value']; k = 'assign:' + v['k'] + (':' + v['place']['k'] if v['k']=='load' else '')
            elif k == 'store': k = 'store:' + s['place']['k'] + ':' + s['value']['k']
            ks.append(k)
    return ks
for comp in sorted(os.listdir(root + '/manifest')):
    for dp, dn, fn in os.walk(f'{root}/manifest/{comp}'):
        for f in fn:
            mp = os.path.join(dp, f)
            rel = os.path.relpath(mp, f'{root}/manifest/{comp}').replace('.manifest.json', '')
            ip = f'{root}/ir/{comp}/{rel}.ir.json'
            if not os.path.exists(ip): continue
            man = json.load(open(mp)); ir = json.load(open(ip))
            ms = {m['id']: m for m in ir['methods']}
            for e in man['methods']:
                if e['status'] != 'REJECTED': continue
                rs = e.get('reasons', [])
                if not any(r['code'] == 'NULL_ELEMENTS' for r in rs): continue
                m = ms.get(e['id'])
                if m is None or 'body' not in m: continue  # refused by the lifter
                codes = sorted({r['code'] for r in rs})
                ne = [kinds_at(m, r.get('line')) for r in rs if r['code'] == 'NULL_ELEMENTS']
                out[comp].append((rel, e['id'].split('#')[1], codes, ne))
for comp, rows in out.items():
    for r in rows: print(comp, *r)
