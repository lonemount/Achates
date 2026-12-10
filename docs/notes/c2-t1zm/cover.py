#!/usr/bin/env python3
"""C2-T1zm (docs/notes/c2-t1zm.md): what a shape-covering set holds. Usage: cover.py <lean-root> <shapes.tsv> <compiler> [k ...]
For each k, without whole units and with the first WHOLE units whole (their theorems count toward k and are in no document):
the entries chosen in generator order (a method whose shape has been chosen fewer than k times), the callees they bring
(methods reached by name and not chosen), and the documents of at most CAP methods filled program by program in generator order.
Also: where the shapes seen at least 100 times first appear, and what the first N units hold."""
import sys, os, json, re, collections
root, tsv, comp = sys.argv[1:4]
ks = [int(x) for x in sys.argv[4:]] or [1, 2, 3]
CAP = 300
WHOLE = 100
TOK = re.compile(r'G\d{4}')
rows = [l.rstrip('\n').split('\t') for l in open(tsv)]
rows = [x for x in rows if x[0] == comp]
key = {(x[1], x[2]): x[5] for x in rows if x[4] == 'yes'}
body = {(x[1], x[2]): int(x[10]) for x in rows}
units = sorted({x[1] for x in rows})
total = len(key); mult = collections.Counter(key.values()); tb = sum(body[k] for k in key)
print(f'{comp}: units {len(units)}, theorems {total}, shapes {len(mult)}, seen once {sum(1 for v in mult.values() if v == 1)}, repeated {sum(1 for v in mult.values() if v > 1)} holding {sum(v for v in mult.values() if v > 1)} theorems')
# first appearance of common shapes; what a prefix holds
first = {}
for i, u in enumerate(units):
    pass
order = [(x[1], x[2]) for x in rows if x[4] == 'yes']
uidx = {u: i + 1 for i, u in enumerate(units)}
for (u, m) in order:
    first.setdefault(key[(u, m)], uidx[u])
for lo in (2, 10, 100, 1000):
    f = [first[s] for s, v in mult.items() if v >= lo]
    print(f'  shapes seen at least {lo} times: {len(f)}; the last of them first appears in unit {max(f)}; by unit 100: {sum(1 for x in f if x <= 100)}, by unit 300: {sum(1 for x in f if x <= 300)}')
for n in (100, 200, 300, 500, 1000, 2000):
    held = {s for s, i in first.items() if i <= n}
    print(f'  the first {n} units hold {len(held)} shapes ({100 * len(held) / len(mult):.1f}%)')
# reach among methods
def strings(o, acc):
    if isinstance(o, dict):
        for v in o.values(): strings(v, acc)
    elif isinstance(o, list):
        for v in o: strings(v, acc)
    elif isinstance(o, str): acc.add(o)
callees = {}
for u in units:
    doc = json.load(open(os.path.join(root, comp, u, '.achates-ir.json')))
    ids = {m['id'] for m in doc['methods']}
    refs = {}
    for m in doc['methods']:
        acc = set(); strings(m, acc); refs[m['id']] = [x for x in acc if x in ids and x != m['id']]
    for m in doc['methods']:
        seen = set(); todo = [m['id']]
        while todo:
            for r in refs[todo.pop()]:
                if r not in seen and r != m['id']: seen.add(r); todo.append(r)
        callees[(u, m['id'])] = seen
for k, whole in [(k, w) for w in (0, WHOLE) for k in ks]:
    cnt = collections.Counter(); chosen = 0; extra = 0; cb = 0; eb = 0; docs = 0; fill = 0; sizes = []; wn = 0; wb = 0
    perprog = collections.OrderedDict()
    for (u, m) in order:
        perprog.setdefault((u, TOK.search(m).group(0)), []).append((u, m))
    for prog, ms in perprog.items():
        if uidx[prog[0]] <= whole:
            for x in ms: cnt[key[x]] += 1; wn += 1; wb += body[x]
    for prog, ms in perprog.items():
        sel = [x for x in ms if cnt[key[x]] < k]
        for x in sel: cnt[key[x]] += 1
        selset = {m for (_, m) in sel}
        ext = set()
        for (u, m) in sel: ext |= {c for c in callees[(u, m)] if c not in selset and (u, c) in key}
        for c in ext: cnt[key[(prog[0], c)]] += 1
        n = len(sel) + len(ext)
        chosen += len(sel); extra += len(ext); cb += sum(body[x] for x in sel); eb += sum(body[(prog[0], c)] for c in ext)
        if fill + n > CAP and fill > 0: docs += 1; sizes.append(fill); fill = 0
        fill += n
    if fill: docs += 1; sizes.append(fill)
    short = sum(1 for s, v in mult.items() if cnt[s] < min(k, v))
    print(f'  k={k}, first {whole} units whole ({wn} theorems): chosen {chosen} ({100 * chosen / total:.2f}%), callees brought {extra}, together {chosen + extra} ({100 * (chosen + extra) / total:.2f}% of the theorems, {100 * (cb + eb) / tb:.1f}% of the IR body bytes); documents of at most {CAP}: {docs} (smallest {min(sizes)}, largest {max(sizes)}); shapes below min(k, times seen): {short}; with the whole units {wn + chosen + extra} theorems ({100 * (wn + chosen + extra) / total:.2f}%, {100 * (wb + cb + eb) / tb:.1f}% of the bytes), not built {total - wn - chosen - extra}')
