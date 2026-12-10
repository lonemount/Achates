#!/usr/bin/env python3
"""C2-T1zo (docs/notes/c2-t1zo.md): docs/notes/c2-t1zm/curve.py's counts for column R (5) and C2-T1zm's E (6) of
docs/notes/c2-t1zo/shapes.py. Usage: curve.py shapes.tsv"""
import sys, collections
rows = [l.rstrip('\n').split('\t') for l in open(sys.argv[1])]
marks = [1, 10, 50, 100, 200, 300, 500, 750, 1000, 1250, 1500, 1750, 2000]
for comp in ['ecj', 'javac', 'kotlinc']:
    r = [x for x in rows if x[0] == comp]
    if not r: continue
    units = sorted({x[1] for x in r})
    cov = [x for x in r if x[4] == 'yes']
    print(f'== {comp}: units {len(units)}, method records {len(r)}, with a theorem {len(cov)}, uncovered {len(r) - len(cov)}')
    byu = collections.defaultdict(list)
    for x in cov: byu[x[1]].append(x)
    for lv, c in (('R', 5), ('E', 6)):
        seen = collections.Counter(); line = []; newper = []; firstu = {}
        for i, u in enumerate(units, 1):
            new = 0
            for x in byu[u]:
                if seen[x[c]] == 0: new += 1; firstu[x[c]] = i
                seen[x[c]] += 1
            newper.append(new)
            if i in marks or i == len(units): line.append(f'{i}:{len(seen)}')
        tot = sum(seen.values()); once = sum(1 for v in seen.values() if v == 1)
        rep = [v for v in seen.values() if v > 1]
        last = newper[-200:]
        common = [firstu[s] for s, v in seen.items() if v >= 100]; ten = [firstu[s] for s, v in seen.items() if v >= 10]
        print(f' {lv}: distinct {len(seen)} of {tot} ({100 * len(seen) / tot:.1f}%), seen once {once}, repeated {len(rep)} holding {sum(rep)} '
              f'({100 * sum(rep) / tot:.1f}%), units with no new shape {sum(1 for n in newper if n == 0)}, new a unit over the last {len(last)}: '
              f'mean {sum(last) / len(last):.1f}, least {min(last)}, most {max(last)}; seen 100 times or more {len(common)} (last first seen in unit '
              f'{max(common) if common else 0}); 10 times or more {len(ten)} (unit {max(ten) if ten else 0})')
        print('    distinct after N units: ' + ' '.join(line))
