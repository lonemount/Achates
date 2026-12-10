#!/usr/bin/env python3
"""C2-T1zo (docs/notes/c2-t1zo.md): docs/notes/c2-t1zm/cover.py's covering set, by the corrected shape (column R of
docs/notes/c2-t1zo/shapes.py) and the resolved method reach (column 10). The rules are C2-T1zm's, unchanged: in
generator order over every unit (the whole units' programs too: a method of a whole unit whose shape is held fewer than
k times is chosen again, as C2-T1zm's cover.py does), a program's methods whose shape has been chosen or held fewer than k
times are chosen (judged before the program's own choices count); the methods with a theorem they reach come with them and count toward k; documents of at most
CAP methods with a theorem are filled program by program; the first WHOLE units are whole (their theorems count toward k and
are in no document).
Usage: cover.py <shapes.tsv> <compiler> <col> [--units N] [--docs out.tsv] [k ...]   (col 5 = R, 6 = C2-T1zm's E)
--units N reads only the first N units (as C2-T1zn's first step does); --docs writes each document of k = 2 with the
whole units: index, programs, entries (the chosen ids), the methods with a theorem it holds, their IR body bytes."""
import sys, re, collections
args = sys.argv[1:]
tsv, comp, col = args[0], args[1], int(args[2]); args = args[3:]
nunits = None; docs_out = None; ks = []
while args:
    a = args.pop(0)
    if a == '--units': nunits = int(args.pop(0))
    elif a == '--docs': docs_out = args.pop(0)
    else: ks.append(int(a))
ks = ks or [1, 2, 3]
CAP = 300; WHOLE = 100
TOK = re.compile(r'G\d{4}')
rows = [l.rstrip('\n').split('\t') for l in open(tsv)]
rows = [x for x in rows if x[0] == comp]
units = sorted({x[1] for x in rows})
if nunits is not None:
    units = units[:nunits]; keep = set(units); rows = [x for x in rows if x[1] in keep]
key = {(x[1], x[2]): x[col] for x in rows if x[4] == 'yes'}
body = {(x[1], x[2]): int(x[7]) for x in rows}
reach = {(x[1], x[2]): x[10].split() for x in rows}
total = len(key); mult = collections.Counter(key.values()); tb = sum(body[k] for k in key)
print(f'{comp} col {col}: units {len(units)}, theorems {total}, shapes {len(mult)}, seen once {sum(1 for v in mult.values() if v == 1)}, '
      f'repeated {sum(1 for v in mult.values() if v > 1)} holding {sum(v for v in mult.values() if v > 1)} theorems')
order = [(x[1], x[2]) for x in rows if x[4] == 'yes']
uidx = {u: i + 1 for i, u in enumerate(units)}
first = {}
for (u, m) in order: first.setdefault(key[(u, m)], uidx[u])
for n in (100, 200, 300, 500, 1000, 2000):
    if n > len(units): continue
    held = {s for s, i in first.items() if i <= n}
    print(f'  the first {n} units hold {len(held)} shapes ({100 * len(held) / len(mult):.1f}%)')
perprog = collections.OrderedDict()
for (u, m) in order: perprog.setdefault((u, TOK.search(m).group(0)), []).append((u, m))
for k, whole in [(k, w) for w in (0, WHOLE) for k in ks]:
    cnt = collections.Counter(); chosen = 0; extra = 0; cb = 0; eb = 0; wn = 0; wb = 0
    docs = []; cur = None
    for prog, ms in perprog.items():
        if uidx[prog[0]] <= whole:
            for x in ms: cnt[key[x]] += 1; wn += 1; wb += body[x]
    for prog, ms in perprog.items():   # every program, those of the whole units too, as C2-T1zm's cover.py does
        sel = [x for x in ms if cnt[key[x]] < k]
        if not sel: continue
        for x in sel: cnt[key[x]] += 1
        selset = {m for (_, m) in sel}
        ext = set()
        for (u, m) in sel: ext |= {c for c in reach[(u, m)] if c not in selset and (u, c) in key}
        for c in ext: cnt[key[(prog[0], c)]] += 1
        n = len(sel) + len(ext)
        if n > CAP: raise SystemExit(f'program above the cap: {prog} {n}')
        chosen += len(sel); extra += len(ext)
        b = sum(body[x] for x in sel) + sum(body[(prog[0], c)] for c in ext); cb += b
        if cur is None or (cur['n'] + n > CAP and cur['n'] > 0):
            cur = {'progs': [], 'entries': [], 'n': 0, 'bytes': 0}; docs.append(cur)
        cur['progs'].append(prog); cur['entries'] += [m for (_, m) in sel]; cur['n'] += n; cur['bytes'] += b
    sizes = [d['n'] for d in docs]
    short = sum(1 for s, v in mult.items() if cnt[s] < min(k, v))
    built = wn + chosen + extra
    print(f'  k={k}, first {whole} units whole ({wn} theorems): chosen {chosen}, reached {extra}, documents {len(docs)} '
          f'(smallest {min(sizes) if sizes else 0}, largest {max(sizes) if sizes else 0}); shapes below min(k, times seen): {short}; '
          f'built {built} ({100 * built / total:.2f}% of the theorems, {100 * (wb + cb) / tb:.1f}% of the IR body bytes), not built {total - built}')
    if docs_out and k == 2 and whole == WHOLE:
        with open(docs_out, 'w') as f:
            for i, d in enumerate(docs):
                f.write('\t'.join([str(i), ' '.join(f'{u}:gen.{t}' for (u, t) in d['progs']), ' '.join(d['entries']), str(d['n']), str(d['bytes'])]) + '\n')
