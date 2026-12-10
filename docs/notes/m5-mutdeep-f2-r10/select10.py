#!/usr/bin/env python3
# P26 (decision "M5-mutdeep-f2, round 10's form", item 1 (c)): K (d)'s selection F checked by its rule, from the CLI's own listing.
# Usage, from the worktree's root:
#   ACHATES_NO_REBUILD=1 bin/achates fixtures list --json > <listing>
#   python3 docs/notes/m5-mutdeep-f2-r10/select10.py <listing> docs/notes/m5-mutdeep-f2-r10/selection.txt
# The compilers, the evidence kinds and the waiting fixtures are read from the whole listing, so a new one joins the rule by itself.
# Exit 0 when every item is met by at least one fixture of F (and every waiting fixture is in F); 1 otherwise.
import json, re, sys, collections

listing = json.load(open(sys.argv[1]))
sel = [l.strip() for l in open(sys.argv[2]) if l.strip() and not l.startswith('#')]
fixtures = {f['path']: f for f in listing['fixtures']}
milestone = listing['milestone']
bad = 0

def active_parts(f):
    return [p for p in f['parts'] if p['active']]

def entries(p):
    for comp, es in p['entries'].items():
        for e in es:
            yield comp, e

def params(desc):
    return desc[1:desc.index(')')]

# the rule's items: name -> predicate over one fixture
items = collections.OrderedDict()
for comp in sorted({c for f in fixtures.values() for c in f['compilers']}):
    items['compiler ' + comp] = lambda f, comp=comp: comp in f['compilers']
for kind in sorted({k for f in fixtures.values() for p in active_parts(f) for k in p['evidence']}):
    items['evidence ' + kind] = lambda f, kind=kind: any(kind in p['evidence'] for p in active_parts(f))
items['a witness'] = lambda f: any(p['witnesses'] for p in active_parts(f))
items['an ACCEPT part'] = lambda f: any(p['verdict'] == 'ACCEPT' for p in active_parts(f))
items['a REJECT part'] = lambda f: any(p['verdict'] != 'ACCEPT' for p in active_parts(f))
items['a part of the listing\'s milestone ' + milestone] = lambda f: any(p['milestone'] == milestone for p in active_parts(f))
items['an ACCEPT method with a receiver'] = lambda f: any(p['verdict'] == 'ACCEPT' and not e['static'] for p in active_parts(f) for _, e in entries(p))
items['an ACCEPT method with an object parameter'] = lambda f: any(p['verdict'] == 'ACCEPT' and re.search(r'(^|[^\[])L', params(e['descriptor'])) for p in active_parts(f) for _, e in entries(p))
items['an ACCEPT method with an array parameter'] = lambda f: any(p['verdict'] == 'ACCEPT' and '[' in params(e['descriptor']) for p in active_parts(f) for _, e in entries(p))
items['an ACCEPT method with no parameter'] = lambda f: any(p['verdict'] == 'ACCEPT' and params(e['descriptor']) == '' for p in active_parts(f) for _, e in entries(p))
items['a part with bounds'] = lambda f: any(p['bounds'] for p in active_parts(f))

missing = [s for s in sel if s not in fixtures]
for s in missing:
    print('BAD  not a fixture of the listing: ' + s); bad += 1
chosen = [fixtures[s] for s in sel if s in fixtures]
for name, pred in items.items():
    met = sorted(f['path'] for f in chosen if pred(f))
    print(('ok   ' if met else 'BAD  ') + name + ': ' + (', '.join(met[:3]) + (' ...' if len(met) > 3 else '') if met else 'no fixture of F'))
    bad += 0 if met else 1
dirs = collections.Counter(s.rsplit('/', 1)[0] for s in sel)
two = sorted(d for d, n in dirs.items() if n >= 2)
print(('ok   ' if two else 'BAD  ') + 'two fixtures of one directory (a pack of two members): ' + (', '.join(two) if two else 'none')); bad += 0 if two else 1
waiting = sorted(f['path'] for f in fixtures.values() if any(p['waiting'] for p in f['parts']))
out = [w for w in waiting if w not in sel]
print(('ok   ' if not out else 'BAD  ') + 'every fixture with a waiting part is in F: ' + str(len(waiting)) + ' waiting' + ('' if not out else ', missing: ' + ', '.join(out))); bad += len(out)
print('selection: %d fixtures, milestone %s, listing of %d fixtures: %s' % (len(sel), milestone, len(fixtures), 'ok' if bad == 0 else '%d BAD' % bad))
sys.exit(0 if bad == 0 else 1)
