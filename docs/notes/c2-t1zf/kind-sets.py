#!/usr/bin/env python3
# kind-sets.py <dir>: C2-T1zf's reading of what a generated unit covers (docs/notes/c2-t1zf.md, section 3). <dir> holds
# <compiler>/<unit>/Tv.lean, the generated units' `Tv` sources as C2-T1n saved them; each method's record in it is a line
# `-- tv-kinds: <k1>,<k2>,...`. It prints, per unit, the methods, the distinct kind sets (a method's sorted construct
# kinds) and the distinct kinds, then per compiler the kind sets and kinds of the second unit that the first lacks.
import sys, os, re, collections
root = sys.argv[1]; per = {}
for c in sorted(os.listdir(root)):
    for u in sorted(os.listdir(os.path.join(root, c))):
        sets = collections.Counter(); kinds = set()
        for line in open(os.path.join(root, c, u, 'Tv.lean')):
            m = re.match(r'\s*-- tv-kinds: (\S*)', line)
            if m: sets[m.group(1)] += 1; kinds |= set(m.group(1).split(','))
        per[(c, u)] = (sets, kinds)
        print(f'{c} {u}: methods {sum(sets.values())}, kind sets {len(sets)}, kinds {len(kinds)}')
for c in sorted({c for c, _ in per}):
    us = sorted(u for cc, u in per if cc == c)
    a, b = per[(c, us[0])], per[(c, us[1])]
    print(f'{c}: kind sets of {us[1]} not in {us[0]}: {len(set(b[0]) - set(a[0]))}; kinds: {len(b[1] - a[1])}')
print(f'all units: kind sets {len(set().union(*[set(v[0]) for v in per.values()]))}, '
      f'kinds {len(set().union(*[v[1] for v in per.values()]))}')
