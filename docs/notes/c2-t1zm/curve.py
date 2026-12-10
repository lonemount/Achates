#!/usr/bin/env python3
"""C2-T1zm (docs/notes/c2-t1zm.md): curves and counts from shapes TSV. Usage: curve.py shapes.tsv"""
import sys, collections
rows = [l.rstrip('\n').split('\t') for l in open(sys.argv[1])]
COL = {'E': 5, 'T': 6, 'S': 7, 'A': 8, 'K': 9}
marks = [1, 2, 5, 10, 20, 50, 100, 200, 300, 400, 500, 750, 1000, 1250, 1500, 1750, 2000]
for comp in ['ecj', 'javac', 'kotlinc']:
    r = [x for x in rows if x[0] == comp]
    if not r: continue
    units = sorted({x[1] for x in r})
    cov = [x for x in r if x[4] == 'yes']
    print(f'== {comp}: units {len(units)}, method records {len(r)}, with a theorem {len(cov)}, uncovered {len(r)-len(cov)}')
    byu = collections.defaultdict(list)
    for x in cov: byu[x[1]].append(x)
    for lv in ['E', 'S', 'A', 'K']:
        c = COL[lv]; seen = collections.Counter(); line = []; newper = []
        for i, u in enumerate(units, 1):
            new = 0
            for x in byu[u]:
                if seen[x[c]] == 0: new += 1
                seen[x[c]] += 1
            newper.append(new)
            if i in marks or i == len(units): line.append(f'{i}:{len(seen)}')
        mult = collections.Counter(seen.values())
        single = mult[1]; tot = sum(seen.values())
        last = newper[-200:] if len(newper) >= 400 else newper[len(newper)//2:]
        zero = sum(1 for n in newper if n == 0)
        print(f' {lv}: distinct {len(seen)} of {tot} ({100*len(seen)/tot:.1f}%), seen once {single}, units with no new shape {zero}, new shapes a unit over the last {len(last)} units: mean {sum(last)/len(last):.2f}, min {min(last)}, max {max(last)}')
        print('    cumulative distinct at units ' + ' '.join(line))
    # by method name: which names keep producing new E shapes
    seen = set(); firsthalf = collections.Counter(); secondhalf = collections.Counter(); cnt = collections.Counter()
    half = len(units) // 2; idx = {u: i for i, u in enumerate(units)}
    for u in units:
        for x in byu[u]:
            cnt[x[3]] += 1
            if x[5] not in seen:
                seen.add(x[5]); (firsthalf if idx[u] < half else secondhalf)[x[3]] += 1
    print('  new E shapes by name, first half / second half of the units / methods of that name:')
    print('   ' + ', '.join(f'{n} {firsthalf[n]}/{secondhalf[n]}/{cnt[n]}' for n in sorted(cnt, key=lambda n: -(firsthalf[n] + secondhalf[n]))))
