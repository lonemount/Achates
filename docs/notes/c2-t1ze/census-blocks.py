#!/usr/bin/env python3
# census-blocks.py <root>...: every `mutual` block of every Funs.lean under the roots, by the reviewer's counter
# (tests/fixtures/review/C2-T1w/tools/count.py, read only): per block its functions, the parameters each carries (a_f) and
# its result's components (w_f), whether a method is among them (a call cycle: a function whose last name segment is not
# loop<k> or join<k>), and the validation's score at N_TV 2,048 with A_TV 131,072 (today), 16,384 and 8,192.
import re, runpy, sys
from pathlib import Path
c = runpy.run_path('tests/fixtures/review/C2-T1w/tools/count.py')
rows = []
for root in sys.argv[1:]:
    for f in sorted(Path(root).rglob('Funs.lean')):
        for b in c['blocks'](f.read_text()):
            n, R, J, N, Q, P, A, score, per = c['measure'](b)
            meth = [p for p in per if not re.search(r'\.(loop|join)\d+$', p[0])]
            s = {atv: (512 * J + 4096 * N + Q + 8 * P + (8388608 // atv) * A) / 8388608 for atv in (131072, 16384, 8192)}
            rows.append((str(f), b[0][0], n, J, N, A, max(max(p[5], p[6]) for p in per), len(meth), sum(p[5] for p in meth), s))
print('blocks', len(rows), 'files', len({r[0] for r in rows}))
print('largest max(a_f, w_f) of a function:', max(r[6] for r in rows), [r[1] for r in rows if r[6] == max(x[6] for x in rows)][:3])
cyc = [r for r in rows if r[7]]
print('blocks holding a method (call cycles):', len(cyc), '| most methods', max((r[7] for r in cyc), default=0),
      '| most parameters its methods carry in all', max((r[8] for r in cyc), default=0),
      [(r[1], r[7], r[8]) for r in sorted(cyc, key=lambda r: -r[8])[:3]])
for atv in (131072, 16384, 8192):
    top = max(rows, key=lambda r: r[9][atv])
    print('A_TV %6d: highest score %.3f (%s, n %d, N %d, A %d); above 1: %d' % (atv, top[9][atv], top[1], top[2], top[4], top[5], sum(1 for r in rows if r[9][atv] > 1)))
