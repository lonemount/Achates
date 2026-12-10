#!/usr/bin/env python3
# P29 (architect, 2026-10-12; decision "M5-mutdeep-f2, round 11's form", item 1 (c)): K (d)'s selection F, computed by a rule from the CLI's
# own listing (`bin/achates fixtures list --json`), from both trees' listings (N49).
#
# The rule. Every field of the listing (every key path of its JSON, at the fixture, part, bound, witness and entry levels) has a class in
# FIELDS below; a field that the table lacks stops the rule (exit 2), so a new header field is never left out unseen. The class gives the
# field's kinds, the forms of its value that are told apart:
#   value     each distinct value is a kind (a list: each element's value)
#   presence  empty (null, [], {}, "") or not
#   sign      a number's sign: negative, zero, positive
#   call      a bound's target: the name before "(" (len, elem, ...), "#" for a parameter by index, or "name" for a parameter by name
#   selector  the parts of a selector that docs/fixture-format.md section 4 (Selector.parse) tells apart: none (null); its class (none,
#             simple, qualified); its name (<init>, <clinit>, plain, a wildcard after - or $); a descriptor (or none)
#   desc      a descriptor's JVMS categories (JVMS 4.3.2): each parameter's (B C D F I J S Z L, and [ or [[ of each), the return's, and
#             "no parameter", each with the part's verdict
#   static    the entry's static flag, with the part's verdict
#   name      a name, not a kind (identifiers, line numbers, provenance, the reasons' and covers' words: which the hashed checker and
#             GoldenIr turn into kept bytes, and no key field of the CLI reads; see the decision)
# The kinds of the listing are those of its active parts and of every waiting part. F covers every kind of either listing, has a pack of
# one member and one of two or more (a directory and compiler with one, and with two or more, fixtures of F), and holds every fixture
# that has a waiting part. F is computed: a greedy cover (the fixture that adds most kinds not yet covered, ties to the fewest judged
# ACCEPT methods, then the path), then the pack rule, then the waiting fixtures. Deterministic: the same listings give the same F.
#
#   python3 select11.py <listing> [<listing2>]                 print F, one path a line, after a report; exit 0
#   python3 select11.py <listing> [<listing2>] --check <file>  check a given selection against the rule; exit 0 when it covers every kind
#   python3 select11.py <listing> --self-test                  the rule's own checks: an unknown field stops it; a selection that lacks a
#                                                              kind (each len() bound's fixture taken out) fails; F covers every kind
import json, re, sys, copy, collections

FIELDS = {
    'f.key': 'name', 'f.path': 'name', 'f.extension': 'value', 'f.package': 'name', 'f.primaryClass': 'presence',
    'f.compilers': 'value', 'f.active': 'value', 'f.built.*': 'value', 'f.parts': 'part',
    'p.selector': 'selector', 'p.line': 'name', 'p.source': 'name', 'p.feature': 'name', 'p.milestone': 'value', 'p.active': 'value',
    'p.waiting': 'presence', 'p.verdict': 'value', 'p.reasons': 'presence', 'p.evidence': 'value', 'p.witnesses': 'presence',
    'p.covers': 'presence', 'p.bounds': 'presence', 'p.entries.*': 'entry',
    'w.class': 'name', 'w.kind': 'value', 'w.method': 'value',
    'b.target': 'call', 'b.lo': 'sign', 'b.hi': 'sign',
    'e.id': 'name', 'e.class': 'name', 'e.name': 'name', 'e.descriptor': 'desc', 'e.static': 'static',
}

def empty(v):
    return v is None or v == [] or v == {} or v == ''

def call(t):
    m = re.match(r'^([A-Za-z_]\w*)\(', t)
    return m.group(1) + '()' if m else '#' if t.startswith('#') else 'name'

SELECTOR = re.compile(r'(?:([A-Za-z_$][A-Za-z0-9_$.]*)#)?(<init>|<clinit>|[A-Za-z_$][A-Za-z0-9_$-]*?(?:[-$]\*)?)(\(.*)?$')

def selector(s):
    if s is None:
        return 'none'
    m = SELECTOR.match(s)
    if not m:
        return 'not a selector'
    c, n, d = m.groups()
    return ' '.join(['class ' + ('none' if c is None else 'qualified' if '.' in c else 'simple'),
                     'name ' + (n if n in ('<init>', '<clinit>') else 'wildcard' + n[-2] if n.endswith('*') else 'plain'),
                     'descriptor ' + ('none' if d is None else 'given')])

def categories(d):
    params, ret = d[1:d.index(')')], d[d.index(')') + 1:]
    out, i = [], 0
    while i < len(params):
        dim = 0
        while params[i] == '[':
            dim += 1; i += 1
        c = params[i]
        i = params.index(';', i) + 1 if c == 'L' else i + 1
        out.append('[' * min(dim, 2) + c)
    r = ret.lstrip('[')[0]
    return out, ('[' * min(len(ret) - len(ret.lstrip('[')), 2)) + r

class Unknown(Exception):
    pass

def cls(path):
    if path not in FIELDS:
        raise Unknown(path)
    return FIELDS[path]

def kinds_of_fixture(f):
    """The kinds of one fixture, from every field (an unknown field raises)."""
    k = set()
    for key, v in f.items():
        if key == 'built':
            for comp, b in v.items():
                cls('f.built.*'); k.add(('f.built', b))
            continue
        c = cls('f.' + key)
        if c == 'part':
            continue
        add(k, 'f.' + key, c, v, None)
    for p in f['parts']:
        if not (p['active'] or p['waiting']):
            continue
        for key, v in p.items():
            if key == 'entries':
                for comp, es in v.items():
                    cls('p.entries.*')
                    for e in es:
                        for ek, ev in e.items():
                            add(k, 'e.' + ek, cls('e.' + ek), ev, p['verdict'])
                continue
            c = cls('p.' + key)
            add(k, 'p.' + key, c, v, p['verdict'])
            if key == 'bounds':
                for b in v:
                    for bk, bv in b.items():
                        add(k, 'b.' + bk, cls('b.' + bk), bv, None)
            if key == 'witnesses':
                for w in v:
                    for wk, wv in w.items():
                        add(k, 'w.' + wk, cls('w.' + wk), wv, None)
    return k

def add(k, path, c, v, verdict):
    if c == 'name':
        return
    if c == 'presence':
        k.add((path, 'empty' if empty(v) else 'present')); return
    if c == 'value':
        for x in (v if isinstance(v, list) else [v]):
            k.add((path, json.dumps(x)))
        return
    if c == 'sign':
        n = int(v); k.add((path, 'negative' if n < 0 else 'zero' if n == 0 else 'positive')); return
    if c == 'call':
        k.add((path, call(v))); return
    if c == 'selector':
        k.add((path, selector(v))); return
    if c == 'desc':
        ps, r = categories(v)
        if not ps:
            k.add((path, verdict, 'no parameter'))
        for x in ps:
            k.add((path, verdict, 'parameter ' + x))
        k.add((path, verdict, 'return ' + r)); return
    if c == 'static':
        k.add((path, verdict, json.dumps(v))); return
    raise Unknown(path + ' (class ' + c + ')')

def accept_methods(f):
    return sum(len(es) for p in f['parts'] if p['active'] and p['verdict'] == 'ACCEPT' for es in p['entries'].values())

def packs(paths, byp):
    groups = collections.Counter()
    for s in paths:
        for comp in byp[s]['compilers']:
            groups[(s.rsplit('/', 1)[0], comp)] += 1
    return groups

def load(listings):
    byp, kinds = {}, {}
    for L in listings:
        for f in L['fixtures']:
            k = kinds_of_fixture(f)
            byp[f['path']] = f
            kinds[f['path']] = kinds.get(f['path'], set()) | k
    return byp, kinds

def cover(byp, kinds):
    universe = set().union(*kinds.values())
    chosen, covered = [], set()
    while covered != universe:
        best = min((p for p in kinds if kinds[p] - covered), key=lambda p: (-len(kinds[p] - covered), accept_methods(byp[p]), p))
        chosen.append(best); covered |= kinds[best]
    g = packs(chosen, byp)
    if not any(n >= 2 for n in g.values()):
        # the pack rule: a second fixture of a directory and compiler of F, the cheapest
        cands = [p for p in sorted(byp) if p not in chosen and any((p.rsplit('/', 1)[0], c) in g for c in byp[p]['compilers'])]
        chosen.append(min(cands, key=lambda p: (accept_methods(byp[p]), p)))
    for p in sorted(byp):
        if any(part['waiting'] for part in byp[p]['parts']) and p not in chosen:
            chosen.append(p)
    return chosen, universe

def check(byp, kinds, sel, universe, out=print):
    bad = 0
    for s in sel:
        if s not in byp:
            out('BAD  not a fixture of the listings: ' + s); bad += 1
    got = set().union(*(kinds[s] for s in sel if s in byp)) if sel else set()
    for k in sorted(universe - got, key=str):
        out('BAD  a kind of the listings that F lacks: ' + ' '.join(map(str, k))); bad += 1
    g = packs([s for s in sel if s in byp], byp)
    if not any(n == 1 for n in g.values()):
        out('BAD  no pack of one member in F'); bad += 1
    if not any(n >= 2 for n in g.values()):
        out('BAD  no pack of two or more members in F'); bad += 1
    for p in sorted(byp):
        if any(part['waiting'] for part in byp[p]['parts']) and p not in sel:
            out('BAD  a fixture with a waiting part is not in F: ' + p); bad += 1
    return bad

def main(argv):
    files = [a for a in argv if not a.startswith('--')]
    if '--check' in argv:
        selfile = argv[argv.index('--check') + 1]; files.remove(selfile)
    listings = [json.load(open(f)) for f in files]
    if '--self-test' in argv:
        return self_test(listings[0])
    try:
        byp, kinds = load(listings)
    except Unknown as e:
        print('STOP a field of the listing that the rule does not classify: ' + str(e)); return 2
    chosen, universe = cover(byp, kinds)
    if '--check' in argv:
        sel = [l.strip() for l in open(selfile) if l.strip() and not l.startswith('#')]
        bad = check(byp, kinds, sel, universe)
        print('selection %s: %d fixtures; %d kinds of %d listing(s): %s' % (selfile, len(sel), len(universe), len(listings), 'ok' if bad == 0 else '%d BAD' % bad))
        return 0 if bad == 0 else 1
    by_field = collections.Counter(k[0] for k in universe)
    print('# F by the rule of select11.py: %d kinds of %d listing(s) (milestone %s), by field: %s' % (len(universe), len(listings),
          '/'.join(sorted({L['milestone'] for L in listings})), ', '.join('%s %d' % kv for kv in sorted(by_field.items()))))
    print('# %d fixtures, %d judged ACCEPT methods (one per compiler); packs: %s' % (len(chosen), sum(accept_methods(byp[p]) for p in chosen),
          dict(sorted(collections.Counter('two or more' if n >= 2 else 'one' for n in packs(chosen, byp).values()).items()))))
    for k in sorted(universe, key=str):
        if k[0] in ('b.target', 'b.lo', 'b.hi', 'p.bounds'):
            print('#   ' + ' '.join(map(str, k)) + ': ' + ', '.join(p for p in chosen if k in kinds[p])[:150])
    assert check(byp, kinds, chosen, universe, out=lambda s: None) == 0
    for p in chosen:
        print(p)
    return 0

def self_test(L):
    bad = 0
    def expect(what, ok):
        nonlocal bad
        print(('ok   ' if ok else 'BAD  ') + what); bad += 0 if ok else 1
    M = copy.deepcopy(L)
    M['fixtures'][0]['parts'][0]['newField'] = 'x'
    try:
        load([M]); expect('an unclassified part field stops the rule', False)
    except Unknown as e:
        expect('an unclassified part field stops the rule (' + str(e) + ')', True)
    M = copy.deepcopy(L)
    M['fixtures'][0]['newFixtureField'] = 1
    try:
        load([M]); expect('an unclassified fixture field stops the rule', False)
    except Unknown as e:
        expect('an unclassified fixture field stops the rule (' + str(e) + ')', True)
    byp, kinds = load([L])
    chosen, universe = cover(byp, kinds)
    expect('F covers every kind of the listing (%d kinds, %d fixtures)' % (len(universe), len(chosen)), check(byp, kinds, chosen, universe, out=lambda s: None) == 0)
    for form in ('len()', 'elem()'):
        k = ('b.target', form)
        if k not in universe:
            expect('the listing has a %s bound' % form, False); continue
        without = [p for p in chosen if k not in kinds[p]]
        msgs = []
        n = check(byp, kinds, without, universe, out=msgs.append)
        expect('F without its fixtures with a %s bound fails the check (%s)' % (form, '; '.join(m for m in msgs if form in m)), n > 0 and any(form in m for m in msgs))
    M = copy.deepcopy(L)
    f0 = next(f for f in M['fixtures'] if any(p['bounds'] for p in f['parts']))
    p0 = next(p for p in f0['parts'] if p['bounds'])
    p0['bounds'].append({'target': 'width(n)', 'lo': '0', 'hi': '1'})
    byp2, kinds2 = load([M])
    ch2, u2 = cover(byp2, kinds2)
    msgs = []
    n = check(byp2, kinds2, chosen, u2, out=msgs.append)
    expect('a new bound form in the listing (width(n)) that the old F lacks fails the check, and the rule takes it in: %s' % ('; '.join(msgs)), n > 0 and ('b.target', 'width()') in set().union(*(kinds2[p] for p in ch2)))
    print('select11 self-test: ' + ('all ok' if bad == 0 else '%d BAD' % bad))
    return 0 if bad == 0 else 1

if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
