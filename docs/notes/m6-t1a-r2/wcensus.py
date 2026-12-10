"""Census for F1's write rule: every REJECTED, lifted method on record with a store that today's section 5 makes no write
(a store of const null or of a local into a field or a row on a line with NULLABLE_FIELD, NULL_ELEMENTS or ALIAS_STORE), and whether a
reference local that could hold a path through the stored slot is used after it (candidates for a new AMBIGUOUS_PATH)."""
import json, os, sys, collections
root = os.path.join(sys.argv[1], 'tests/fixtures/expected')
def walk(body, acc, loopdepth, path):
    for i, s in enumerate(body):
        acc.append((s, loopdepth, path + (i,)))
        ld = loopdepth + (1 if s['k'] == 'loop' else 0)
        for k in ('then', 'else', 'body', 'default'):
            if k in s and isinstance(s[k], list): walk(s[k], acc, ld, path + (i, k))
        for j, c in enumerate(s.get('cases', [])): walk(c['body'], acc, ld, path + (i, 'case', j))
    return acc
def allst(m):
    acc = walk(m.get('body', []), [], 0, ('body',))
    for o in m.get('outlines', []) or []: walk(o['body'], acc, 0, ('outline', o['id']))
    return acc
def locals_in(x, acc):
    if isinstance(x, dict):
        if x.get('k') == 'local' and 'name' in x: acc.add(x['name'])
        for v in x.values(): locals_in(v, acc)
    elif isinstance(x, list):
        for v in x: locals_in(v, acc)
    return acc
def place_key(p):
    if p["k"] == "field": return ("field", p["name"])
    if p["k"] == "elem": return ("elem",)
    return None
def place_key_exact(p):
    if p['k'] == 'field': return ('field', p['base']['name'], p['name'])
    if p['k'] == 'elem': return ('elem', p['array']['name'], json.dumps(p['index'], sort_keys=True))
    return None
docs = []
for comp in sorted(os.listdir(root + '/manifest')):
    for dp, dn, fn in os.walk(f'{root}/manifest/{comp}'):
        for f in sorted(fn):
            mp = os.path.join(dp, f); rel = os.path.relpath(mp, f'{root}/manifest/{comp}').replace('.manifest.json', '')
            ip = f'{root}/ir/{comp}/{rel}.ir.json'
            if not os.path.exists(ip): continue
            docs.append((comp, rel, json.load(open(mp)), json.load(open(ip))))
refused_store = []; cand = []
for comp, rel, man, ir in docs:
    ms = {m['id']: m for m in ir['methods']}
    for e in man['methods']:
        if e['status'] != 'REJECTED': continue
        m = ms.get(e['id'])
        if m is None or 'body' not in m: continue
        rs = e.get('reasons', [])
        lines = {r.get('line') for r in rs if r['code'] in ('NULLABLE_FIELD', 'NULL_ELEMENTS', 'ALIAS_STORE')}
        st = allst(m)
        refs = {p['name'] for p in m['params'] if p['type'].startswith(('[', 'L'))} | {l['name'] for l in m.get('locals', []) if l['type'].startswith(('[', 'L'))}
        for idx, (s, ld, path) in enumerate(st):
            if s['k'] != 'store' or s.get('line') not in lines: continue
            v = s['value']
            if not (v.get('k') == 'const' and v.get('value') is None) and not (v.get('k') == 'load' and v['place']['k'] == 'local' and v['place']['name'] in refs): continue
            key = place_key(s['place'])
            refused_store.append((comp, rel, e['id'], s.get('line'), key))
            # locals that read through the same slot (a heap read of the same base and field or index), and their copies
            through = set()
            for (s2, _, _) in st:
                if s2['k'] == 'assign' and s2['value'].get('k') == 'load' and s2['value']['place']['k'] in ('field', 'elem') and place_key(s2['value']['place']) == key and s2['local'] in refs:
                    through.add(s2['local'])
            # a local moved into the same slot is bound to it after the move
            for (s2, _, _) in st:
                if s2 is not s and s2['k'] == 'store' and place_key(s2['place']) == key and s2['value'].get('k') == 'load' and s2['value']['place']['k'] == 'local' and s2['value']['place']['name'] in refs:
                    through.add(s2['value']['place']['name'])
            changed = True
            while changed:
                changed = False
                for (s2, _, _) in st:
                    if s2['k'] == 'assign' and s2['value'].get('k') == 'load' and s2['value']['place']['k'] == 'local' and s2['value']['place']['name'] in through and s2['local'] not in through:
                        through.add(s2['local']); changed = True
                    # a row or field read below such a local goes through the slot too
                    if s2['k'] == 'assign' and s2['value'].get('k') == 'load' and s2['value']['place']['k'] in ('field', 'elem'):
                        b = s2['value']['place'].get('base', s2['value']['place'].get('array'))['name']
                        if b in through and s2['local'] in refs and s2['local'] not in through: through.add(s2['local']); changed = True
            later = st[idx + 1:] if ld == 0 else st  # in a loop, any statement can follow
            used = sorted({n for (s2, _, _) in later for n in locals_in({k: v2 for k, v2 in s2.items() if k not in ('then', 'else', 'body', 'default', 'cases')}, set()) if n in through})
            if used: cand.append((comp, rel, e['id'], s.get('line'), key, used, sorted({r['code'] for r in rs})))
print(f"refused stores of null or a local (rejected, lifted methods): {len(refused_store)} in {len({(c, i) for c, r, i, l, k in refused_store})} (method, compiler) rows")
print(f"candidates for a new AMBIGUOUS_PATH (a local reading through the slot used after the store): {len(cand)}")
for c in cand: print('  ', *c)

# Callers: a refused store whose base is a parameter (or a local read from one) adds a shape to W(m); a caller's reasons can change
# only at a call of m: ALIAS_ARGS (another reference argument in the call) or AMBIGUOUS_PATH (a local read through the argument used
# after the call).
grow = set()
for comp, rel, man, ir in docs:
    ms = {m['id']: m for m in ir['methods']}
    for (c, r, mid, line, key) in refused_store:
        if c != comp or r != rel: continue
        m = ms[mid]
        params = {p['name'] for p in m['params']}
        st = allst(m)
        derived = set(params)
        for (s2, _, _) in st:
            if s2['k'] == 'assign' and s2['value'].get('k') == 'load':
                pl = s2['value']['place']
                b = pl.get('name') if pl['k'] == 'local' else (pl.get('base') or pl.get('array') or {}).get('name')
                if b in derived: derived.add(s2['local'])
        for (s2, _, _) in st:
            if s2['k'] == 'store' and s2.get('line') == line:
                pl = s2['place']; b = (pl.get('base') or pl.get('array'))['name']
                if b in derived: grow.add((comp, rel, mid))
print(f"methods whose W would grow (a refused store into a parameter-rooted slot): {len(grow)}")
callers = []
for comp, rel, man, ir in docs:
    status = {e['id']: e for e in man['methods']}
    for m in ir['methods']:
        if 'body' not in m: continue
        st = allst(m)
        for idx, (s, ld, p) in enumerate(st):
            call = s if s['k'] == 'call' else (s['value'] if s['k'] == 'assign' and s['value'].get('k') == 'call' else None)
            if call is None or (comp, rel, call['target']) not in grow: continue
            refargs = [a['place']['name'] for a in call['args'] if a.get('k') == 'load' and a['place']['k'] == 'local']
            later = st[idx + 1:] if ld == 0 else st
            reads_after = sorted({s2['local'] for (s2, _, _) in later if s2['k'] == 'assign' and s2['value'].get('k') == 'load' and s2['value']['place']['k'] in ('field', 'elem')})
            through = sorted({s2['local'] for (s2, _, _) in st[:idx] if s2['k'] == 'assign' and s2['value'].get('k') == 'load' and s2['value']['place']['k'] in ('field', 'elem') and (s2['value']['place'].get('base') or s2['value']['place'].get('array'))['name'] in refargs})
            usedafter = sorted({n for n in through for (s2, _, _) in later if n in locals_in({k: v for k, v in s2.items() if k not in ('then', 'else', 'body', 'default', 'cases')}, set())})
            callers.append((comp, rel, m['id'], status[m['id']]['status'], call['target'], len(refargs), usedafter))
print(f"calls of such methods: {len(callers)}")
for c in callers: print('  ', *c)
