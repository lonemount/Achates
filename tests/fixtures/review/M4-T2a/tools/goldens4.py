"""Second readings of the M4 checker on every manifest golden (tests/fixtures/expected/manifest). M4-T2a's activation (round 2 of
docs/reviews/M4-T2a.md) wrote the first goldens that hold M4 entries; review/M3-T3c's Manifests3c writes the M3 entries again and takes
the M4 ones as they stand, so this is the set that reads those against the text. Not product code.

For each IR golden and its manifest golden:
  1. the leaf rule (review/M4-T16c's second reading, tools/leaf16.py there, with review/M4-T16d's walker of every container): an
     accepted method lists `closed_world` exactly when the reading lists it; every open class among a method's parameters, result,
     locals and class constants is an UNSUPPORTED_TYPE reason of it; a reason UNSUPPORTED_TYPE:<d> beyond those is a class flow
     (docs/ownership.md section 3, "Class flow"): a reason with a line (a statement's), and <d> a record of the document that the
     reading takes as open;
  2. the M4-T3a prototype (docs/notes/ownership-m4/own.py) on every document it reads: its line is the manifest's (reads, writes,
     result kind, assumes; a REJECT's reasons as a set, since the manifest gives one reason per instruction, `at`), or one of the
     standing notes N1 (review/M4-T16d's n1 and n1_callee); a document that it cannot read (a block, a switch, an outline) is counted;
  3. (--deep) the heap against the value model (review/M4-T16d's heap_doc: the author's runner with the manifest's write-backs, and
     objects of a class outside the analysed classes where a leaf class is declared), 20 inputs for each accepted method; a method that
     the interpreters cannot run is counted;
  4. power: manifests planted in memory, each reported on its method while the unplanted document passes; and the class-name guard
     (tools/names6.py) applied after the fixed point instead of before it, in each reading, reported on the method that names a
     class with a field of such a class.
Both readings read section 3's class-name guard (M6-T1a's text), installed by tools/names6.py: a class whose binary name is not
ASCII identifier segments is no plain class. The prototype's lines are read with V-RSN-1's replacement (docs/ownership.md 7: the checker
writes U+FFFD for each control character of a `detail` it generates, U+0085 included), which the prototype does not make.
Both readings read the closed class trees (M6-T4c's lifter, its reviewer step after the triage dry run) through tools/trees6.py:
docs/ir-spec.md 2.6.1's rule on the records, docs/ownership.md 3.1 (variants, nodes, the flow into a node, the narrowing, the test) and
section 8's trigger of `closed_world`; since M6-T4e's reviewer step before round 1, M6-T4e's text (a node a type at every ordinary class
boundary, node-typed fields in the fixed point, a node constructor entry refused, the named-node trigger in place of the match trigger).
Beside the goldens they read the set's documents (--docs: documents/*.ir.json, lifted from documents/src, with the manifests of the
product checker that run.sh writes for this run), where the plants of the trees find the shapes that no golden holds before M6-T4e's
activation (an open tree named by a method, a node parameter, result, field and method, a cycle between trees, the trigger through a
callee).
Floors keep the reading from going vacuous: at least 1,400 documents, 8,000 accepted methods and 7,800 prototype lines the same.
Lines `ok ...` and `FAIL ...`; exit 1 on a failure.

usage: python3 goldens4.py [--deep] [--docs <ir dir> <manifest dir>] <repo root>
"""
import collections, contextlib, copy, io, json, os, random, re, sys
sys.dont_write_bytecode = True
argv = sys.argv[1:]
deep = '--deep' in argv
extra = None
if '--docs' in argv:
    i = argv.index('--docs')
    extra = (argv[i + 1], argv[i + 2])
    argv = argv[:i] + argv[i + 3:]
root = os.path.abspath([a for a in argv if a != '--deep'][0])
os.environ['ACHATES_ROOT'] = root
sys.path.insert(0, os.path.join(root, 'tests', 'fixtures', 'review', 'M4-T16d', 'tools'))
import judge16d                                    # noqa: E402  (puts M4-T2b's docs2b, M4-T16c's leaf16 and the prototype on the path)
from judge16d import docs2b, leaf16, own           # noqa: E402
import own5                                        # noqa: E402  (M5-T1d dry run: docs/ownership.md's M5 constants over the prototype)
own5.install(own)
import names6                                      # noqa: E402  (M6-F5: docs/ownership.md section 3's class-name guard over both readings)
names6.install(own)
import trees6                                      # noqa: E402  (M6-T4c: the closed class trees, 2.6.1 and ownership 3.1, over both readings)
trees6.install(own)
import objects6                                    # noqa: E402  (M6-F1b: docs/ownership.md's object-methods, KD4, over the prototype)
objects6.install(own)

fails = 0
def fail(msg):
    global fails
    fails += 1
    print('FAIL ' + msg)

def ok(msg):
    print('ok   ' + msg)

def line_of(e):
    """a manifest entry as the M4-T2b driver writes the product's line"""
    if e['status'] == 'REJECTED':
        rs = {r['code'] + (':' + r['detail'] if r.get('detail') else '') + ('@%d' % r['line'] if r.get('line') else '') for r in e['reasons']}
        return 'REJECT [' + ', '.join(sorted(rs)) + ']'
    j = lambda xs: '[' + ', '.join(xs) + ']'
    return 'ACCEPT reads=%s writes=%s ret=%s assumes=%s hazards=%s callees=%s' % (
        j(e['reads']), j(e['writes']), e['returns']['kind'], j(e['assumes']), j(e['hazards']), j(e['callees']))

def demarked(docj):
    """A copy of the document with each lifted marker method's `kind: "marker"` parameter left out, and those methods' marked
    descriptors: docs/ownership.md 3 ("Marker declarations"): the type rule ignores exactly that parameter; 5.1: it has no state."""
    d = copy.deepcopy(docj)
    marked = {}
    for m in d['methods']:
        ps = m.get('params', [])
        if 'refused' not in m and ps and ps[-1].get('kind') == 'marker':
            marked[m['id']] = ps[-1]['type']
            m['params'] = ps[:-1]
    return d, marked

# docs/ir-spec.md 7 (V-RSN-1): "A *control character* is one of U+0000 to U+001F and U+007F to U+009F", each one, and each unpaired
# UTF-16 code unit, replaced by U+FFFD; docs/ownership.md 7: "The checker sanitizes every control character in a generated `detail` to
# U+FFFD, by the lifter's spelling in docs/ir-spec.md 7 (including U+0085)". Two details that differ only there are one reason (V-RSN-2).
CONTROL = re.compile('[\x00-\x1f\x7f-\x9f\ud800-\udfff]')

def v_rsn_1(q):
    """a prototype line with each reason's detail as the checker writes it (the prototype writes a callee id or descriptor raw)"""
    if not q.startswith('REJECT [') or not CONTROL.search(q):
        return q
    return 'REJECT [%s]' % ', '.join(sorted({CONTROL.sub('\ufffd', x) for x in q[len('REJECT ['):-1].split(', ') if x}))

# ---------------------------------------------------------------- the mutual-block bound (C2-T1x reviewer step)
# docs/ownership.md section 7, "Mutual-block bound (FIXPOINT_BLOCK, C2-T1w)" (decisions "C2-T1v", item 2, and "C2-T1za", item 1): "A method
# with a function in a block above the bound is rejected with FIXPOINT_BLOCK; its detail names the first function and gives n, R, N, Q,
# P and A. S* is computed again without it, and callers leave by UNKNOWN_EXTERNAL." The measures are of the block's functions as the
# emitter writes them, and no reading of this set writes a model: the count of each refused block is review/M3-T3c's (Manifests3c.blocksOf,
# on the writer's text of every manifest with the code). Here the rule around the count is read: which methods the manifest refuses for a
# block is taken from it, each such detail must put its own block above the bound by the text's comparison, and the prototype then
# reads the document again with those methods outside S*, so their callers' entries are its closure's.
BOUND_DETAIL = re.compile(r'^(.+): n=(\d+), R=(\d+), N=(\d+), Q=(\d+), P=(\d+), A=(\d+)$')

def block_refusals(label, docj, manj):
    """-> ({method id: its FIXPOINT_BLOCK details}, the problems of those reasons against section 7's text)"""
    out, above, carriers = [], {}, collections.defaultdict(set)
    lifted = {m['id'] for m in docj['methods'] if 'refused' not in m}
    for e in manj['methods']:
        for r in e.get('reasons', []):
            if r['code'] != 'FIXPOINT_BLOCK':
                continue
            mid, d = e['id'], r.get('detail') or ''
            if mid not in lifted:
                out.append('%s %s: FIXPOINT_BLOCK on a record the lifter refused (the bound is of the functions of S*)' % (label, mid))
                continue
            above.setdefault(mid, []).append(d)
            carriers[d].add(mid)
            if 'at' in r or 'line' in r:
                out.append('%s %s: a FIXPOINT_BLOCK reason with an at or a line (section 7: without either)' % (label, mid))
            g = BOUND_DETAIL.match(d)
            if not g:
                out.append('%s %s: a FIXPOINT_BLOCK detail that does not name a first function and give n, R, N, Q, P and A: %s' % (label, mid, d[:120]))
                continue
            n, R, N, Q, P, A = (int(x) for x in g.groups()[1:])
            if n < 2:
                out.append('%s %s: FIXPOINT_BLOCK for a block of %d function(s) (a lone definition is outside the rule)' % (label, mid, n))
            if 512 * n * R + 512 * N + Q + 8 * P + 64 * A <= 8388608:   # J/16,384 + N/16,384 + Q/8,388,608 + P/1,048,576 + A/131,072 <= 1, J = nR
                out.append('%s %s: FIXPOINT_BLOCK with counts that are within the bound (equality is accepted): %s' % (label, mid, d[:160]))
    for d, mids in sorted(carriers.items()):
        g = BOUND_DETAIL.match(d)
        if g and len(mids) > int(g.group(2)):   # each method of a block has at least one of its n functions
            for mid in sorted(mids):
                out.append('%s %s: %d methods carry FIXPOINT_BLOCK for one block of n=%s functions: %s' % (label, mid, len(mids), g.group(2), d[:120]))
    return above, out

def proto_lines(docj, above=None):
    """docs2b.proto_lines with M6's marker methods (M6-T3b's reviewer step; docs/ir-spec.md 2.3 and L40, docs/ownership.md 5.1 and 8):
    the prototype judges a lifted marker method with its `kind: "marker"` parameter left out (no state, no type check, no argument at a
    call), so a marker callee with no other reason is callable; the method's own entry is then REJECT with the entry-only
    UNSUPPORTED_TYPE:<the marked descriptor>, without a line, beside its other reasons. A marker method outside S* has its own reasons,
    UNKNOWN_EXTERNAL at the line of each call whose lifted callee is outside S* (the prototype gives that to members of S only, own.py's
    closure) and the marker's (section 8's sentence as decision "M6-T3b-F2" gives it). None when the prototype cannot read the document."""
    d, marked = demarked(docj)
    pl = docs2b.proto_lines(own, d)
    if pl is None:
        return None
    # C2-T1x reviewer step: `above` (block_refusals) names the methods with a function in a block above the bound. One that the prototype
    # has in S* is REJECT with the code, and "S* is computed again without it": the prototype reads the document with it as a record
    # outside S*, and its closure gives each caller UNKNOWN_EXTERNAL at the call's line. One that the prototype rejects before the bound
    # is no method of S*: its line stays, and the comparison reports it. A line of such a document is compared as docs2b.head cuts the
    # manifest's (the detail holds ", ", where head splits the reasons).
    out_of = {mid for mid in (above or {}) if (pl.get(mid) or '').startswith('ACCEPT')}
    if out_of:
        d2 = copy.deepcopy(d)   # the record keeps its signature (a caller's call is still judged against its parameters) and is refused
        d2['methods'] = [dict(m, refused=[{'code': 'FIXPOINT_BLOCK', 'detail': x} for x in above[m['id']]]) if m['id'] in out_of else m for m in d2['methods']]
        again = docs2b.proto_lines(own, d2)
        if again is None:   # never a document "it cannot read": it read the document before the bound
            pl = dict(pl, **{mid: 'UNREAD (the prototype reads the document, and not with the block\'s methods outside S*)' for mid in out_of})
        else:
            pl = {mid: docs2b.head(q) if q.startswith('REJECT') else q for mid, q in again.items()}
    lifted = {m['id']: m for m in d['methods'] if 'refused' not in m}
    sstar = {mid for mid in lifted if (pl.get(mid) or '').startswith('ACCEPT')}   # before the marker's reason is added
    for mid, desc in marked.items():
        q = pl.get(mid)
        if q is None:
            continue
        rs = set() if q.startswith('ACCEPT') else {x for x in q[q.index('[') + 1:q.index(']')].split(', ') if x}
        if mid not in sstar:
            rs |= {'UNKNOWN_EXTERNAL:%s%s' % (t, '@%d' % line if line else '') for t, _, line in own.all_calls(lifted[mid]['body'])
                   if t in lifted and t not in sstar}
        rs.add('UNSUPPORTED_TYPE:' + desc)
        pl[mid] = 'REJECT [%s]' % ', '.join(sorted(rs))
    return {mid: v_rsn_1(q) for mid, q in pl.items()}

def judge(label, docj, manj, reading, stats):
    """-> the problems of one document (1 and 2)"""
    out = []
    entries = {e['id']: e for e in manj['methods']}
    lines = {mid: line_of(e) for mid, e in entries.items()}
    records = {c['name'] for c in docj.get('classes', [])}
    docm, marked = demarked(docj)   # M6: the leaf rule reads a marker method with its marked parameter left out
    tc, mine = reading.judge(copy.deepcopy(docm))
    for m in docj['methods']:
        mid = m['id']
        if 'refused' in m or mid not in entries:
            continue
        e = entries[mid]
        stats['methods'] += 1
        cw, cha, nl, N = mine[mid]
        if e['status'] == 'ACCEPTED':
            stats['accepted'] += 1
            got = 'closed_world' in e['assumes']
            stats['cw'] += got
            if got != cw:
                out.append('%s %s: the manifest %s closed_world, the second reading %s (N=%s, cha=%s)' % (
                    label, mid, 'lists' if got else 'lacks', 'lists it' if cw else 'does not', sorted(N), cha))
        opens = reading.open_descriptors(docm, tc, mid)
        ut = [r for r in e.get('reasons', []) if r['code'] == 'UNSUPPORTED_TYPE']
        if mid in marked:   # docs/ownership.md 7 and 8: the entry-only reason of a lifted marker method, its marked descriptor, no line
            only = [r for r in ut if r.get('detail') == marked[mid] and not r.get('line')]
            if len(only) != 1:
                out.append('%s %s: a marker method whose entry has %d entry-only UNSUPPORTED_TYPE:%s reasons, not one (%s)' % (label, mid, len(only), marked[mid], lines[mid][:200]))
            ut = [r for r in ut if r not in only[:1]]
        have = {r.get('detail') for r in ut}
        for d in opens:
            if d not in have:
                out.append('%s %s: %s is open by the second reading, and the manifest says %s' % (label, mid, d, lines[mid][:200]))
        tflows = None
        for d in sorted(x for x in have - set(opens) if x):
            name = leaf16.cname(d) if leaf16.is_cls(d) else None
            at = {r['line'] for r in ut if r.get('detail') == d and r.get('line')}
            if at and name in records and tc.get(name) == 'open':
                stats['flow'] += 1
                continue
            # M6-T4e's reviewer step after the dry run: a typed variant or node is a place of 3.1's "every other ordinary unequal-class
            # flow" (between two classes of a tree, verified bytecode has one: a node receiver into a variant method's `this`); each line
            # of its reason holds such a flow (trees6.unequal_flows). trees6.ALT 'noflowtree': M4's reading alone (a flow into an open record);
            # 'flowany': any such reason with a line a flow, the flow unread
            t6 = trees6.Trees({c['name']: c for c in docm.get('classes', [])})
            if at and all(r.get('line') for r in ut if r.get('detail') == d) and name in t6.nodes | t6.variants and tc.get(name) in ('value', 'owned') \
                    and trees6.ALT != 'noflowtree':
                if tflows is None:
                    tflows = trees6.unequal_flows(docm, next(x for x in docm['methods'] if x['id'] == mid), t6)
                if trees6.ALT == 'flowany' or all((d, l) in tflows for l in at):
                    stats['tree_flow'] += 1
                    continue
            out.append('%s %s: the manifest says UNSUPPORTED_TYPE:%s, which is no declared open type of the method and no class flow (%s)' % (
                label, mid, d, 'no record' if name not in records else tc.get(name, 'open') + ', ' + ('a line' if any(r.get('line') for r in ut if r.get('detail') == d) else 'no line')))
    above, problems = block_refusals(label, docj, manj)   # C2-T1x reviewer step: section 7's mutual-block bound
    out += problems
    stats['block_methods'] += len(above)
    pl = proto_lines(docj, above)
    if pl is None:
        stats['unread'] += 1
        return out
    stats['block_read'] += len(above)
    for mid, line in sorted(lines.items()):
        h, q = docs2b.head(line), pl.get(mid) or ''
        if h == q:
            stats['proto_same'] += 1
        elif judge16d.n1(h, q):
            stats['proto_n1'] += 1
        elif judge16d.n1_callee(docj, lines, mid, h, q, reading):
            stats['proto_n1_callee'] += 1
        else:
            out.append('%s %s: the manifest says %s; the prototype says %s' % (label, mid, h[:300], q[:300]))
    return out

def goldens():
    base = os.path.join(root, 'tests', 'fixtures', 'expected')
    out = []
    for d, _, fs in os.walk(os.path.join(base, 'ir')):
        for f in fs:
            if f.endswith('.ir.json'):
                ir = os.path.join(d, f)
                rel = os.path.relpath(ir, os.path.join(base, 'ir'))[:-len('.ir.json')]
                out.append((rel, ir, os.path.join(base, 'manifest', rel + '.manifest.json')))
    return sorted(out)

# ---------------------------------------------------------------- 1 and 2 on every golden
reading = trees6.reading(names6.reading(judge16d.Reading))()
stats = collections.Counter()
docs = []
for rel, ir, man in goldens():
    if not os.path.exists(man):
        fail('%s: no manifest golden beside the IR golden' % rel)
        continue
    docj, manj = json.load(open(ir)), json.load(open(man))
    docs.append((rel, docj, manj))
    for p in judge(rel, docj, manj, reading, stats):
        fail(p)
s = stats
if not fails:
    ok('every manifest golden against the leaf rule read again: %d documents, %d methods, %d accepted (%d with closed_world), %d class flows (a line, an open record), '
       '%d into a class of a tree (a line, the flow there)' % (len(docs), s['methods'], s['accepted'], s['cw'], s['flow'], s['tree_flow']))
    ok('the M4-T3a prototype on the %d documents it reads: %d lines the same, %d N1, %d N1 at a callee (%d documents it cannot read: a block, a switch, an outline)'
       % (len(docs) - s['unread'], s['proto_same'], s['proto_n1'], s['proto_n1_callee'], s['unread']))
if not fails:
    ok('the mutual-block bound (docs/ownership.md section 7): %d methods REJECT with FIXPOINT_BLOCK, each detail above the bound by its own counts; '
       'in the documents the prototype reads, the entries of %d of them and of their callers are the prototype\'s with them outside S* '
       '(the count of a block is review/M3-T3c\'s)' % (s['block_methods'], s['block_read']))
if s['block_methods'] and not s['block_read']:
    fail('the mutual-block bound went vacuous: %d methods with FIXPOINT_BLOCK, none in a document the prototype reads' % s['block_methods'])
if len(docs) < 1400 or s['accepted'] < 8000 or s['proto_same'] < 7800:
    fail('the reading went vacuous: %d documents (floor 1400), %d accepted (8000), %d prototype lines the same (7800)' % (len(docs), s['accepted'], s['proto_same']))

# M6-T4c reviewer step after the dry run: the set's documents (documents/*.ir.json), with the product checker's manifests of this run
golden_docs = len(docs)
if extra is not None:
    xs, before = collections.Counter(), fails
    names = sorted(f[:-len('.ir.json')] for f in os.listdir(extra[0]) if f.endswith('.ir.json'))
    for n in names:
        mf = os.path.join(extra[1], n + '.manifest.json')
        if not os.path.exists(mf):
            fail('documents/%s: no manifest of the product checker' % n)
            continue
        docj, manj = json.load(open(os.path.join(extra[0], n + '.ir.json'))), json.load(open(mf))
        docs.append(('documents/' + n, docj, manj))
        for p in judge('documents/' + n, docj, manj, reading, xs):
            fail(p)
    trees = sum(len(trees6.closed_trees({c['name']: c for c in d.get('classes', [])})) for r, d, m in docs[golden_docs:])
    if fails == before and names and xs['unread'] == 0:
        ok('the set\'s documents (%s): %d documents, %d closed trees, %d methods, %d accepted (%d with closed_world), %d class flows into a class of a tree; '
           'the prototype reads every one: %d lines the same' % (', '.join(names), len(names), trees, xs['methods'], xs['accepted'], xs['cw'], xs['tree_flow'], xs['proto_same']))
    elif fails == before:
        fail('the set\'s documents: %d read (%s), %d the prototype cannot read' % (len(names), ', '.join(names), xs['unread']))

# ---------------------------------------------------------------- 4. power
def entries_where(pred):
    for rel, docj, manj in docs:
        for i, e in enumerate(manj['methods']):
            if pred(rel, docj, manj, e):
                return rel, docj, manj, i
    return None

def plant(name, where, change, want):
    if where is None:
        fail('plant %s: no golden has the shape it needs' % name)
        return
    rel, docj, manj, i = where
    mid = manj['methods'][i]['id']
    control = judge(rel, docj, manj, reading, collections.Counter())
    planted = copy.deepcopy(manj)
    change(planted['methods'][i])
    got = [p for p in judge(rel, docj, planted, reading, collections.Counter()) if mid in p]
    if control:
        fail('plant %s: the unplanted %s already fails: %s' % (name, rel, control[0][:200]))
    elif not any(want in p for p in got):
        fail('plant %s in %s %s: not reported (%s)' % (name, rel, mid, got[:1]))
    else:
        ok('plant %s in %s %s: reported (%s)' % (name, rel, mid, next(p for p in got if want in p)[len(rel) + len(mid) + 3:][:120]))

_readable = {}
def readable(docj):
    """memoized by the document (every one is held in `docs`, so no other takes its id)"""
    if id(docj) not in _readable:
        _readable[id(docj)] = proto_lines(docj) is not None
    return _readable[id(docj)]

def own_walk(x):
    """every dict of a JSON value, in document order (statements and expressions)"""
    if isinstance(x, dict):
        yield x
        for v in x.values(): yield from own_walk(v)
    elif isinstance(x, list):
        for v in x: yield from own_walk(v)

acc = lambda e: e['status'] == 'ACCEPTED'
def instance(d, e):
    """an M4 entry: a method or a constructor with a receiver (docs/ir-spec.md 2.3: `this` is its first parameter)"""
    m = next(y for y in d['methods'] if y['id'] == e['id'])
    return bool(m.get('params')) and m['params'][0]['name'] == 'this'
plant('closed_world dropped',
      entries_where(lambda r, d, m, e: acc(e) and 'closed_world' in e['assumes']),
      lambda e: e['assumes'].remove('closed_world'), 'closed_world')
plant('closed_world added',
      entries_where(lambda r, d, m, e: acc(e) and 'closed_world' not in e['assumes'] and any(c['kind'] == 'class' for c in d.get('classes', []))),
      lambda e: e['assumes'].insert(0, 'closed_world'), 'closed_world')
plant('an open parameter type unreported',
      entries_where(lambda r, d, m, e: not acc(e) and len(e['reasons']) >= 2 and any(x['code'] == 'UNSUPPORTED_TYPE' and not x.get('line') and x.get('detail', '').startswith('L')
                                                                              and any(p['type'] == x['detail'] for p in next(y for y in d['methods'] if y['id'] == e['id']).get('params', [])) for x in e['reasons'])),
      lambda e: e.__setitem__('reasons', [x for x in e['reasons'] if not (x['code'] == 'UNSUPPORTED_TYPE' and not x.get('line'))]), 'is open by the second reading')
plant('a flow reason without its line',
      entries_where(lambda r, d, m, e: not acc(e) and any(x['code'] == 'UNSUPPORTED_TYPE' and x.get('line') for x in e['reasons'])),
      lambda e: [x.pop('line') for x in e['reasons'] if x['code'] == 'UNSUPPORTED_TYPE' and x.get('line')], 'no class flow')
def owned_record(d):
    tc, _ = reading.judge(copy.deepcopy(d))
    return next((c['name'] for c in d.get('classes', []) if tc.get(c['name']) in ('owned', 'value')), None)
# a method the checker rejected, not the lifter: section 1 reads the reasons of lifted methods only (M5-F4's FieldSameNameTypes#passTwo,
# refused by the lifter, came first in the walk and its plant was seen by the prototype alone)
lifted = lambda d, e: 'refused' not in next(y for y in d['methods'] if y['id'] == e['id'])
w = entries_where(lambda r, d, m, e: not acc(e) and lifted(d, e) and owned_record(d) is not None and readable(d))
plant('a flow reason on a class that is not open', w,
      lambda e: e['reasons'].append({'code': 'UNSUPPORTED_TYPE', 'detail': 'L%s;' % owned_record(w[1]).replace('.', '/'), 'line': 1}), 'no class flow')
plant('a write dropped',
      entries_where(lambda r, d, m, e: acc(e) and 'this' in e['writes'] and instance(d, e) and readable(d)),
      lambda e: (e['writes'].remove('this'), e['returns'].__setitem__('updated', list(e['writes']))), 'the prototype says')
plant('an assumption dropped',
      entries_where(lambda r, d, m, e: acc(e) and 'unshared(this)' in e['assumes'] and instance(d, e) and readable(d)),
      lambda e: e['assumes'].remove('unshared(this)'), 'the prototype says')
plant('a rejected method accepted',
      entries_where(lambda r, d, m, e: not acc(e) and all(x['code'] in ('ALIAS_STORE', 'ALIAS_ARGS', 'ALIAS_RETURN') for x in e['reasons']) and instance(d, e) and readable(d)),
      lambda e: e.update({'status': 'ACCEPTED', 'reads': [], 'writes': [], 'returns': {'kind': 'value', 'updated': []},
                          'assumes': ['clinit_ok', 'no_stack_overflow', 'no_oom'], 'externals': [], 'callees': [], 'hazards': []}), 'the prototype says')

# C2-T1x reviewer step: the mutual-block bound (docs/ownership.md section 7). A detail whose own counts are within the bound; a method of
# a refused block with another reason in the code's place (the prototype has it outside S* for the block alone); a caller whose
# UNKNOWN_EXTERNAL names another method than the one it calls; the code on a caller, one method more than the block has functions
blocked = lambda e: any(x['code'] == 'FIXPOINT_BLOCK' for x in e.get('reasons', []))
def with_detail(e, old, new):
    for x in e['reasons']:
        if x['code'] == 'FIXPOINT_BLOCK':
            x['detail'] = re.sub(old, new, x['detail'])
w = entries_where(lambda r, d, m, e: blocked(e) and readable(d))
plant('a refused block\'s counts brought within the bound', w, lambda e: with_detail(e, r'N=\d+, Q=\d+, P=\d+, A=\d+$', 'N=1, Q=1, P=1, A=1'), 'within the bound')
plant('a method of a refused block with another reason', w,
      lambda e: e.update({'reasons': [{'code': 'UNKNOWN_EXTERNAL', 'detail': e['id'], 'line': 1}]}), 'the prototype says')
block_caller = lambda m, e: not blocked(e) and any(x['code'] == 'UNKNOWN_EXTERNAL' and any(y['id'] == x.get('detail') and blocked(y) for y in m['methods'])
                                                    for x in e.get('reasons', []))
w = entries_where(lambda r, d, m, e: block_caller(m, e) and readable(d))
plant('a caller of a refused block that names another callee', w,
      lambda e: [x.update({'detail': x['detail'] + 'x'}) for x in e['reasons'] if x['code'] == 'UNKNOWN_EXTERNAL'], 'the prototype says')
def onto_caller(where):
    block = next(x for y in where[2]['methods'] for x in y.get('reasons', []) if x['code'] == 'FIXPOINT_BLOCK')
    return lambda e: e.update({'reasons': [dict(block)]})
whole = lambda m: any(blocked(y) and int(BOUND_DETAIL.match(x['detail']).group(2)) == sum(1 for z in m['methods'] if blocked(z))
                      for y in m['methods'] for x in y.get('reasons', []) if x['code'] == 'FIXPOINT_BLOCK')
w = entries_where(lambda r, d, m, e: block_caller(m, e) and whole(m))
plant('FIXPOINT_BLOCK on a caller of a block whose functions are its methods', w, onto_caller(w) if w else None, 'methods carry FIXPOINT_BLOCK for one block')

# M6-T3b's reviewer step: the marker methods (docs/ownership.md 5.1 and 8), where review/M4's KRejects holds them: the caller of a
# marker helper in S* accepted, the helper's own entry REJECT with the entry-only reason alone
def marked(d, e):
    m = next(y for y in d['methods'] if y['id'] == e['id'])
    return 'refused' not in m and bool(m.get('params')) and m['params'][-1].get('kind') == 'marker'
def marker_only(e):
    return e['status'] == 'REJECTED' and len(e['reasons']) == 1 and e['reasons'][0]['code'] == 'UNSUPPORTED_TYPE' and 'line' not in e['reasons'][0]
calls_marker = lambda d, m, e: any(marked(d, x) and marker_only(x) for x in m['methods'] if x['id'] in e.get('callees', []))
plant('a marker helper in S* refused to its caller (the line before M6-T3b)',
      entries_where(lambda r, d, m, e: acc(e) and calls_marker(d, m, e) and readable(d)),
      lambda e: e.update({'status': 'REJECTED', 'reasons': [{'code': 'UNKNOWN_EXTERNAL', 'detail': next(c for c in e['callees'] if '$default' in c or '<init>' in c)}]}),
      'the prototype says')
plant('a marker method\'s own entry accepted',
      entries_where(lambda r, d, m, e: marked(d, e) and marker_only(e) and readable(d)),
      lambda e: e.update({'status': 'ACCEPTED', 'reads': [], 'writes': [], 'returns': {'kind': 'fresh', 'updated': []},
                          'assumes': ['clinit_ok', 'no_stack_overflow', 'no_oom'], 'externals': [], 'callees': [], 'hazards': []}), 'the prototype says')
plant('a marker method\'s entry-only reason dropped',
      entries_where(lambda r, d, m, e: marked(d, e) and marker_only(e) and readable(d)),
      lambda e: e.update({'reasons': []}), 'the prototype says')

# M6-T1c owner update: 5.0's flags (review/M4-T2b's own6 reads them). An accepted method with a nullable return, its entry planted as the
# prototype reads the document with every flag cleared (the reading before M6-T1c's lifter: a rejection), is reported: the reading is the flag's
def flagless(d, mid):
    c = copy.deepcopy(d)
    for m in c['methods']:
        for x in m.get('params', []) + ([m['ret']] if 'ret' in m else []):
            x['nullable'] = False
    for k in c.get('classes', []):
        for f in k.get('fields', []):
            f['nullable'] = False
    try:
        return next(e for e in own.manifest(c) if e['id'] == mid)
    except Exception:
        return None
w = entries_where(lambda r, d, m, e: acc(e) and lifted(d, e) and next(y for y in d['methods'] if y['id'] == e['id'])['ret'].get('nullable') and readable(d))
fl = flagless(w[1], w[2]['methods'][w[3]]['id']) if w else None
if fl is None or fl['status'] != 'REJECTED':
    fail('plant a nullable return read without its flag: %s' % ('no golden has the shape it needs' if not w else 'the flagless reading of %s is %s' % (w[0], fl and fl['status'])))
else:
    plant('a nullable return read without its flag (%s)' % ', '.join(x['code'] + ('@%d' % x['line'] if x.get('line') else '') for x in fl['reasons']), w,
          lambda e: (e.clear(), e.update(copy.deepcopy(fl))), 'the prototype says')

# M6-T1c, review/M6-F5 after the deep's red: UnsupNelDetail's goldens (triage's 42052ceb3, once the activation removed group N's
# waiting lines). Its caller's UNKNOWN_EXTERNAL names a lifted callee with U+0085 that the checker rejects; the checker's detail with
# the raw U+0085 (N8, the manifest before M6-T1b) is reported: the prototype's line is read with V-RSN-1's replacement
plant('a checker detail with the raw U+0085 (N8)',
      entries_where(lambda r, d, m, e: not acc(e) and lifted(d, e) and any('\ufffd' in x.get('detail', '') for x in e['reasons']) and readable(d)),
      lambda e: [x.__setitem__('detail', x['detail'].replace('\ufffd', '\x85')) for x in e['reasons'] if '\ufffd' in x.get('detail', '')],
      'the prototype says')

# M6-T4c reviewer step after the dry run: the closed class trees (tools/trees6.py), each plant on the first document with its shape, a
# golden once M6-T4c's activation writes them (review/M6-T4c's), else the set's documents. First the manifests, each change one the texts
# rule out, reported by the reading named; then the readings the texts rule out, each run on the unplanted manifests and reported.
_tmemo = {}
def tfacts(d):
    if ('t', id(d)) not in _tmemo:
        _tmemo[('t', id(d))] = trees6.Trees({c['name']: c for c in d.get('classes', [])})
    return _tmemo[('t', id(d))]
def tjudge(d):
    """the leaf reading's (type classes, per method) of a held document, memoized"""
    if ('j', id(d)) not in _tmemo:
        _tmemo[('j', id(d))] = reading.judge(copy.deepcopy(d))
    return _tmemo[('j', id(d))]
def mrec(d, e):
    return next(y for y in d['methods'] if y['id'] == e['id'])
def node_only(d, e):
    """accepted, closed_world listed for a named node alone (no cha call, no leaf class in the activation)"""
    if not acc(e) or 'closed_world' not in e['assumes']:
        return False
    cw, cha, nl, N = tjudge(d)[1][e['id']]
    return not cha and not nl
def node_local(d, e):
    t = tfacts(d)
    return next((l['type'] for l in mrec(d, e).get('locals', []) if leaf16.is_cls(l['type']) and leaf16.cname(l['type']) in t.nodes), None)
def typed_node_local(d, e):
    n = node_local(d, e)
    return n if n and tjudge(d)[0].get(leaf16.cname(n)) in ('value', 'owned') else None
def injection_line(d, e):
    """the line of an ordinary flow of a variant local into a node local (an `assign x (load y)`, x's type a node above y's)"""
    t, m = tfacts(d), mrec(d, e)
    types = {x['name']: x['type'] for x in m.get('params', []) + m.get('locals', [])}
    hit = []
    def walk(x):
        if isinstance(x, dict):
            if x.get('k') == 'assign' and not x.get('narrow') and x['value'].get('k') == 'load' and x['value']['place']['k'] == 'local':
                a, b = types.get(x['local'], ''), types.get(x['value']['place']['name'], '')
                if leaf16.is_cls(a) and leaf16.is_cls(b) and t.lies_below(leaf16.cname(b), leaf16.cname(a)) and x.get('line'): hit.append(x['line'])
            for v in x.values(): walk(v)
        elif isinstance(x, list):
            for v in x: walk(v)
    walk(m.get('body', []))
    return hit[0] if hit else None
def has_test(d, e):
    """a `test` or a `narrow: true` assignment in the method's activation (M6-T4c's match trigger)"""
    ms = {y['id']: y for y in d['methods']}
    return trees6.has_match(ms, trees6.activation(ms, e['id']))
def variant_param(d, e):
    t = tfacts(d)
    return next((p['type'] for p in mrec(d, e).get('params', []) if leaf16.is_cls(p['type']) and leaf16.cname(p['type']) in t.variants), None)
def node_param(d, e):
    t = tfacts(d)
    return next((p['type'] for p in mrec(d, e).get('params', []) if leaf16.is_cls(p['type']) and leaf16.cname(p['type']) in t.nodes), None)
def typed_node_param(d, e):
    """a parameter of a node that the reading types (a node of an open tree is open whatever KS7 says)"""
    n = node_param(d, e)
    return n if n and tjudge(d)[0].get(leaf16.cname(n)) in ('value', 'owned') else None
def node_method(d, e):
    """the descriptor of the node that declares the instance method of the entry (its `this` a node), or None"""
    m, t = mrec(d, e), tfacts(d)
    own = e['id'].split('#', 1)[0]
    return 'L%s;' % own.replace('.', '/') if own in t.nodes and m.get('params') and m['params'][0]['name'] == 'this' and not e['id'].split('#', 1)[1].startswith('<init>') else None
def node_ctor_entry(d, e):
    return trees6.node_ctor(tfacts(d), e['id'])
def rejected_as(e, *descs):
    return not acc(e) and {(x['code'], x.get('detail'), x.get('line')) for x in e['reasons']} == {('UNSUPPORTED_TYPE', x, None) for x in descs}
def node_field_param(d, e):
    """a parameter of a class that declares a node-typed field"""
    t = tfacts(d)
    cls = {c['name']: c for c in d.get('classes', [])}
    return next((p['type'] for p in mrec(d, e).get('params', []) if leaf16.is_cls(p['type']) and any(
        leaf16.is_cls(f['type']) and leaf16.cname(f['type']) in t.nodes for f in cls.get(leaf16.cname(p['type']), {'fields': []})['fields'])), None)
def open_tree_class(d, e):
    """a method rejected with UNSUPPORTED_TYPE alone, no line, for classes of trees, at least one of them a variant or a node of an open tree"""
    if acc(e) or not e['reasons'] or any(x['code'] != 'UNSUPPORTED_TYPE' or x.get('line') for x in e['reasons']):
        return False
    t = tfacts(d)
    names = {leaf16.cname(x['detail']) for x in e['reasons'] if leaf16.is_cls(x.get('detail', ''))}
    return bool(names) and names <= (t.nodes | t.variants) and not node_param(d, e)
def accepted_as_prototype(where, alt):
    """the change: the entry as the prototype writes it under trees6.ALT = alt (an acceptance the text rules out)"""
    if where is None:
        return lambda e: None
    trees6.ALT = alt
    try:
        q = next(x for x in own.manifest(copy.deepcopy(where[1])) if x['id'] == where[2]['methods'][where[3]]['id'])
    finally:
        trees6.ALT = ''
    def change(e):
        e.clear()
        e.update({'externals': [], 'hazards': [], **copy.deepcopy(q)})
    return change
tree_doc = lambda d: any(c.get('sealed') is True for c in d.get('classes', []))
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and node_only(d, e))
plant('closed_world dropped at a named node (the leaf reading)', w, lambda e: e['assumes'].remove('closed_world'), 'the second reading lists it')
plant('closed_world dropped at a named node (the prototype)', w, lambda e: e['assumes'].remove('closed_world'), 'the prototype says')
# M6-T4e's reviewer step before round 1: the node trigger at an injection alone (M6-T4c's text listed none there), and none where only
# variants are named ("A variant type alone does not name its ancestor nodes"; "a variant-only test does not name ancestor nodes")
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and node_only(d, e) and typed_node_local(d, e) and not has_test(d, e))
plant('closed_world dropped at an injection alone (the leaf reading)', w, lambda e: e['assumes'].remove('closed_world'), 'the second reading lists it')
plant('closed_world dropped at an injection alone (the prototype)', w, lambda e: e['assumes'].remove('closed_world'), 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and 'closed_world' not in e['assumes'] and variant_param(d, e))
plant('closed_world added at a variant alone (the leaf reading)', w, lambda e: e['assumes'].insert(e['assumes'].index('clinit_ok') + 1, 'closed_world'), 'the second reading does not')
plant('closed_world added at a variant alone (the prototype)', w, lambda e: e['assumes'].insert(e['assumes'].index('clinit_ok') + 1, 'closed_world'), 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and typed_node_local(d, e))
plant('a typed node local reported open', w,
      lambda e: e.update({'status': 'REJECTED', 'reasons': [{'code': 'UNSUPPORTED_TYPE', 'detail': typed_node_local(w[1], e)}]}), 'no declared open type')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and injection_line(d, e))
for who, want in (('the leaf reading', 'no class flow'), ('the prototype', 'the prototype says')):
    plant('an injection into a node reported as a class flow (%s)' % who, w,
          lambda e: e.update({'status': 'REJECTED', 'reasons': [{'code': 'UNSUPPORTED_TYPE', 'detail': typed_node_local(w[1], e), 'line': injection_line(w[1], e)}]}), want)
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and variant_param(d, e))
plant('a variant parameter reported open', w,
      lambda e: e.update({'status': 'REJECTED', 'reasons': [{'code': 'UNSUPPORTED_TYPE', 'detail': variant_param(w[1], e)}]}), 'no declared open type')
# M6-T4e's reviewer step before round 1: KS7's first form is gone ("A supported node is a type at every ordinary class boundary"), and a
# node constructor presented as an entry is UNSUPPORTED_TYPE of the node
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and typed_node_param(d, e))
plant('a node parameter refused (KS7\'s first form, the leaf reading)', w,
      lambda e: e.update({'status': 'REJECTED', 'reasons': [{'code': 'UNSUPPORTED_TYPE', 'detail': typed_node_param(w[1], e)}]}), 'no declared open type')
plant('a node parameter refused (KS7\'s first form, the prototype)', w, accepted_as_prototype(w, 'ks7'), 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and node_method(d, e))
plant('a node\'s own method refused (KS7\'s first form, the leaf reading)', w,
      lambda e: e.update({'status': 'REJECTED', 'reasons': [{'code': 'UNSUPPORTED_TYPE', 'detail': node_method(w[1], e)}]}), 'no declared open type')
plant('a node\'s own method refused (KS7\'s first form, the prototype)', w, accepted_as_prototype(w, 'ks7'), 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and node_ctor_entry(d, e) and rejected_as(e, node_ctor_entry(d, e)))
plant('a node constructor entry accepted (the leaf reading)', w,
      lambda e: e.update({'status': 'ACCEPTED', 'reasons': [], 'reads': [], 'writes': [], 'returns': {'kind': 'void', 'updated': []},
                          'assumes': ['clinit_ok', 'closed_world', 'no_stack_overflow', 'no_oom'], 'externals': [], 'callees': [], 'hazards': []}), 'is open by the second reading')
plant('a node constructor entry accepted (the prototype)', w,
      lambda e: e.update({'status': 'ACCEPTED', 'reasons': [], 'reads': [], 'writes': [], 'returns': {'kind': 'void', 'updated': []},
                          'assumes': ['clinit_ok', 'closed_world', 'no_stack_overflow', 'no_oom'], 'externals': [], 'callees': [], 'hazards': []}), 'the prototype says')
open_variant = lambda d, e: open_tree_class(d, e) and any(leaf16.cname(x['detail']) in tfacts(d).variants for x in e['reasons'])
open_node = lambda d, e: open_tree_class(d, e) and all(leaf16.cname(x['detail']) in tfacts(d).nodes for x in e['reasons'])
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and open_variant(d, e))
plant('a variant below a node with a field accepted', w, accepted_as_prototype(w, 'nodefield'), 'is open by the second reading')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and open_node(d, e))
plant('a node of a tree with an open variant accepted', w, accepted_as_prototype(w, 'below'), 'is open by the second reading')

# M6-T4e's reviewer step after the dry run: a variant's refusal at a node receiver (ownership 3.1, "Flow and narrowing": "Every other
# ordinary unequal-class flow retains UNSUPPORTED_TYPE:<destination descriptor> at its statement"; the receiver of a call is the argument
# for the selected variant method's `this`), on the first document with one: review/M6-T4e's Round4eJ#callOne once group B's activation
# writes its golden, Trees6's nodeCallsVariant before it. The reason moved off its flow's line (the prototype's comparison takes an
# UNSUPPORTED_TYPE-only refusal without its lines, judge16d's N1: the leaf reading's alone), the reason naming the receiver's node in place
# of the destination variant, the method accepted; and the reading that takes any such reason with a line as a flow does not see the
# first (the flow at the line is what reports it).
def tree_flow(d, e):
    """(descriptor, line) of the first reason of a rejected lifted method that is a flow into a typed class of a tree, or None"""
    if acc(e) or not lifted(d, e):
        return None
    t, tc = tfacts(d), tjudge(d)[0]
    for x in e['reasons']:
        n = leaf16.cname(x['detail']) if x['code'] == 'UNSUPPORTED_TYPE' and x.get('line') and leaf16.is_cls(x.get('detail', '')) else None
        if n in t.nodes | t.variants and tc.get(n) in ('value', 'owned'):
            return x['detail'], x['line']
    return None
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and tree_flow(d, e))
tf = tree_flow(w[1], w[2]['methods'][w[3]]) if w else None
off_flow = lambda e: [x.__setitem__('line', x['line'] + 1000) for x in e['reasons'] if (x.get('detail'), x.get('line')) == tf]
plant('a variant\'s refusal moved off its flow\'s line (the leaf reading)', w, off_flow, 'no class flow')
src_node = None
if w:
    m0 = mrec(w[1], w[2]['methods'][w[3]])
    src_node = next((p['type'] for p in m0.get('params', []) if leaf16.is_cls(p['type']) and leaf16.cname(p['type']) in tfacts(w[1]).nodes), None)
to_node = lambda e: [x.__setitem__('detail', src_node) for x in e['reasons'] if (x.get('detail'), x.get('line')) == tf]
plant('a variant\'s refusal naming the receiver\'s node, not the destination (the leaf reading)', w if src_node else None, to_node, 'no class flow')
plant('a variant\'s refusal naming the receiver\'s node, not the destination (the prototype)', w if src_node else None, to_node, 'the prototype says')
plant('a variant\'s refusal dropped: the node receiver into the variant\'s method accepted (the prototype)', w,
      lambda e: e.update({'status': 'ACCEPTED', 'reasons': [], 'reads': [], 'writes': [], 'returns': {'kind': 'value', 'updated': []},
                          'assumes': ['nonnull(p0)', 'clinit_ok', 'closed_world', 'no_stack_overflow', 'no_oom'], 'externals': [], 'callees': [], 'hazards': []}),
      'the prototype says')
if w:
    planted = copy.deepcopy(w[2])
    off_flow(planted['methods'][w[3]])
    trees6.ALT = 'flowany'
    try:
        got = [p for p in judge(w[0], w[1], planted, reading, collections.Counter()) if w[2]['methods'][w[3]]['id'] in p and 'no class flow' in p]
    finally:
        trees6.ALT = ''
    if got:
        fail('plant a variant\'s refusal moved off its flow\'s line, read with any line a flow: reported (%s), so the flow at the line does not decide it' % got[0][:160])
    else:
        ok('plant a variant\'s refusal moved off its flow\'s line, read with any line a flow (the reading the text rules out): not reported, so the flow at the line decides it')

def plant_tree_reading(name, alt, where, want):
    """the unplanted manifest against both readings with trees6.ALT = alt: reported on the method by the message `want`"""
    if where is None:
        fail('plant %s: no document has the shape it needs' % name)
        return
    rel, docj, manj, i = where
    mid = manj['methods'][i]['id']
    trees6.ALT = alt
    try:
        got = [p for p in judge(rel, docj, manj, reading, collections.Counter()) if mid in p]
    finally:
        trees6.ALT = ''
    if not any(want in p for p in got):
        fail('plant %s in %s %s: not reported (%s)' % (name, rel, mid, got[:1]))
    else:
        ok('plant %s in %s %s: reported (%s)' % (name, rel, mid, next(p for p in got if want in p)[len(rel) + len(mid) + 3:][:120]))
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and variant_param(d, e))
plant_tree_reading('the marks not read: a closed tree read as open (the leaf reading)', 'marks', w, 'is open by the second reading')
plant_tree_reading('the marks not read: a closed tree read as open (the prototype)', 'marks', w, 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and open_variant(d, e))
plant_tree_reading('a node\'s fields not read: an open tree read as closed (the leaf reading)', 'nodefield', w, 'no declared open type')
plant_tree_reading('a node\'s fields not read: an open tree read as closed (the prototype)', 'nodefield', w, 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and open_node(d, e))
plant_tree_reading('a node a type by the variants below it: an open tree read as closed (the leaf reading)', 'below', w, 'no declared open type')
plant_tree_reading('a node a type by the variants below it: an open tree read as closed (the prototype)', 'below', w, 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and node_only(d, e))
plant_tree_reading('no node trigger (the leaf reading)', 'nonode', w, 'the second reading does not')
plant_tree_reading('no node trigger (the prototype)', 'nonode', w, 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and node_only(d, e) and typed_node_local(d, e) and not has_test(d, e))
plant_tree_reading('M6-T4c\'s match trigger for the node trigger (the leaf reading)', 'match', w, 'the second reading does not')
plant_tree_reading('M6-T4c\'s match trigger for the node trigger (the prototype)', 'match', w, 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and typed_node_param(d, e))
plant_tree_reading('KS7\'s first form, a node parameter (the leaf reading)', 'ks7', w, 'is open by the second reading')
plant_tree_reading('KS7\'s first form, a node parameter (the prototype)', 'ks7', w, 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and node_field_param(d, e))
plant_tree_reading('a node-typed field open, M6-T4c\'s first form (the leaf reading)', 'nodefieldopen', w, 'is open by the second reading')
plant_tree_reading('a node-typed field open, M6-T4c\'s first form (the prototype)', 'nodefieldopen', w, 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and injection_line(d, e))
plant_tree_reading('no flow into a node (the prototype)', 'noflow', w, 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and tree_flow(d, e))
plant_tree_reading('M4\'s reading of a class flow alone, a flow into an open record (the leaf reading)', 'noflowtree', w, 'no class flow')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and any(x.get('k') == 'assign' and x.get('narrow') is True for x in own_walk(mrec(d, e).get('body', []))))
plant_tree_reading('a narrowing judged as an ordinary flow (the prototype)', 'nonarrow', w, 'the prototype says')
w = entries_where(lambda r, d, m, e: tree_doc(d) and readable(d) and acc(e) and node_only(d, e) and any(x.get('k') == 'test' for x in own_walk(mrec(d, e).get('body', []))) and typed_node_local(d, e))
plant_tree_reading('a test\'s operand a use (the prototype)', 'testuse', w, 'the prototype says')

# M5-T1d dry run: the M5 words of own5 (docs/ownership.md section 6 `statics`, section 8 item 6), each planted where the activation's goldens
# hold it; before the activation of M5-T1d no golden reads a static, and each plant is a note
activated = any('extracted_constants' in e.get('assumes', []) for _, _, m in docs for e in m['methods'])
reads_static = lambda d, e: own5.reads_static({x['id']: x for x in d['methods']}, e['id'])
static_rec = lambda d, e: bool(own5.statics_of(next(y for y in d['methods'] if y['id'] == e['id'])))
def plant5(name, where, change, want):
    if where is None and not activated:
        print('     note: plant %s waits for the activation of M5-T1d (no golden reads a static)' % name)
        return
    plant(name, where, change, want)
plant5('extracted_constants dropped',
       entries_where(lambda r, d, m, e: acc(e) and 'extracted_constants' in e['assumes'] and readable(d)),
       lambda e: e['assumes'].remove('extracted_constants'), 'the prototype says')
plant5('extracted_constants added beside a static read',
       entries_where(lambda r, d, m, e: acc(e) and 'extracted_constants' not in e['assumes'] and readable(d) and any(own5.statics_of(y) for y in d['methods'])),
       lambda e: e['assumes'].insert(e['assumes'].index('clinit_ok') + 1, 'extracted_constants'), 'the prototype says')
plant5('a write through a static table accepted',   # a lifted golden's, as before the document fixtures (their own two plants below)
       entries_where(lambda r, d, m, e: not acc(e) and lifted(d, e) and not r.startswith('document/') and {x['code'] for x in e['reasons']} == {'STATIC_ARRAY_WRITE'} and readable(d)),
       lambda e: e.update({'status': 'ACCEPTED', 'reads': [], 'writes': [], 'returns': {'kind': 'void', 'updated': []},
                           'assumes': ['clinit_ok', 'extracted_constants', 'no_stack_overflow', 'no_oom'], 'externals': [], 'callees': [], 'hazards': []}), 'the prototype says')
plant5('a returned static table accepted',
       entries_where(lambda r, d, m, e: not acc(e) and lifted(d, e) and static_rec(d, e) and {x['code'] for x in e['reasons']} == {'ALIAS_RETURN'} and readable(d)),
       lambda e: e.update({'status': 'ACCEPTED', 'reads': [], 'writes': [], 'returns': {'kind': 'fresh', 'updated': []},
                           'assumes': ['clinit_ok', 'extracted_constants', 'no_stack_overflow', 'no_oom'], 'externals': [], 'callees': [], 'hazards': []}), 'the prototype says')
# M6-G4's step on the review sets (2026-10-20): the document fixtures (docs/fixture-format.md section 15) hold stores through a table that
# no lifted golden has (L38 refuses them first): one through the table's own local on both arms of a join (one path: STATIC_ARRAY_WRITE),
# and one through a join of two tables (two paths: the use's AMBIGUOUS_PATH alone, since section 4's write rule gives a non-usable base
# no slot; own5.static_slot). Each direction planted.
doc_entry = lambda name: entries_where(lambda r, d, m, e: r.startswith('document/') and e['id'].endswith('#' + name))
plant('a document store through a table accepted (its STATIC_ARRAY_WRITE dropped)', doc_entry('joinSameTable(I)V'),
      lambda e: e.__setitem__('reasons', [x for x in e['reasons'] if x['code'] != 'STATIC_ARRAY_WRITE']), 'the prototype says')
plant('STATIC_ARRAY_WRITE added at a document store through a join of two tables', doc_entry('joinTwoTables(I)V'),
      lambda e: e['reasons'].append({'code': 'STATIC_ARRAY_WRITE', 'line': max(x['line'] for x in e['reasons'] if x['code'] == 'AMBIGUOUS_PATH')}),
      'the prototype says')

# M6-F5: section 3's class-name guard (tools/names6.py), found by its shape: a method refused with UNSUPPORTED_TYPE alone, no line, for a
# record that the guard refuses, or for one that the reading without the guard takes as plain (a field of such a class makes it open). Its
# manifest is planted as the acceptance that the prototype without the guard writes (the M4 text's reading), and each reading is planted
# with the guard after the fixed point, where it no longer reaches the containing class.
plain_reading = judge16d.Reading()
def guard_refused(d, e, direct):
    if acc(e) or not lifted(d, e) or not readable(d) or not e.get('reasons') or any(x['code'] != 'UNSUPPORTED_TYPE' or x.get('line') for x in e['reasons']):
        return False
    tc0 = plain_reading.type_classes({c['name']: c for c in d.get('classes', [])})
    for x in e['reasons']:
        n = leaf16.cname(x['detail']) if leaf16.is_cls(x.get('detail', '')) else None
        if n in tc0 and (not names6.spellable(n) if direct else (names6.spellable(n) and tc0[n] != 'open')):
            return True
    return False
def accepted_unguarded(where):
    if where is None:
        return lambda e: None
    with names6.unguarded(own):
        m4 = next(x for x in own.manifest(copy.deepcopy(where[1])) if x['id'] == where[2]['methods'][where[3]]['id'])
    def change(e):
        e.clear()
        e.update({'externals': [], 'hazards': [], **copy.deepcopy(m4)})
    return change
for direct, what in ((True, 'a class name the value format cannot spell'), (False, 'a class open through a field of such a class')):
    w = entries_where(lambda r, d, m, e: guard_refused(d, e, direct))
    plant('%s accepted (the leaf reading)' % what, w, accepted_unguarded(w), 'is open by the second reading')
    plant('%s accepted (the prototype)' % what, w, accepted_unguarded(w), 'the prototype says')
def plant_reading(name, where, late_reading, late_proto, want):
    """the unplanted manifest against a reading planted with the guard after the fixed point: reported on the method"""
    if where is None:
        fail('plant %s: no golden has the shape it needs' % name)
        return
    rel, docj, manj, i = where
    mid = manj['methods'][i]['id']
    was = own.Doc.classify
    if late_proto:
        own.Doc.classify = names6.late_classify(own._m4_classify)
    try:
        got = [p for p in judge(rel, docj, manj, names6.late_reading(judge16d.Reading)() if late_reading else reading, collections.Counter()) if mid in p]
    finally:
        own.Doc.classify = was
    if not any(want in p for p in got):
        fail('plant %s in %s %s: not reported (%s)' % (name, rel, mid, got[:1]))
    else:
        ok('plant %s in %s %s: reported (%s)' % (name, rel, mid, next(p for p in got if want in p)[len(rel) + len(mid) + 3:][:120]))
w = entries_where(lambda r, d, m, e: guard_refused(d, e, False))
plant_reading('the guard after the fixed point (the leaf reading)', w, True, False, 'no class flow')
plant_reading('the guard after the fixed point (the prototype)', w, False, True, 'the prototype says')

# M6-F1b's reviewer step: docs/ownership.md's object-methods (KD4, tools/objects6.py), where M6-F1b's KtDataClass holds it: a lifted
# instance hashCode()I whose body the prototype accepts (Tagged's, `= tag`) and its caller, each planted as the reading without the rule
# writes it; the reading without the rule and the reading that refuses a static hashCode()I (AllStaticLink's) too, on the unplanted goldens
def with_objects(alt, f):
    objects6.ALT = alt
    try:
        return f()
    finally:
        objects6.ALT = ''
def as_objects(where, alt):
    if where is None:
        return lambda e: None
    q = with_objects(alt, lambda: next(x for x in own.manifest(copy.deepcopy(where[1])) if x['id'] == where[2]['methods'][where[3]]['id']))
    def change(e):
        e.clear()
        e.update({'externals': [], 'hazards': [], **copy.deepcopy(q)})
    return change
def plant_objects_reading(name, alt, where, want):
    if where is None:
        fail('plant %s: no golden has the shape it needs' % name)
        return
    rel, docj, manj, i = where
    mid = manj['methods'][i]['id']
    got = with_objects(alt, lambda: [p for p in judge(rel, docj, manj, reading, collections.Counter()) if p.startswith('%s %s:' % (rel, mid))])
    if not any(want in p for p in got):
        fail('plant %s in %s %s: not reported (%s)' % (name, rel, mid, got[:1]))
    else:
        ok('plant %s in %s %s: reported (%s)' % (name, rel, mid, next(p for p in got if want in p)[len(rel) + len(mid) + 3:][:120]))
object_entry = lambda d, e: readable(d) and [x.get('code') for x in e.get('reasons', [])] == ['OBJECT_METHOD'] and e['id'].endswith('#hashCode()I')
w = entries_where(lambda r, d, m, e: object_entry(d, e))
plant('an instance hashCode()I accepted (the reading before KD4)', w, as_objects(w, 'off'), 'the prototype says')
plant_objects_reading('no object-methods rule (the prototype)', 'off', w, 'the prototype says')
w = entries_where(lambda r, d, m, e: readable(d) and e['status'] == 'REJECTED' and any(
    x.get('code') == 'UNKNOWN_EXTERNAL' and any(object_entry(d, y) and y['id'] == x.get('detail') for y in m['methods']) for x in e.get('reasons', [])))
plant('a caller of an instance hashCode()I accepted (the reading before KD4)', w, as_objects(w, 'off'), 'the prototype says')
w = entries_where(lambda r, d, m, e: readable(d) and e['status'] == 'ACCEPTED' and e['id'].endswith('#hashCode()I')
                  and len(mrec(d, e)['params']) == 0)
plant_objects_reading('a static hashCode()I refused too (the prototype)', 'static', w, 'the prototype says')

# ---------------------------------------------------------------- 3. (--deep) the heap against the model
if deep:
    # M12-S4: the runner is M4's; M6's nullable references and nodes of closed trees are read over it (tools/values6.py), so that the
    # accepted methods of those shapes are judged against the heap as the others are, and none is left out
    import values6                                     # noqa: E402
    values6.install(judge16d.diffrun, sys.modules['model'], trees6)
    rng = random.Random(20261008)
    hs = collections.Counter()
    before = judge16d.fails
    for rel, docj, manj in docs:
        lines = {e['id']: line_of(e) for e in manj['methods']}
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            judge16d.heap_doc(rel, copy.deepcopy(docj), lines, reading, 20, rng, hs)
        for l in buf.getvalue().split('\n'):
            if l.startswith('FAIL '):
                print(l)
    # M12-S4, the power of values6's two shapes: under each reading the texts rule out (M4's own three, and a node read as its first
    # variant), the heap check reports the golden that has the shape; the findings of these runs are not counted
    held = judge16d.fails
    for alt, rel0, want in (('unset', 'kotlinc/kotlin/ownership/OwnKtNullableField', ': CTOR RESULT heap='),
                            ('nullret', 'kotlinc/kotlin/ownership/OwnNullReturn', ': NOT IN MODEL (null returned)'),
                            ('project', 'javac/java/spec/ObjSealedResult', ': RESULT heap='),
                            ('first', 'javac/java/spec/ObjSealedResult', ': RESULT heap=')):
        hit = [d for d in docs if d[0] == rel0]
        if not hit:
            fail('deep: plant %s of the value shapes: no golden %s' % (alt, rel0)); continue
        buf = io.StringIO(); values6.ALT = alt
        try:
            with contextlib.redirect_stdout(buf):
                judge16d.heap_doc(rel0, copy.deepcopy(hit[0][1]), {e['id']: line_of(e) for e in hit[0][2]['methods']}, reading, 20, random.Random(7), collections.Counter())
        finally:
            values6.ALT = ''
        seen = [l for l in buf.getvalue().split('\n') if l.startswith('FAIL ') and want in l]
        if seen: ok('deep: plant %s (values6: a reading of a nullable reference or of a node that the texts rule out) is reported on %s: %d line(s)' % (alt, rel0, len(seen)))
        else: fail('deep: plant %s (values6) is not reported on %s' % (alt, rel0))
    judge16d.fails = held
    if judge16d.fails != before:
        fails += judge16d.fails - before
    else:
        ok('deep: the heap against the value model with the manifests\' write-backs, 20 inputs: %d accepted methods, %d the interpreters cannot run, '
           '%d runs that met an outside object (%d unlisted), %d forced places of a leaf class' % (
               hs['heap_methods'], hs['heap_errors'], hs['out_runs'], hs['out_unlisted'], hs['forced']))
print('M4-T2a goldens: %d failures' % fails)
sys.exit(1 if fails else 0)
