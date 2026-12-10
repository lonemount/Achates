#!/usr/bin/env python3
"""C2-T1zo (docs/notes/c2-t1zo.md): a covering document's emitted shapes against their stock shapes, by column R.
Usage: check-cover.py <stock.tsv> <cover.tsv> <docs.tsv> [col]
For each document: the methods with a theorem cover.py predicted (entries and the methods with a theorem they reach), the
method records and theorems emitted, the theorems whose shape equals their stock shape, those that differ, those predicted
and not a theorem in the document, and theorems not predicted. Exit 1 if any differs or is missing."""
import sys, collections
col = int(sys.argv[4]) if len(sys.argv) > 4 else 5
stock = {}
for l in open(sys.argv[1]):
    x = l.rstrip('\n').split('\t')
    if x[4] == 'yes': stock[x[2]] = (x[col], x[10].split())
cover = collections.defaultdict(dict); recs = collections.Counter()
for l in open(sys.argv[2]):
    x = l.rstrip('\n').split('\t')
    recs[x[1]] += 1
    if x[4] == 'yes': cover[x[1]][x[2]] = x[col]
bad = 0; tot = collections.Counter()
for l in open(sys.argv[3]):
    i, progs, entries, n, b = l.rstrip('\n').split('\t')
    d = 'd%04d' % int(i)
    ents = entries.split()
    pred = set(ents)
    for e in ents: pred |= {r for r in stock[e][1] if r in stock}
    got = cover[d]
    eq = [m for m in pred if m in got and got[m] == stock[m][0]]
    diff = [m for m in pred if m in got and got[m] != stock[m][0]]
    miss = [m for m in pred if m not in got]
    extra = [m for m in got if m not in pred]
    for k, v in (('predicted', len(pred)), ('records', recs[d]), ('theorems', len(got)), ('equal', len(eq)), ('differ', len(diff)), ('missing', len(miss)), ('extra', len(extra))): tot[k] += v
    print(f'{d}: programs {len(progs.split())}, entries {len(ents)}, predicted {len(pred)} (cover.py {n}), body bytes {b}, method records {recs[d]}, theorems {len(got)}, equal {len(eq)}, differ {len(diff)}, missing {len(miss)}, extra {len(extra)}'
          + (' first differing: ' + ' '.join(sorted(diff)[:4]) if diff else '') + (' first missing: ' + ' '.join(sorted(miss)[:4]) if miss else ''))
    bad += len(diff) + len(miss)
print('all: ' + ', '.join(f'{k} {v}' for k, v in tot.items()))
sys.exit(1 if bad else 0)
