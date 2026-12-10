#!/usr/bin/env python3
"""C2-T1zo (docs/notes/c2-t1zo.md): column R against C2-T1zm's E on one shapes TSV of docs/notes/c2-t1zo/shapes.py.
Usage: compare.py <shapes.tsv> [compiler]"""
import sys, collections
rows = [l.rstrip('\n').split('\t') for l in open(sys.argv[1])]
if len(sys.argv) > 2: rows = [x for x in rows if x[0] == sys.argv[2]]
th = [x for x in rows if x[4] == 'yes']
R = collections.Counter(x[5] for x in th); E = collections.Counter(x[6] for x in th)
print(f'records {len(rows)}, with a theorem {len(th)}, units {len({x[1] for x in rows})}')
print(f'R: distinct {len(R)}, seen once {sum(1 for v in R.values() if v == 1)}; E: distinct {len(E)}, seen once {sum(1 for v in E.values() if v == 1)}')
def multi(a, b):
    m = collections.defaultdict(set)
    for x in th: m[x[a]].add(x[b])
    many = {k for k, v in m.items() if len(v) > 1}
    held = sum(1 for x in th if x[a] in many)
    return len(many), held
print('R with more than one O: %d (%d theorems)' % multi(5, 8))
print('E with more than one O: %d (%d theorems)' % multi(6, 8))
print('R classes holding more than one E (E split by records the proof does not read): %d (%d theorems)' % multi(5, 6))
print('E classes holding more than one R (E merged what R splits): %d (%d theorems)' % multi(6, 5))
print('theorems reaching a record of another program: R %d' % sum(1 for x in th if x[11] != '0'))
ab = collections.Counter(x[12] for x in th); print('absent references a theorem (count: theorems):', dict(sorted(ab.items(), key=lambda kv: int(kv[0]))))
# which method names have E split (R merges E)
m = collections.defaultdict(set)
for x in th: m[x[5]].add(x[6])
by = collections.Counter(x[3] for x in th if len(m[x[5]]) > 1)
print('names of theorems in R classes with more than one E:', ', '.join(f'{k} {v}' for k, v in by.most_common(12)))
m2 = collections.defaultdict(set)
for x in th: m2[x[6]].add(x[5])
by2 = collections.Counter(x[3] for x in th if len(m2[x[6]]) > 1)
print('names of theorems in E classes with more than one R:', ', '.join(f'{k} {v}' for k, v in by2.most_common(12)))
