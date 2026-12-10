#!/usr/bin/env python3
"""C2-T1zp (docs/notes/c2-t1zp.md): the covering set under two packing rules, from shapes1.py's rows.
Usage: cover1.py <shapes1.tsv> <compiler> <col> [--whole N] [--units N] [--docs out.tsv] [--why]   (col 5 = R, 6 = R1)
--units N reads only the first N units (the command's self-test); --docs writes rule Q's documents (index, programs,
entries, theorems, IR body bytes); --why lists, for each shape rule Z leaves in one identity, how its theorems came.
Rule Z is decision "C2-T1zo"'s measured form (docs/notes/c2-t1zo/cover.py, unchanged in effect): in generator order
over every program, the whole units' too, a program's methods whose shape has fewer than 2 chosen or whole-unit
theorems are chosen (judged before the program's own choices count); the methods with a theorem they reach come with
them and count; documents of at most 300 methods with a theorem are filled program by program.
Rule Q counts in package identities, each whole unit one and each covering document one: a program's methods whose
shape lies in fewer than 2 identities are chosen, judged the same way; the reached methods come with them; documents
are filled program by program up to 300, and a program that would bring a shape still in fewer than 2 identities into
a document already holding it starts the next document. So a shape's identities grow by one with each of its first two
theorems: a shape short of 2 is never held twice by one covering document.
Rule F counts as Q, and places each program in the first document, in the order they were opened, that has room for
its theorems and holds none of its shapes still in fewer than 2 identities; when none has, a new document is opened.
For each rule: theorems built, documents, shares of the theorems and IR body bytes, and the shapes F5's check refuses:
narrow, a shape with an omitted occurrence whose planned theorems lie in fewer than 2 identities (C2-T1zn's preflight);
broad, a shape seen twice or more, with an occurrence outside the whole units, in fewer than 2 identities; and below
min(2, times seen) theorems (decision "C2-T1zm", item 3's check)."""
import sys, re, collections
args = sys.argv[1:]
tsv, comp, col = args[0], args[1], int(args[2]); args = args[3:]
WHOLE = 100; docs_out = None; nunits = None; why = False
while args:
    a = args.pop(0)
    if a == '--whole': WHOLE = int(args.pop(0))
    elif a == '--units': nunits = int(args.pop(0))
    elif a == '--docs': docs_out = args.pop(0)
    elif a == '--why': why = True
CAP = 300; K = 2
TOK = re.compile(r'G\d{4}')
rows = [l.rstrip('\n').split('\t') for l in open(tsv)]
rows = [x for x in rows if x[0] == comp]
units = sorted({x[1] for x in rows})
if nunits is not None: units = units[:nunits]; keep = set(units); rows = [x for x in rows if x[1] in keep]
uidx = {u: i + 1 for i, u in enumerate(units)}
key = {(x[1], x[2]): x[col] for x in rows if x[4] == 'yes'}
body = {(x[1], x[2]): int(x[7]) for x in rows}
reach = {(x[1], x[2]): x[9].split() for x in rows}
order = [(x[1], x[2]) for x in rows if x[4] == 'yes']
mult = collections.Counter(key.values()); total = len(key); tb = sum(body[k] for k in key)
perprog = collections.OrderedDict()
for (u, m) in order: perprog.setdefault((u, TOK.search(m).group(0)), []).append((u, m))
inwhole = lambda u: uidx[u] <= WHOLE
outside = {key[x] for x in order if not inwhole(x[0])}
print(f'{comp} col {col}: units {len(units)}, theorems {total}, shapes {len(mult)}, whole units {WHOLE}')

def plan(rule):
    ids = collections.defaultdict(set); th = collections.Counter(); built = set(); how = collections.defaultdict(list)
    for (u, m) in order:
        if inwhole(u):
            ids[key[(u, m)]].add(('w', u)); th[key[(u, m)]] += 1; built.add((u, m)); how[key[(u, m)]].append(f'whole {u} {m}')
    docs = []; cur = None
    for prog, ms in perprog.items():
        if rule == 'Z': sel = [x for x in ms if th[key[x]] < K]  # Q and F: identities
        else: sel = [x for x in ms if len(ids[key[x]]) < K]
        if not sel: continue
        selset = {m for (_, m) in sel}
        ext = set()
        for (u, m) in sel: ext |= {c for c in reach[(u, m)] if c not in selset and (u, c) in key}
        T = sel + [(prog[0], c) for c in sorted(ext)]
        shapes = [key[x] for x in T]
        n = len(T)
        if n > CAP: raise SystemExit(f'program above the cap: {prog} {n}')
        needy = {s for s in shapes if len(ids[s]) < K}
        if rule == 'F':
            cur = next((d for d in docs if d['n'] + n <= CAP and not (d['shapes'] & needy)), None)
            if cur is None:
                cur = {'progs': [], 'entries': [], 'n': 0, 'bytes': 0, 'shapes': set(), 'i': len(docs)}; docs.append(cur)
        elif cur is None or (cur['n'] + n > CAP and cur['n'] > 0) or (rule == 'Q' and cur['shapes'] & needy):
            cur = {'progs': [], 'entries': [], 'n': 0, 'bytes': 0, 'shapes': set(), 'i': len(docs)}; docs.append(cur)
        for j, (x, s) in enumerate(zip(T, shapes)):
            th[s] += 1; ids[s].add(('d', cur['i'])); built.add(x)
            how[s].append(f'doc {cur["i"]} {"chosen" if j < len(sel) else "reached"} {x[0]} {x[1]}')
        cur['progs'].append(prog); cur['entries'] += [m for (_, m) in sel]; cur['n'] += n
        cur['bytes'] += sum(body[x] for x in T); cur['shapes'] |= set(shapes)
    planned = sum(d['n'] for d in docs) + sum(1 for x in order if inwhole(x[0]))
    pb = sum(d['bytes'] for d in docs) + sum(body[x] for x in order if inwhole(x[0]))
    omitted = {key[x] for x in order if x not in built}
    narrow = sum(1 for s in omitted if len(ids[s]) < 2)
    broad = sum(1 for s, v in mult.items() if v >= 2 and s in outside and len(ids[s]) < 2)
    short = sum(1 for s, v in mult.items() if th[s] < min(K, v))
    sizes = [d['n'] for d in docs]
    if why and rule == 'Z':
        kinds = collections.Counter()
        for s in sorted(s for s in omitted if len(ids[s]) < 2):
            h = how[s]
            kind = ('one whole unit' if all(x.startswith('whole') for x in h) else
                    'one document, a reached copy' if any(' reached ' in x for x in h) else
                    'one document, both chosen' if all(x.startswith('doc') for x in h) else 'whole unit and document?')
            kinds[kind] += 1
            print(f'    why {s} seen {mult[s]}: {kind}: ' + '; '.join(h))
        print(f'    why, by kind: {dict(kinds)}')
    print(f'  rule {rule}: built {planned} ({100 * planned / total:.2f}% of the theorems, {100 * pb / tb:.2f}% of the IR body '
          f'bytes), not built {total - planned}; documents {len(docs)} (smallest {min(sizes) if sizes else 0}, largest '
          f'{max(sizes) if sizes else 0}, below 250: {sum(1 for z in sizes if z < 250)}); largest IR body bytes '
          f'{max((d["bytes"] for d in docs), default=0)}; F5 narrow {narrow}, broad {broad}; below min(2, seen) {short}; '
          f'stock ids omitted {sum(1 for x in order if x not in built)}; totals: theorems {planned}/{total}, IR body bytes {pb}/{tb}')
    return docs
plan('Z')
docs = plan('Q')
plan('F')
if docs_out:
    with open(docs_out, 'w') as f:
        for d in docs:
            f.write('\t'.join([str(d['i']), ' '.join(f'{u}:gen.{t}' for (u, t) in d['progs']), ' '.join(d['entries']),
                               str(d['n']), str(d['bytes'])]) + '\n')
