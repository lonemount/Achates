#!/usr/bin/env python3
"""C2-T1zp (docs/notes/c2-t1zp.md): R against R1 over the methods with a theorem, from shapes1.py's rows.
Usage: compare1.py <shapes1.tsv> ...
Per file: theorems; shapes by R and by R1; R classes R1 splits and R1 classes that join several R classes; classes
of each whose members do not all have one P (the emitted texts); theorems with a literal payload holding a program
token; theorems with a parameter or local name holding their own token, and the R1 classes they lie in; theorems whose
names R's replacement merges."""
import sys, collections
for path in sys.argv[1:]:
    rows = [l.rstrip('\n').split('\t') for l in open(path)]
    th = [x for x in rows if x[4] == 'yes']
    r = collections.defaultdict(set); r1 = collections.defaultdict(set)
    pr = collections.defaultdict(set); pr1 = collections.defaultdict(set)
    for x in th:
        r[x[5]].add(x[6]); r1[x[6]].add(x[5]); pr[x[5]].add(x[8]); pr1[x[6]].add(x[8])
    split = [k for k, v in r.items() if len(v) > 1]
    joined = [k for k, v in r1.items() if len(v) > 1]
    cnt1 = collections.Counter(x[6] for x in th)
    own = [x for x in th if x[11] != '0']
    ownc = {x[6] for x in own}
    print(f'{path}: theorems {len(th)}; shapes R {len(r)}, R1 {len(r1)}; R classes split by R1 {len(split)}; '
          f'R1 classes joining R classes {len(joined)}')
    print(f'  classes whose members differ in P: R {sum(1 for v in pr.values() if len(v) > 1)}, '
          f'R1 {sum(1 for v in pr1.values() if len(v) > 1)}')
    print(f'  theorems with a literal payload holding a token: {sum(1 for x in th if x[10] != "0")}; '
          f'whose names R merges: {sum(1 for x in th if x[12] != "0")}')
    print(f'  theorems with a name holding their own token: {len(own)} in {len(ownc)} R1 classes '
          f'({sum(1 for c in ownc if cnt1[c] > 1)} repeated, holding {sum(cnt1[c] for c in ownc if cnt1[c] > 1)}); '
          f'by method name: {dict(collections.Counter(x[3] for x in own).most_common(6))}')
    print(f'  repeated R1 shapes {sum(1 for v in cnt1.values() if v > 1)} holding {sum(v for v in cnt1.values() if v > 1)}; '
          f'seen once {sum(1 for v in cnt1.values() if v == 1)}')
