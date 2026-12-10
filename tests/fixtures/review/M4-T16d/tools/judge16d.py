"""The judge of tests/fixtures/review/M4-T16d (the checker for leaf classes, frontend/own; docs/reviews/M4-T16d.md). Not product code.

The product is run by the M4-T2b set's driver (tools/Judge2b.java there: OwnChecker.check, the validator first, one JVM per batch), whose
lines carry the verdict, the reasons, the lists and the words of each method.

usage: python3 judge16d.py [--update] [--deep] [--quiet] [--variant V] <set dir> <work dir> <classpath>
  1. probes   tools/probes16d.py's documents through the product: no INVALID, CRASH, DRIFT, STOP or NOMANIFEST line; every expectation
              (the M4-T2b set's compare2b.py: an ACCEPT field by field, `closed_world` in `assumes` included; a REJECT as codes and
              details); the lines are expected/probes.txt byte for byte (--update writes it).
  2. cases    the 75 methods of the M4-T16c set's cases (tools/cases16.py there: the routes of the leaf rule that its fixtures mirror)
              in one document, made valid as the probes are (rule-4 records kept): each of that set's expectations (verdict, codes,
              reads, writes, result kind, `cw` or `!cw`) against the product; the lines are expected/cases.txt byte for byte.
  3. reading  the M4-T16c set's second reading of the text (tools/leaf16.py there; its walker extended here to `switch`, `block` and
              outlines) on every document of 1, 2 and 4: for each method the product accepts, `closed_world` is in `assumes` exactly
              when the reading lists it; for each method, every open class among its parameters, result, locals and constants is an
              UNSUPPORTED_TYPE of the product's line. And the prototype (docs/notes/ownership-m4/own.py) on every document it reads:
              the product's line is the prototype's (reads, writes, result kind, assumes; a REJECT's reasons).
  4. random   documents of the prototype's generator in its leaf profile (gen.py, GEN_PROFILE=leaf: some of its five classes of kind
              `class`, one of them sometimes with a subclass record that no method names), made valid with rule-4 records kept:
              3 on each, and a summary (how many documents have such a record, how many methods list the word for a leaf class
              alone). 60 documents in the gate, 1000 under --deep.
  5. heap     every method that the product accepts, in every document the prototype's interpreters read (no `noproto` or
              `nomodel` probe), on the JVM's heap (heap.py) and in the value model (model.py) with the product's write-backs, by the
              author's runner (diffrun.check_method) with the product's verdicts: its inputs put objects of classes outside the
              analysed classes (`C$Out`) where a leaf class is declared, so a run that meets one and a manifest without
              `closed_world` is UNLISTED, the adversarial question of M4-T16c's review; every other difference is a failure too. And
              the forced run: every place of a leaf class's type reachable at entry (the receiver of a leaf class's constructor
              included) is a place where such an object can be met, so the method must list the word.
--variant V reads with one of leaf16.VARIANTS instead of the text: some check must then fail (run.sh's power check).
--reuse reads the product's lines that the last run left in <work dir> (product.txt, cases-product.txt) instead of running the driver;
--no-random and --no-heap leave out 4 and 5 (run.sh reads the variants so, on the probes and the cases).
--power-heap runs 1, 2 and 5 on the probes and the cases only, against a planted product (run.sh puts plants16d.py's `noLeafTrigger`
first on the class path): it exits 0 when the heap check sees the plant (runs that meet an outside object without the word, and
forced places in methods without it), 1 when it does not.
exit 1 on any failure."""
import collections, copy, json, os, random, re, subprocess, sys
from types import SimpleNamespace
sys.dont_write_bytecode = True
here = os.path.dirname(os.path.abspath(__file__))
root = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(here, '..', '..', '..', '..', '..'))
T2B = os.path.join(root, 'tests', 'fixtures', 'review', 'M4-T2b', 'tools')
T16C = os.path.join(root, 'tests', 'fixtures', 'review', 'M4-T16c', 'tools')
sys.path.insert(0, here); sys.path.insert(0, T2B); sys.path.insert(0, T16C)
os.environ['GEN_PROFILE'] = 'leaf'                     # before gen is imported (its profile is read at import)
import docs2b                                          # noqa: E402  (puts the prototype on the path and patches its interpreters)
import own, diffrun, leaf16                            # noqa: E402
import own6                                            # noqa: E402  (M6-T1e reviewer step: docs/ownership.md's KN4 over the prototype)
own6.install(own)
from heap import Obj                                   # noqa: E402

JVM = ['java', '-XX:ActiveProcessorCount=1', '-XX:TieredStopAtLevel=1', '-XX:+UseSerialGC', '-XX:-UsePerfData', '-Xss64m']
fails = 0
def fail(msg):
    global fails
    fails += 1
    print('FAIL ' + msg)

def driver(cp, d):
    p = subprocess.run(JVM + ['-cp', cp, 'achates.own.Judge2b', d], capture_output=True, text=True)
    return p.returncode, p.stdout, p.stderr

# ---------------------------------------------------------------- documents made valid, the rule-4 records kept
def keep_rule4(d, universe):
    """docs2b.fix(d), then the class records that V-CLS-2 reaches with rule 4 of the class set (docs/ir-spec.md 2.6): a record whose super is
    a reached record of kind `class` is in the document although no method names it (docs2b.fix cuts it, and its superclass would look like a
    leaf class). `universe`: the records of the builder's document, before the fix."""
    by = {k['name']: k for k in universe}
    d = docs2b.fix(d)
    named = set()
    docs2b.names_in(d['methods'], named)
    reached, work = set(), [n for n in named if n in by]
    while work:
        n = work.pop()
        if n in reached:
            continue
        reached.add(n)
        k = by[n]
        if k['super'] in by:
            work.append(k['super'])
        for f in k['fields']:
            t = f['type']
            if t.startswith('L') and t[1:-1].replace('/', '.') in by:
                work.append(t[1:-1].replace('/', '.'))
        if k['kind'] == 'class':
            work += [s['name'] for s in universe if s['super'] == n]
    d['classes'] = [copy.deepcopy(by[n]) for n in sorted(reached, key=lambda x: x.encode())]
    if not d['classes']:
        del d['classes']
    return d

# ---------------------------------------------------------------- the second reading, with a walker of every container
class Reading(leaf16.Reading):
    """leaf16.Reading (M4-T16c's second reading), its two walkers over every statement list: `then`, `else`, a loop's and a block's body,
    a switch's cases and default, and the outlines of the method (docs/ownership.md section 8, "Callees": the body and the bodies of its
    outlines; item 7: each `new`). The rest is leaf16's."""
    @staticmethod
    def _lists(st):
        k = st['k']
        if k == 'if': return [st['then'], st['else']]
        if k in ('loop', 'block'): return [st['body']]
        if k == 'switch': return [cs['body'] for cs in st['cases']] + [st['default']]
        return []
    @classmethod
    def _walk(cls, m, fn):
        def walk(b):
            for st in b:
                fn(st)
                for l in cls._lists(st): walk(l)
        walk(m['body'])
        for o in m.get('outlines', []): walk(o['body'])
    @classmethod
    def calls_of(cls, m):
        out = []
        def one(st):
            if st['k'] == 'call': out.append(st['target'])
            elif st['k'] == 'assign' and st['value']['k'] == 'call': out.append(st['value']['target'])
        cls._walk(m, one); return out
    @classmethod
    def news_of(cls, m):
        out = []
        cls._walk(m, lambda st: out.append(st['value']['class']) if st['k'] == 'assign' and st['value']['k'] == 'new' else None)
        return out
    def closure(s, ms, mid):
        if s.v == 'no-callees': return [mid]
        out = []; todo = [mid]
        while todo:
            x = todo.pop(0)
            if x in out or x not in ms or 'refused' in ms[x]: continue
            out.append(x)
            if s.v == 'direct-callees' and x != mid: continue
            todo += s.calls_of(ms[x])
        return out
    @staticmethod
    def news(body):
        return []   # leaf16's walker of the body alone: the news are added by names() below, from every container
    def names(s, cls, ms, mids):
        N = leaf16.Reading.names(s, cls, ms, mids)
        if s.v != 'no-new':
            extra = set()
            for mid in mids: extra.update(s.news_of(ms[mid]))
            if extra - N:
                N |= extra
                if s.v != 'no-fields':
                    todo = list(extra)
                    while todo:
                        c = todo.pop()
                        for f in cls.get(c, {'fields': []})['fields']:
                            if leaf16.is_cls(f['type']) and leaf16.cname(f['type']) not in N: N.add(leaf16.cname(f['type'])); todo.append(leaf16.cname(f['type']))
        return N
    def has_cha(s, ms, mids):
        for mid in mids:
            hit = []
            def one(st):
                if st['k'] == 'call' and st.get('dispatch') == 'cha': hit.append(1)
                if st['k'] == 'assign' and st['value']['k'] == 'call' and st['value'].get('dispatch') == 'cha': hit.append(1)
            s._walk(ms[mid], one)
            if hit: return True
        return False
    def open_descriptors(s, docj, tc, mid):
        m = next(x for x in docj['methods'] if x['id'] == mid)
        ts = [p['type'] for p in m['params']] + [m['ret']['type']] + [l['type'] for l in m['locals']]
        consts = []
        def walk(x):
            if isinstance(x, dict):
                if x.get('k') == 'const' and leaf16.is_cls(x.get('type', '')): consts.append(x['type'])
                for v in x.values(): walk(v)
            elif isinstance(x, list):
                for v in x: walk(v)
        walk(m['body']); walk(m.get('outlines', []))
        return sorted({t for t in ts + consts if leaf16.is_cls(t) and tc.get(leaf16.cname(t), 'open') == 'open'})

# ---------------------------------------------------------------- the product's lines
def parse(text):
    """the driver's output -> {doc: {id: line}}, {doc: [doc-level lines]}"""
    by, docl = {}, {}
    for l in text.split('\n'):
        ps = l.split(' ', 2)
        if len(ps) < 2 or ps[1] in ('FACTS',):
            continue
        if ps[1] in ('UNNAMED', 'NOMANIFEST', 'CRASH', 'INVALID', 'STOP', 'DRIFT') or len(ps) < 3:
            docl.setdefault(ps[0], []).append(' '.join(ps[1:]))
            continue
        by.setdefault(ps[0], {})[ps[1]] = ps[2]
    return by, docl

ASSUMES = re.compile(r'ACCEPT reads=\[(.*?)\] writes=\[(.*?)\] ret=(\S+) assumes=\[(.*?)\]')
def res_of(lines):
    """{id: line} -> {id: namespace} for the accepted methods: what diffrun and the value model read of a verdict"""
    out = {}
    for mid, line in lines.items():
        m = ASSUMES.match(line)
        if m:
            out[mid] = SimpleNamespace(status='ACCEPTED', writes=[x for x in m.group(2).split(', ') if x],
                                             closed_world='closed_world' in m.group(4).split(', '))
    return out

def ut_details(line):
    if not line.startswith('REJECT'):
        return set()
    return {re.sub(r'@\d+$', '', e)[len('UNSUPPORTED_TYPE:'):] for e in line[line.index('[') + 1:line.index(']')].split(', ') if e.startswith('UNSUPPORTED_TYPE:')}

def doc_lines(label, docl, allow=('UNNAMED',)):
    """a document-level line of the driver is a failure, but UNNAMED (the driver's mirror of OwnChecker.run for overloads that FunctionNames
    cannot name before M4-T4a; the methods' lines follow it)"""
    for name, ls in sorted(docl.items()):
        for l in ls:
            if not any(l.startswith(a) for a in allow):
                fail('%s %s: %s' % (label, name, l[:300]))

# ---------------------------------------------------------------- 3. the second reading and the prototype on one document
def judge_doc(label, docj, lines, reading, stats, proto=True):
    tc, mine = reading.judge(docj)
    for m in docj['methods']:
        mid = m['id']
        if 'refused' in m or mid not in lines:
            continue
        line = lines[mid]
        stats['methods'] += 1
        cw, cha, nl, N = mine[mid]
        if line.startswith('ACCEPT'):
            stats['accepted'] += 1
            got = 'closed_world' in ASSUMES.match(line).group(4).split(', ')
            if got: stats['cw'] += 1
            if nl and not cha: stats['leaf_only'] += 1
            if got != cw:
                fail('%s %s: the product %s closed_world, the second reading %s (N=%s, cha=%s)' % (label, mid, 'lists' if got else 'lacks', 'lists it' if cw else 'does not', sorted(N), cha))
        opens = reading.open_descriptors(docj, tc, mid)
        have = ut_details(line)
        for d in opens:
            if d not in have:
                fail('%s %s: %s is open by the second reading, and the product says %s' % (label, mid, d, line[:200]))
        # and the other way: a reason UNSUPPORTED_TYPE names an open class, but for a flow between two classes (section 3, "Class flow"),
        # whose descriptor is that of the place; the one probe with a flow says so in its name
        for d in sorted(have - set(opens)):
            if 'flow' in label:
                stats['flow'] += 1
            else:
                fail('%s %s: the product says UNSUPPORTED_TYPE:%s, and the second reading takes %s as %s' % (label, mid, d, d, tc.get(leaf16.cname(d), 'no record')))
    if not proto:
        stats['noproto'] += 1
        return
    pl = docs2b.proto_lines(own, docj)
    if pl is None:
        stats['unread'] += 1
        return
    for mid, line in sorted(lines.items()):
        h, q = docs2b.head(line), pl.get(mid) or ''
        if h == q:
            stats['proto_same'] += 1
        elif n1(h, q):
            stats['proto_n1'] += 1
        elif n1_callee(docj, lines, mid, h, q, reading):
            stats['proto_n1_callee'] += 1
        else:
            fail('%s %s: the product says %s; the prototype says %s' % (label, mid, h[:300], q[:300]))

def n1_callee(docj, lines, mid, product, prototype, reading):
    """N1 seen from a caller: a callee, directly or not, names an open class, so the product computes no summary for it (it stays empty)
    and the prototype does, and a call is then judged against two different summaries: the reasons of the two sides differ (an
    ALIAS_ARGS at the call, or UNKNOWN_EXTERNAL alone where the prototype finds a reason of its own). Both sides reject, and must:
    a method whose callee leaves S* leaves it too (section 8, "Callees"). So the closure of its callees must hold a method whose
    product line is UNSUPPORTED_TYPE alone, and both lines must be REJECT."""
    if not (product.startswith('REJECT [') and prototype.startswith('REJECT [')):
        return False
    ms = {m['id']: m for m in docj['methods']}
    for x in reading.closure(ms, mid)[1:]:
        l = lines.get(x, '')
        if l.startswith('REJECT [') and all(e.startswith('UNSUPPORTED_TYPE:') for e in l[l.index('[') + 1:l.index(']')].split(', ') if e):
            return True
    return False

def n1(product, prototype):
    """N1 of docs/reviews/M4-T1d.md (a standing note there): a method that names an open class is UNSUPPORTED_TYPE alone in the product,
    which runs no analysis over it, and the prototype adds the reasons of its rules. The same UNSUPPORTED_TYPE details on both sides."""
    def reasons(l):
        return [re.sub(r'@\d+$', '', e) for e in l[l.index('[') + 1:l.rindex(']')].split(', ') if e] if l.startswith('REJECT') else None
    p, q = reasons(product), reasons(prototype)
    if p is None or q is None or not p or not all(e.startswith('UNSUPPORTED_TYPE:') for e in p):
        return False
    return set(p) == {e for e in q if e.startswith('UNSUPPORTED_TYPE:')}

# ---------------------------------------------------------------- 5. the heap against the model, with outside objects
def leaf_places(D, reading, t, path, acc, depth=0):
    if not leaf16.is_cls(t) or depth > 4: return
    cn = leaf16.cname(t)
    if cn not in D.cls: return
    if reading.leaf_class(D.cls, D.cls[cn]): acc.append((path, cn))
    for f in D.cls[cn]['fields']: leaf_places(D, reading, f['type'], path + (f['name'],), acc, depth + 1)

def heap_doc(label, docj, lines, reading, n_in, rng, stats):
    D = own.Doc(docj)
    res = res_of(lines)
    for mid in sorted(res):
        m = D.methods[mid]
        is_ctor = mid.split('#')[1].startswith('<init>')
        if is_ctor and not (m['params'] and m['params'][0]['name'] == 'this' and len(m['params']) == len(leaf16.desc_params(mid)) + 1):
            continue   # a static `<init>` is no constructor (docs/ir-spec.md 2.3); diffrun would take it for one
        stats['heap_methods'] += 1
        # the forced places: a leaf class's type at entry, the receiver of a leaf class's constructor
        for k, p in enumerate(m['params']):
            acc = []
            if is_ctor and k == 0:
                if reading.leaf_class(D.cls, D.cls[leaf16.cname(p['type'])]): acc.append(((), leaf16.cname(p['type'])))
            else:
                leaf_places(D, reading, p['type'], (), acc)
            for path, cn in acc:
                stats['forced'] += 1
                if not res[mid].closed_world:
                    stats['forced_unlisted'] += 1
                    fail('%s %s: an object of %s$Out at %s%s, a class outside the analysed classes below the leaf class %s, is met by the activation, and the manifest lacks closed_world' % (
                        label, mid, cn, p['name'], ''.join('.' + x for x in path), cn))
        before = dict(diffrun.STATS)
        try:
            found = diffrun.check_method(D, res, mid, rng, n_in)
        except Exception as e:   # an interpreter that cannot run the method: counted, never silent
            stats['heap_errors'] += 1
            print('   %s %s: the interpreters cannot run it (%s: %s)' % (label, mid, type(e).__name__, str(e)[:120]))
            continue
        for f in found:
            fail('%s %s: %s' % (label, mid, f[:400]))
        for k in ('out_runs', 'out_unlisted', 'out_listed_differ', 'out_listed_same'):
            stats[k] += diffrun.STATS[k] - before.get(k, 0)

# ---------------------------------------------------------------- main
def pin(path, body, update, what):
    if update:
        open(path, 'w').write(body); print('wrote', path); return
    old = open(path).read() if os.path.exists(path) else ''
    if old == body:
        print('ok   %s: %d lines, byte for byte' % (what, len([l for l in body.split('\n') if l])))
        return
    fail('%s differs from %s:' % (what, os.path.relpath(path)))
    o, n = old.split('\n'), body.split('\n'); shown = 0
    for a, b in zip(o, n):
        if a != b and shown < 6:
            print('   pin: ' + a[:240]); print('   got: ' + b[:240]); shown += 1
    if len(o) != len(n): print('   %d lines in the pin, %d in the product' % (len(o), len(n)))

def cases16_expect(e):
    """an expectation of the M4-T16c set (`ACCEPT reads=['c'] writes=[] ret=value cw`, `REJECT [CODE:detail`) -> a predicate on the product's line"""
    if e.startswith('REJECT'):
        want = e[len('REJECT ['):]
        return lambda l: l.startswith('REJECT [') and any(re.sub(r'@\d+$', '', x).startswith(want) for x in l[l.index('[') + 1:l.index(']')].split(', '))
    m = re.match(r"ACCEPT reads=\[(.*?)\] writes=\[(.*?)\] ret=(\S+) (!?cw)$", e)
    reads = ', '.join(x.strip("'") for x in m.group(1).split(', ') if x)
    writes = ', '.join(x.strip("'") for x in m.group(2).split(', ') if x)
    def ok(l):
        g = ASSUMES.match(l)
        return bool(g) and g.group(1) == reads and g.group(2) == writes and g.group(3) == m.group(3) and (('closed_world' in g.group(4).split(', ')) == (m.group(4) == 'cw'))
    return ok

def main():
    argv = sys.argv[1:]; update = deep = quiet = power = reuse = no_random = no_heap = False; variant = ''
    while argv and argv[0].startswith('--'):
        a = argv.pop(0)
        if a == '--update': update = True
        elif a == '--deep': deep = True
        elif a == '--quiet': quiet = True
        elif a == '--variant': variant = argv.pop(0)
        elif a == '--power-heap': power = quiet = True
        elif a == '--reuse': reuse = True
        elif a == '--no-random': no_random = True
        elif a == '--no-heap': no_heap = True
        else: raise SystemExit('unknown option ' + a)
    setdir, work, cp = argv
    reading = Reading(variant)
    stats = collections.Counter()
    n_in = 8 if deep else 4
    # ---- 1. the probes
    probes = os.path.join(work, 'probes'); os.makedirs(probes, exist_ok=True)
    if reuse:
        out = open(os.path.join(work, 'product.txt')).read()
    else:
        subprocess.run([sys.executable, os.path.join(here, 'probes16d.py'), probes], check=True, stdout=subprocess.DEVNULL)
        rc, out, err = driver(cp, probes)
        if rc != 0:
            fail('the driver exited %d on the probes: %s' % (rc, err[-600:])); return 1
        open(os.path.join(work, 'product.txt'), 'w').write(out)
    by, docl = parse(out)
    doc_lines('probe', docl)
    q = subprocess.run([sys.executable, os.path.join(T2B, 'compare2b.py'), os.path.join(probes, 'expect.txt'), os.path.join(work, 'product.txt')], capture_output=True, text=True)
    for l in q.stdout.split('\n'):
        if l.startswith('FAIL') or l.startswith('   ') or (not quiet and l.startswith('ok')): print(l)
    print('   probes: ' + q.stdout.strip().split('\n')[-1])
    if q.returncode != 0: fail('the expectations of tools/probes16d.py (above)')
    if not variant and not power: pin(os.path.join(setdir, 'expected', 'probes.txt'), out, update, 'the probes\' lines')
    pdocs = {f[:-len('.ir.json')]: json.load(open(os.path.join(probes, f))) for f in sorted(os.listdir(probes)) if f.endswith('.ir.json')}
    # ---- 2. the M4-T16c set's cases
    import cases16
    docs2b.reset_lines()
    cdoc, cexp = cases16.build()
    cdir = os.path.join(work, 'cases'); os.makedirs(cdir, exist_ok=True)
    cdoc = keep_rule4(cdoc, cdoc.get('classes', []))
    if reuse:
        cout = open(os.path.join(work, 'cases-product.txt')).read()
    else:
        json.dump(cdoc, open(os.path.join(cdir, 'cases16.ir.json'), 'w'), indent=1)
        rc, cout, err = driver(cp, cdir)
        if rc != 0:
            fail('the driver exited %d on the cases: %s' % (rc, err[-600:])); return 1
        open(os.path.join(work, 'cases-product.txt'), 'w').write(cout)
    cby, cdocl = parse(cout)
    doc_lines('cases', cdocl)
    clines = cby.get('cases16', {})
    bad = 0
    for mid, e in sorted(cexp.items()):
        if mid not in clines or not cases16_expect(e)(clines[mid]):
            bad += 1; fail('case %s: want %s, the product says %s' % (mid, e, clines.get(mid)))
    print('%s   cases: %d methods of the M4-T16c set, %d as its expectations say' % ('ok' if not bad else 'FAIL', len(cexp), len(cexp) - bad))
    if not variant and not power: pin(os.path.join(setdir, 'expected', 'cases.txt'), cout, update, 'the cases\' lines')
    # ---- 3. the second reading and the prototype on the probes and the cases
    for name, d in sorted(pdocs.items()):
        judge_doc('probe ' + name, d, by.get(name, {}), reading, stats, proto='noproto' not in name)
    judge_doc('cases', cdoc, clines, reading, stats)
    print('   reading: %d methods, %d accepted, %d with closed_world (%d for a leaf class alone); the prototype gives the same line on %d, N1 on %d (%d documents it cannot read, %d `noproto` probes not given to it)' % (
        stats['methods'], stats['accepted'], stats['cw'], stats['leaf_only'], stats['proto_same'], stats['proto_n1'], stats['unread'], stats['noproto']))
    # ---- 5. the heap on the probes and the cases
    hs = collections.Counter(); rng = random.Random(16)
    for name, d in sorted(pdocs.items()) if not no_heap else ():
        if 'noproto' in name or 'nomodel' in name: continue
        heap_doc('probe ' + name, d, by.get(name, {}), reading, 12, rng, hs)
    if not no_heap: heap_doc('cases', cdoc, clines, reading, 12, rng, hs)
    print('   heap (probes, cases): %(heap_methods)d accepted methods, 12 inputs each; %(out_runs)d runs met an object of a class outside, %(out_unlisted)d without the word; %(forced)d forced places, %(forced_unlisted)d in a method without the word; %(heap_errors)d methods the interpreters cannot run' % hs)
    if power:
        print('power-heap: %d runs without the word, %d forced places without it' % (hs['out_unlisted'], hs['forced_unlisted']))
        return 0 if hs['out_unlisted'] and hs['forced_unlisted'] else 1
    if no_random:
        print('M4-T16d judge: %d probe documents, %d failures%s (no random documents)' % (len(pdocs), fails, ' (variant %s)' % variant if variant else ''))
        return 1 if fails else 0
    # ---- 4. random documents of the leaf profile
    import gen
    count = 1000 if deep else 60
    rnd = os.path.join(work, 'random'); os.makedirs(rnd, exist_ok=True)
    rs = collections.Counter()
    for i in range(count):
        docs2b.reset_lines()
        g = gen.gen_doc(20261006 + i)
        d = keep_rule4(g, g.get('classes', []))
        names = set(); docs2b.names_in(d['methods'], names)
        if any(c['super'] in {x['name'] for x in d.get('classes', [])} and c['name'] not in names for c in d.get('classes', [])):
            rs['with_unnamed_sub'] += 1
        json.dump(d, open(os.path.join(rnd, 'g%05d.ir.json' % i), 'w'))
    rc, rout, err = driver(cp, rnd)
    if rc != 0:
        fail('the driver exited %d on the random documents: %s' % (rc, err[-600:])); return 1
    rby, rdocl = parse(rout)
    invalid = 0
    for name, ls in sorted(rdocl.items()):
        for l in ls:
            if l.startswith('INVALID V-ASG-1'): invalid += 1   # the generator's own slip (M4-T2b's note): not judged
            elif not l.startswith('UNNAMED'): fail('random %s: %s' % (name, l[:300]))
    if invalid > count // 10: fail('%d of %d random documents are invalid' % (invalid, count))
    before = fails
    rhs = collections.Counter(); rrng = random.Random(1006)
    for f in sorted(os.listdir(rnd)):
        name = f[:-len('.ir.json')]
        if name not in rby: continue
        d = json.load(open(os.path.join(rnd, f)))
        rs['docs'] += 1
        judge_doc('random ' + name, d, rby[name], reading, rs)
        heap_doc('random ' + name, d, rby[name], reading, n_in, rrng, rhs)
        if fails - before > 20:
            print('... more than 20 failures on the random documents, stopping'); break
    print('%s   random: %d documents of the leaf profile (%d invalid, the generator\'s; %d with a subclass record that no method names), %d methods, %d accepted, %d with closed_world (%d for a leaf class alone); the prototype gives the same line on %d, N1 on %d, N1 through a callee\'s summary on %d' % (
        'ok' if fails == before else 'FAIL', rs['docs'], invalid, rs['with_unnamed_sub'], rs['methods'], rs['accepted'], rs['cw'], rs['leaf_only'], rs['proto_same'], rs['proto_n1'], rs['proto_n1_callee']))
    print('   heap (random): %(heap_methods)d accepted methods; %(out_runs)d runs met an object of a class outside, %(out_unlisted)d without the word; %(forced)d forced places, %(forced_unlisted)d in a method without the word; %(heap_errors)d methods the interpreters cannot run' % rhs)
    if hs['heap_errors'] or rhs['heap_errors']:
        fail('the interpreters could not run %d accepted methods (above)' % (hs['heap_errors'] + rhs['heap_errors']))
    print('M4-T16d judge: %d probe documents, %d failures%s' % (len(pdocs), fails, ' (variant %s)' % variant if variant else ''))
    return 1 if fails else 0

if __name__ == '__main__':
    sys.exit(main())
