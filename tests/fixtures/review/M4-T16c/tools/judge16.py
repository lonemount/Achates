"""The judge of tests/fixtures/review/M4-T16c (docs/ownership.md, the leaf rule; docs/reviews/M4-T16c.md).

usage: python3 judge16.py [--inputs N] [--random FIRST COUNT] [--variant V] [--update] <set dir>
  cases    the reviewer's IR cases (cases16.py) through the author's prototype (docs/notes/ownership-m4/own.py): each line of
           expected/cases.txt byte for byte (the prototype's verdict, reads, writes, result kind, and the second reading's
           N, cha and leaf); each reviewer expectation (ACCEPT/REJECT, codes, `cw`/`!cw`); the second reading (leaf16.py)
           against the prototype on every method (closed_world, its two triggers) and every record (value/owned/open), and
           on the type-classes rule (an open class among a method's parameters, result and locals is reported, and every
           UNSUPPORTED_TYPE detail names an open class)
  headers  the header parts of the fixture files of the set against the prototype's verdicts of their mirrors
  heap     for every accepted case method, the author's heap-against-model run with objects of analysed and outside subclasses
           (diffrun.py: an outside object met by a method that lacks the word is `UNLISTED`), and the reviewer's forced run:
           every place of a leaf class's type that is reachable from the arguments at entry (and the receiver of a leaf class's
           constructor) holds, in turn, an object of a class outside the analysed classes; the method must list the word, and
           the heap and the model are compared on that run and counted
  random   COUNT random documents of the leaf profile (gen.py, GEN_PROFILE=leaf) from FIRST: the second reading against the
           prototype, as in `cases`; a summary line that run.sh pins in expected/random.txt
--variant V reads with one of leaf16.VARIANTS instead of the text (for the power check: the judge must then fail);
OWN_MUT=<fault> switches on one of the prototype's planted faults (the judge must then fail too). exit 1 on any failure."""
import os, sys, random, collections
here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, here)
root = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(here, '..', '..', '..', '..', '..'))
proto = os.path.join(root, 'docs', 'notes', 'ownership-m4')
sys.path.insert(0, proto)
os.environ['GEN_PROFILE'] = os.environ.get('GEN_PROFILE', 'leaf')
import own, diffrun, leaf16, cases16
from irdsl import *
from heap import HeapVM, Obj, Arr, Throw, Timeout, canon
from model import ModelVM, NotInModel, h2t, tcanon

fails = []
def fail(msg): fails.append(msg); print('FAIL ' + msg)

def fmt_proto(r):
    """the prototype's line, as own.fmt writes it, with the lines of the reasons dropped (they are the builder's line counter)"""
    if r.status == 'REJECTED':
        return 'REJECT [%s]' % ', '.join(sorted({'%s%s' % (c, ':' + d if d else '') for c, d, l in r.reasons}))
    return own.fmt(r)

def expect_ok(got, r, e):
    if e.endswith(' !cw'): return got.startswith(e[:-4]) and not r.closed_world
    if e.endswith(' cw'): return got.startswith(e[:-3]) and r.closed_world
    return got.startswith(e)

def compare(doc, D, res, reading, label, stats):
    """the second reading against the prototype on one document; -> the number of disagreements"""
    tc, mine = reading.judge(doc)
    bad = 0
    for n in D.cls:
        pk = D.kind.get(n, 'open')
        stats['records'] += 1; stats['rec_' + pk] += 1
        if pk != tc[n]: bad += 1; fail('%s: record %s: prototype %s, second reading %s' % (label, n, pk, tc[n]))
        if reading.leaf_class(D.cls, D.cls[n]): stats['leaf_records'] += 1
    for mid, r in res.items():
        if not hasattr(r, 'callees'): continue
        stats['bodies'] += 1
        cw, cha, nl, N = mine[mid]
        if (cw, cha, nl) != (r.closed_world, r.has_cha, r.names_leaf):
            bad += 1; fail('%s: %s: prototype cw=%s cha=%s leaf=%s, second reading cw=%s cha=%s leaf=%s (N=%s)' % (label, mid, r.closed_world, r.has_cha, r.names_leaf, cw, cha, nl, sorted(N)))
        if r.status == 'ACCEPTED':
            stats['accepted'] += 1
            if cw: stats['cw'] += 1
            if nl and not cha: stats['leaf_only'] += 1
            if cha and not nl: stats['cha_only'] += 1
        # the type-classes rule: an open class among the method's own types is reported with its descriptor, and every such detail is an open class
        opens = reading.open_descriptors(doc, tc, mid)
        details = {d for c, d, l in r.reasons if c == 'UNSUPPORTED_TYPE'}
        for d in opens:
            if d not in details: bad += 1; fail('%s: %s: %s is open by the second reading, and the prototype reports %s' % (label, mid, d, sorted(details)))
        for d in details:
            if tc.get(leaf16.cname(d), 'open') != 'open': bad += 1; fail('%s: %s: the prototype reports UNSUPPORTED_TYPE:%s, a class that the second reading takes as %s' % (label, mid, d, tc[leaf16.cname(d)]))
    return bad

# ---------------------------------------------------------------- cases
def run_cases(setdir, reading, update):
    doc, exp = cases16.build()
    D, res, sigma = own.check(doc)
    tc, mine = reading.judge(doc)
    lines = []
    for mid in sorted(res):
        r = res[mid]; got = fmt_proto(r)
        if not expect_ok(got, r, exp[mid]): fail('case %s: got %s, want %s' % (mid, got, exp[mid]))
        if hasattr(r, 'callees'):
            cw, cha, nl, N = mine[mid]
            lines.append('%s | %s | N=[%s] cha=%s leaf=%s' % (mid, got, ', '.join(sorted(N)), int(cha), int(nl)))
        else: lines.append('%s | %s' % (mid, got))
    lines.append('records: ' + ', '.join('%s=%s' % (n, tc[n]) for n in sorted(tc)))
    stats = collections.Counter()
    compare(doc, D, res, reading, 'cases', stats)
    text = '\n'.join(lines) + '\n'
    pin = os.path.join(setdir, 'expected', 'cases.txt')
    if update: open(pin, 'w').write(text); print('wrote', pin)
    elif not os.path.exists(pin): fail('no pin ' + pin)
    elif open(pin).read() != text:
        fail('expected/cases.txt differs from the prototype and the second reading (run with --update to see):')
        old = open(pin).read().split('\n')
        for a, b in zip(old, text.split('\n')):
            if a != b: print('   pin: ' + a); print('   now: ' + b)
    print('cases: %d methods, %d records (%d leaf classes), %d accepted, %d with closed_world (%d by the leaf trigger alone, %d by cha alone)' % (
        len(res), stats['records'], stats['leaf_records'], stats['accepted'], stats['cw'], stats['leaf_only'], stats['cha_only']))
    return doc, D, res

# ---------------------------------------------------------------- headers
def header_parts(path):
    text = open(path, encoding='utf-8').read().split('\n')
    if not text or text[0].strip() != '// achates-fixture': return None
    fields = {}; parts = []; cur = None
    for line in text[1:]:
        if not line.startswith('//'): break
        body = line[2:].strip()
        if not body: continue
        k, _, v = body.partition(':'); k = k.strip(); v = v.strip()
        if k == 'method': cur = {'selector': v}; parts.append(cur)
        elif cur is not None: cur[k] = v
        else: fields[k] = v
    out = []
    for p in parts:
        verdict = p.get('verdict', fields.get('verdict'))
        reason = p.get('reason') if 'reason' in p else (fields.get('reason') if 'verdict' not in p else None)
        out.append((p['selector'], verdict, {e.strip() for e in reason.split(',')} if reason else set()))
    return out

def run_headers(setdir, res):
    n = 0
    for f in sorted(os.listdir(setdir)):
        if not f.endswith(('.java', '.kt', '.asm')): continue
        parts = header_parts(os.path.join(setdir, f))
        if parts is None: continue
        stem = os.path.splitext(f)[0]
        primary = 'review.' + stem + ('Kt' if f.endswith('.kt') else '')
        for sel, verdict, codes in parts:
            if '#' in sel: cls, _, rest = sel.partition('#'); mid = 'review.%s#%s' % (cls, rest)
            else: mid = '%s#%s' % (primary, sel)
            hits = [m for m in res if m == mid or (f.endswith('.kt') and '(' not in sel and m.startswith(mid + '('))]
            if len(hits) != 1: fail('%s: %s: %d mirror(s) in cases16.py for %s' % (f, sel, len(hits), mid)); continue
            r = res[hits[0]]; n += 1
            got_v = 'ACCEPT' if r.status == 'ACCEPTED' else 'REJECT'
            got_codes = {c for c, d, l in r.reasons}
            got_full = {'%s:%s' % (c, d) if d else c for c, d, l in r.reasons}
            if verdict != got_v: fail('%s: %s: header %s, prototype %s' % (f, sel, verdict, got_v))
            elif verdict == 'REJECT':
                bare = {e for e in codes if ':' not in e}; det = {e for e in codes if ':' in e}
                want_codes = bare | {e.split(':')[0] for e in det}
                if want_codes != got_codes or not det <= got_full: fail('%s: %s: header %s, prototype %s' % (f, sel, sorted(codes), sorted(got_full)))
    print('headers: %d method parts agree with the prototype' % n)

# ---------------------------------------------------------------- heap
def leaf_places(D, reading, t, path, acc, depth=0):
    """the places of a leaf class's type reachable from a place of declared type t (through fields, 3 levels)"""
    if not is_cls(t) or depth > 3: return
    cn = cname(t)
    if cn not in D.cls: return
    if reading.leaf_class(D.cls, D.cls[cn]): acc.append((path, cn))
    for f in D.cls[cn]['fields']: leaf_places(D, reading, f['type'], path + (f['name'],), acc, depth + 1)

def put_outside(v, path, cn):
    """replace the object at path below v with one of cn$Out, a class outside the analysed classes with cn's fields and one more"""
    if not path:
        return Obj(cn + '$Out', dict(v.f, **{'out$x': 7}))
    v.f[path[0]] = put_outside(v.f[path[0]], path[1:], cn); return v

def run_heap(setdir, doc, D, res, reading, n_in):
    rng = random.Random(16)
    acc = 0; forced = 0; differ = 0; unlisted = 0
    D2, res2, acc2, findings = diffrun.run_doc(doc, random.Random(1), n_in)
    for mid, f in findings:
        if f.startswith('UNLISTED'): unlisted += 1
        fail('heap (author\'s run): %s: %s' % (mid, f[:300]))
    for mid, r in sorted(res.items()):
        if r.status != 'ACCEPTED': continue
        acc += 1
        m = D.methods[mid]; is_ctor = mid.split('#')[1].startswith('<init>')
        places = []
        for k, p in enumerate(m['params']):
            if is_ctor and k == 0:
                if reading.leaf_class(D.cls, D.cls[cname(p['type'])]): places.append((k, (), cname(p['type'])))
                continue
            acc_ = []; leaf_places(D, reading, p['type'], (), acc_)
            places += [(k, path, cn) for path, cn in acc_]
        for k, path, cn in places:
            forced += 1
            if not r.closed_world:
                unlisted += 1; fail('heap (forced): %s meets an object of %s$Out at parameter %d%s and lacks closed_world' % (mid, cn, k, ''.join('.' + x for x in path)))
                continue
            for it in range(2):
                args = [diffrun.mkobj(rng, D, cname(p['type']), lambda ft: 0 if ft in diffrun.PRIM_ else None) if (is_ctor and j == 0) else diffrun.gen_val(rng, D, p['type']) for j, p in enumerate(m['params'])]
                # the objects of the generator are of the declared classes here: the one outside object is the forced one
                def declared(v, t):
                    if isinstance(v, Obj) and v.cls != cname(t): return Obj(cname(t), {f['name']: declared(v.f[f['name']], f['type']) for f in D.cls[cname(t)]['fields']})
                    if isinstance(v, Obj): return Obj(v.cls, {f['name']: declared(v.f[f['name']], f['type']) for f in D.cls[v.cls]['fields']})
                    return v
                args = [declared(a, p['type']) if is_cls(p['type']) else a for a, p in zip(args, m['params'])]
                args[k] = put_outside(args[k], path, cn)
                out = []
                diffrun.one_run(D, res, mid, m, r, HeapVM(D.doc), ModelVM(D, res), is_ctor, [p['name'] for p in m['params']], args, out)
                if out: differ += 1
    print('heap: %d accepted methods; the author\'s run on %d inputs each (%d accepted, %d findings); the forced run: %d places of a leaf class at entry, each with an outside object, every one in a method that lists the word; the model differs on %d of those runs and agrees on %d (the comparison reads the declared fields: the word is what keeps them out of A)' % (
        acc, n_in, acc2, len(findings), forced, differ, 2 * forced - differ))

# ---------------------------------------------------------------- random
def run_random(first, count, reading):
    from gen import gen_doc
    stats = collections.Counter(); bad = 0
    for seed in range(first, first + count):
        doc = gen_doc(seed)
        D, res, sigma = own.check(doc)
        stats['docs'] += 1; stats['methods'] += len(res)
        bad += compare(doc, D, res, reading, 'seed %d' % seed, stats)
        if bad > 20: print('... more than 20 disagreements, stopping'); break
    line = 'random: ' + ' '.join('%s=%d' % (k, stats[k]) for k in ('docs', 'methods', 'bodies', 'accepted', 'cw', 'leaf_only', 'cha_only', 'records', 'leaf_records', 'rec_value', 'rec_owned', 'rec_open'))
    print(line)
    return line

def main():
    args = sys.argv[1:]; n_in = 8; rnd = None; variant = ''; update = False; what = []
    while args and args[0].startswith('--'):
        a = args.pop(0)
        if a == '--inputs': n_in = int(args.pop(0))
        elif a == '--random': rnd = (int(args.pop(0)), int(args.pop(0)))
        elif a == '--variant': variant = args.pop(0)
        elif a == '--update': update = True
        else: raise SystemExit('unknown option ' + a)
    setdir = os.path.abspath(args[0]) if args else os.path.dirname(here)
    reading = leaf16.Reading(variant)
    if rnd:
        line = run_random(rnd[0], rnd[1], reading)
        pin = os.path.join(setdir, 'expected', 'random.txt')
        if update: open(pin, 'w').write(line + '\n')
        elif os.path.exists(pin) and open(pin).read().strip() != line and rnd == (1, int(open(pin).read().split('docs=')[1].split()[0])):
            fail('expected/random.txt differs: pin %s' % open(pin).read().strip())
    else:
        doc, D, res = run_cases(setdir, reading, update)
        run_headers(setdir, res)
        run_heap(setdir, doc, D, res, reading, n_in)
    print('judge16: %d failure(s)%s' % (len(fails), ' (variant %s)' % variant if variant else '') + (' (OWN_MUT=%s)' % os.environ['OWN_MUT'] if os.environ.get('OWN_MUT') else ''))
    return 1 if fails else 0
if __name__ == '__main__': sys.exit(main())
