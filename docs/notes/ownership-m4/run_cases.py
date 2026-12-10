import sys
from cases import build
import own
d, exp = build()
D, res, sigma = own.check(d)
bad = 0
for mid in sorted(res):
    r = res[mid]; got = own.fmt(r); e = exp.get(mid, '')
    # `cw` inside the expectation asserts the word; a trailing ` !cw` asserts that it is not listed
    ok = (got.startswith(e[:-4]) and ' cw' not in got) if e.endswith(' !cw') else (got.startswith(e) if e else True)
    if not ok: bad += 1
    if not ok or '-v' in sys.argv:
        print('%s %s\n    got:  %s\n    want: %s' % ('OK ' if ok else 'BAD', mid, got, e))
print(len(res), 'methods,', bad, 'differ')
