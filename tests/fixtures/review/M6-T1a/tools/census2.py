"""The census of KN4 (g) (plan/M6-tasks.md, "Task 1: the design"; r1 note section 3), run over the goldens of the checkout:
every REJECTED method that the lifter lifted and the checker refused with NULL_ELEMENTS, with (1) the architect's criterion (a
`nullcmp` or a `check.nonnull` on every line of a NULL_ELEMENTS reason) and (2) a sharper one (NULL_ELEMENTS its only code, a test
on every such line, and no store of `null` into a row and no `return null` on it), and the callers whose every reason is an
UNKNOWN_EXTERNAL that names a method of (2). census2.py <repo root>; prints the counts and the files (expected/census.txt)."""
import json, os, sys, collections
root = os.path.join(sys.argv[1], 'tests/fixtures/expected')
def stmts(body, acc):
    for s in body:
        acc.append(s)
        for k in ('then', 'else', 'body', 'default'):
            if k in s and isinstance(s[k], list): stmts(s[k], acc)
        for c in s.get('cases', []): stmts(c['body'], acc)
    return acc
def allst(m):
    acc = stmts(m.get('body', []), [])
    for o in m.get('outlines', []) or []: stmts(o['body'], acc)
    return acc
def isnull(e): return e.get('k') == 'const' and e.get('value') is None
def test(s): return (s['k'] == 'if' and s['cond']['k'] == 'nullcmp') or s['k'] == 'check.nonnull'
def nullrow(s): return (s['k'] == 'store' and s['place']['k'] == 'elem' and isnull(s['value'])) or (s['k'] == 'return' and 'value' in s and isnull(s['value']))
docs = []
for comp in sorted(os.listdir(root + '/manifest')):
    for dp, dn, fn in os.walk(f'{root}/manifest/{comp}'):
        for f in sorted(fn):
            mp = os.path.join(dp, f); rel = os.path.relpath(mp, f'{root}/manifest/{comp}').replace('.manifest.json', '')
            ip = f'{root}/ir/{comp}/{rel}.ir.json'
            if not os.path.exists(ip): continue
            docs.append((comp, rel, json.load(open(mp)), {m['id']: m for m in json.load(open(ip))['methods']}))
rows = 0; loose = 0; strict = set(); lf = collections.Counter(); sf = collections.Counter()
for comp, rel, man, ms in docs:
    for e in man['methods']:
        if e['status'] != 'REJECTED': continue
        rs = e.get('reasons', []); codes = {r['code'] for r in rs}
        m = ms.get(e['id'])
        if 'NULL_ELEMENTS' not in codes or m is None or 'body' not in m: continue
        rows += 1
        lines = [[s for s in allst(m) if s.get('line') == r.get('line')] for r in rs if r['code'] == 'NULL_ELEMENTS']
        if all(any(test(s) for s in ss) for ss in lines): loose += 1; lf[rel] += 1
        if codes == {'NULL_ELEMENTS'} and all(any(test(s) for s in ss) and not any(nullrow(s) for s in ss) for ss in lines): strict.add((comp, e['id'])); sf[rel] += 1
callers = collections.Counter()
for comp, rel, man, ms in docs:
    for e in man['methods']:
        rs = e.get('reasons', [])
        if e['status'] == 'REJECTED' and rs and all(r['code'] == 'UNKNOWN_EXTERNAL' and (comp, r.get('detail')) in strict for r in rs): callers[rel] += 1
def group(c): return sorted({(k.rsplit('/', 1)[0] if k.startswith('review/') else k) for k in c})
print(f"rows: {rows} (REJECTED with NULL_ELEMENTS, lifted)")
print(f"loose (a test on every NULL_ELEMENTS line): {loose} in {len(group(lf))} files or sets: {group(lf)}")
print(f"strict (only NULL_ELEMENTS, a test on every line, no null row store or null return there): {len(strict)} in {len(group(sf))}: {group(sf)}")
print(f"callers refused only through a strict method: {sum(callers.values())} in {group(callers)}")
for k in sorted(sf): print(f"  strict {k}: {sf[k]}")
for k in sorted(callers): print(f"  caller {k}: {callers[k]}")
