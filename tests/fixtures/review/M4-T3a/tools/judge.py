"""The judge of tests/fixtures/review/M4-T3a: the author's literal reading of docs/ownership.md (the scratch prototype of
docs/notes/ownership-m4: own.py the checker, model.py the value model of section 2, heap.py the JVM's heap) over the IR of
the reviewer's fixtures (review_cases.py), against the headers of the fixture files and the pins of expected/.

usage: python3 judge.py [--update] [--inputs N] [--quiet] <set dir> [<stem>...]
  for each fixture stem (every file of the set with a header, by default):
    1. the prototype's verdict and reasons, and for an accept its reads, writes, the kind of the result, closed_world,
       callees and assumes, as one line per method, must be expected/<stem>.own.txt byte for byte (--update writes it);
    2. the header's verdict and reason codes (docs/fixture-format.md 3.2) of every method part must be the pin's: the pins
       are the reviewer's reading of the text, and the header is derived from them;
    3. every method the prototype ACCEPTS is run on the JVM's heap and in the value model on N inputs that satisfy A
       (docs/notes/ownership-m4/diffrun.py's inputs, and inputs in which one object of a value class sits in a field of
       one argument and is another argument, which A allows: a value class is in no footprint). A difference is a failure
       of the text, whatever the pin says.
exit 1 on any failure. OWN_MUT=<fault> switches one of the prototype's planted faults on (for the power check of run.sh)."""
import os, re, sys, random
here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, here)
root = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(here, '..', '..', '..', '..', '..'))
sys.path.insert(0, os.path.join(root, 'docs', 'notes', 'ownership-m4'))
import own, diffrun
# M6-T1e reviewer step: docs/ownership.md's KN4 (M6-T1a's text: copy groups, the two null refinements, event 3, the write rule) over the
# prototype, review/M4-T2b's own6.py; the pins of expected/ are its reading
sys.path.insert(0, os.path.join(root, 'tests', 'fixtures', 'review', 'M4-T2b', 'tools'))
import own6
own6.install(own)
from irdsl import *
from heap import HeapVM, Obj, Arr, Throw, Timeout, canon
from model import ModelVM, NotInModel, h2t, tcanon
import review_cases
import heap as _heap, model as _model

# The prototype's interpreters have no `conv` (the IR's i2l, l2i, i2b, i2s, i2c; docs/ir-spec.md 3.2): the fixtures of round 2
# cast (`(long) v`, `(int) n`), so the judge adds the node to both, with the narrowing of section 1. Not a change of the prototype.
def _conv(op, v):
    return {'i2l': lambda x: x, 'l2i': _heap.w32, 'i2b': lambda x: _heap.narrow('B', x), 'i2s': lambda x: _heap.narrow('S', x), 'i2c': lambda x: _heap.narrow('C', x)}[op](v)
_heap_expr = _heap.HeapVM.expr
def _expr(s, e, l):
    if e['k'] == 'conv': return _conv(e['op'], s.expr(e['arg'], l))
    return _heap_expr(s, e, l)
_heap.HeapVM.expr = _expr
_model_ev = _model.Act.ev
def _ev(a, e):
    if e['k'] == 'conv': return _conv(e['op'], a.ev(e['arg']))
    return _model_ev(a, e)
_model.Act.ev = _ev

def fmt(D, m, r, res):
    if r.status == 'REJECTED':
        rs = ', '.join(sorted({'%s%s' % (c, ':' + d if d else '') for c, d, l in r.reasons}))   # the set of codes and details, lines dropped
        return '%s REJECT [%s]' % (r.id, rs)
    return '%s ACCEPT reads=%s writes=%s ret=%s callees=%s assumes=%s' % (
        r.id, '[' + ', '.join(r.reads) + ']', '[' + ', '.join(r.writes) + ']', r.kind, '[' + ', '.join(r.callees) + ']',
        '[' + ', '.join(own.assumes(D, m, r, res)) + ']')

# ---------------------------------------------------------------- headers (docs/fixture-format.md sections 2 to 4, the parts only)
def header_parts(path):
    """-> (primary class simple name, [(selector, verdict, codes)]) for the method parts of a fixture file; None without a marker"""
    text = open(path, encoding='utf-8').read().split('\n')
    if not text or text[0].strip() != '// achates-fixture': return None
    stem = os.path.splitext(os.path.basename(path))[0]
    fields = {}; parts = []; cur = None
    for line in text[1:]:
        if not line.startswith('//'): break
        body = line[2:].strip()
        if not body: continue
        k, _, v = body.partition(':'); k = k.strip(); v = v.strip()
        if k == 'method':
            cur = {'selector': v}; parts.append(cur)
        elif cur is not None: cur[k] = v
        else: fields[k] = v
    out = []
    for p in parts:
        verdict = p.get('verdict', fields.get('verdict'))
        reason = p.get('reason') if 'reason' in p else (fields.get('reason') if 'verdict' not in p else None)
        codes = {e.strip() for e in reason.split(',')} if reason else set()
        out.append((p['selector'], verdict, codes))
    return stem, out

def selector_id(stem, sel):
    """the fixture id of a selector: `name(desc)` is of the primary class, `Class#name(desc)` of another class of the package review"""
    if '#' in sel:
        cls, _, rest = sel.partition('#'); return 'review.%s#%s' % (cls, rest)
    return 'review.%s#%s' % (stem, sel)

def reason_match(codes, reasons):
    """docs/fixture-format.md 3.2: the set of codes equal; a listed detail must occur and no other detail of that code"""
    got = {}
    for c, d, l in reasons: got.setdefault(c, set()).add(d or '')
    want = {}
    for e in codes:
        c, _, d = e.partition(':'); want.setdefault(c, set()).add(d)
    if set(got) != set(want): return False
    for c, ds in want.items():
        if ds == {''}: continue
        if not ds <= got[c] or got[c] - ds: return False
    return True

# ---------------------------------------------------------------- JVM heap against the value model (diffrun.check_method with shared values)
def run_inputs(D, res, mid, rng, n_in, share):
    r = res[mid]; m = D.methods[mid]; out = []
    hv = HeapVM(D.doc); mv = ModelVM(D, res)
    is_ctor = mid.split('#')[1].startswith('<init>')
    names = [p['name'] for p in m['params']]
    keep = []
    for it in range(n_in):
        args = []
        for k, p in enumerate(m['params']):
            if is_ctor and k == 0:
                args.append(Obj(cname(p['type']), {f['name']: (0 if f['type'] in diffrun.PRIM_ else None) for f in D.cls[cname(p['type'])]['fields']}))
            else: args.append(diffrun.gen_val(rng, D, p['type']))
        if share and it % 2 == 1:
            # one object of a value class in a field of one argument and as another argument (A allows it: no footprint holds it)
            vals = [(k, a) for k, a in enumerate(args) if isinstance(a, Obj) and D.ckind(cdesc(a.cls)) == 'value' and not (is_ctor and k == 0)]
            holders = [a for k, a in enumerate(args) if isinstance(a, Obj) and not (is_ctor and k == 0)]
            for k, v in vals:
                for h in holders:
                    for f in D.cls[h.cls]['fields']:
                        if f['type'] == cdesc(v.cls) and h is not v: h.f[f['name']] = v
        keep.append(args)
        entry = [canon(a, hv) for a in args]
        entry_ids = set(); del diffrun.KEEP[:]
        for k, a in enumerate(args):
            if is_ref(m['params'][k]['type']) and not (is_ctor and k == 0): diffrun.tracked_ids(a, D, entry_ids)
        targs = [h2t(a) if is_ref(m['params'][k]['type']) else a for k, a in enumerate(args)]
        if is_ctor: targs[0] = mv.default_tree(cname(m['params'][0]['type']))
        hv.fuel = 20000; mv.fuel = 20000
        try: hres = ('ret', hv.call(mid, args))
        except Throw as t: hres = ('throw', t.c)
        except (Timeout, RecursionError): continue
        try: mres = ('ret',) + mv.run(mid, targs)
        except Throw as t: mres = ('throw', t.c)
        except (Timeout, RecursionError): continue
        except NotInModel as e:
            if hres[0] == 'throw': continue
            out.append('NOT IN MODEL (%s): args=%s' % (e, entry)); continue
        if hres[0] != mres[0] or (hres[0] == 'throw' and hres[1] != mres[1]):
            out.append('OUTCOME heap=%s model=%s args=%s' % (hres, mres[:2] if mres[0] == 'throw' else mres[0], entry)); continue
        if hres[0] == 'throw': continue
        hr = hres[1]; mval, finals = mres[1], mres[2]; rt = m['ret']['type']
        if is_ctor:
            if canon(args[0], hv) != tcanon(finals[0]): out.append('CTOR RESULT heap=%s model=%s args=%s' % (canon(args[0], hv), tcanon(finals[0]), entry))
        elif rt != 'V':
            hc = canon(hr, hv); mc = tcanon(mval) if is_ref(rt) else mval
            if hc != mc: out.append('RESULT heap=%s model=%s args=%s' % (hc, mc, entry))
        for k, a in enumerate(args):
            if not is_ref(m['params'][k]['type']) or (is_ctor and k == 0): continue
            after = canon(a, hv)
            if names[k] in r.writes:
                if after != tcanon(finals[k]): out.append('WRITTEN %s heap=%s model=%s args=%s' % (names[k], after, tcanon(finals[k]), entry))
            elif after != entry[k]: out.append('UNWRITTEN %s changed: %s -> %s' % (names[k], entry[k], after))
        acc = set()
        for k, a in enumerate(args):
            if is_ref(m['params'][k]['type']) and not (is_ctor and k == 0):
                if not diffrun.tracked_ids(a, D, acc): out.append('SHAPE: arguments are not a forest after the call; args=%s' % entry)
        if rt != 'V' and is_ref(rt) and not is_ctor:
            racc = set()
            if not diffrun.tracked_ids(hr, D, racc): out.append('SHAPE: the result is not a tree')
            if racc & acc: out.append('SHAPE: the result shares with an argument after the call')
            if racc & entry_ids: out.append('SHAPE: the result was reachable from an argument at entry')
    return out

def main():
    argv = sys.argv[1:]; update = quiet = False; n_in = 12
    while argv and argv[0].startswith('--'):
        a = argv.pop(0)
        if a == '--update': update = True
        elif a == '--quiet': quiet = True
        elif a == '--inputs': n_in = int(argv.pop(0))
        else: raise SystemExit('unknown option ' + a)
    setdir = argv.pop(0); stems = argv or sorted(review_cases.FIXTURES)
    fails = 0; lines_total = 0
    for stem in stems:
        docj = review_cases.FIXTURES[stem]()
        D, res, sigma = own.check(docj)
        lines = [fmt(D, D.methods[mid], res[mid], res) for mid in sorted(res, key=lambda s: s.encode())]
        text = '\n'.join(lines) + '\n'; lines_total += len(lines)
        pin = os.path.join(setdir, 'expected', stem + '.own.txt')
        # 1. the pin
        if update:
            open(pin, 'w', encoding='utf-8').write(text); print('wrote', pin)
        elif not os.path.exists(pin): print('FAIL %s: no pin %s' % (stem, pin)); fails += 1
        elif open(pin, encoding='utf-8').read() != text:
            fails += 1; print('FAIL %s: the prototype\'s lines differ from expected/%s.own.txt:' % (stem, stem))
            old = open(pin, encoding='utf-8').read().split('\n')
            for a, b in zip(old, text.split('\n')):
                if a != b: print('   pin:  ' + a); print('   got:  ' + b)
        else: print('ok   %s: %d lines are expected/%s.own.txt byte for byte' % (stem, len(lines), stem))
        # 2. the header against the pin
        files = [f for f in os.listdir(setdir) if os.path.splitext(f)[0] == stem and f.rsplit('.', 1)[-1] in ('java', 'kt', 'asm')]
        pinned = {l.split(' ', 1)[0]: l for l in (open(pin, encoding='utf-8').read().split('\n') if os.path.exists(pin) else []) if l}
        for f in files:
            hp = header_parts(os.path.join(setdir, f))
            if hp is None: continue
            for sel, verdict, codes in hp[1]:
                mid = selector_id(stem, sel)
                if mid not in pinned: fails += 1; print('FAIL %s: the part %s names %s, which no pinned line has' % (f, sel, mid)); continue
                l = pinned[mid]; pv = 'ACCEPT' if ' ACCEPT ' in l else 'REJECT'
                if pv != verdict: fails += 1; print('FAIL %s: part %s says %s, the pin says %s' % (f, sel, verdict, pv)); continue
                if pv == 'REJECT':
                    inner = l.split(' REJECT [', 1)[1].rstrip(']')
                    rs = {(e.partition(':')[0], e.partition(':')[2] or None, None) for e in inner.split(', ') if e}
                    if not reason_match(codes, rs): fails += 1; print('FAIL %s: part %s reason %s, the pin has %s' % (f, sel, sorted(codes), inner))
        # 3. the JVM against the model on what the prototype accepts
        rng = random.Random(len(stem))
        for mid in sorted(res, key=lambda s: s.encode()):
            if res[mid].status != 'ACCEPTED': continue
            fs = run_inputs(D, res, mid, rng, n_in, share=True)
            if fs:
                fails += 1; print('FAIL %s: %s is accepted by the text and its model differs from the JVM (%d of %d inputs):' % (stem, mid, len(fs), n_in))
                for x in fs[:2]: print('   ' + x[:300])
            elif not quiet: print('     %s: JVM = model on %d inputs' % (mid, n_in))
    print('M4-T3a judge: %d fixtures, %d lines, %d failures%s' % (len(stems), lines_total, fails, ' (OWN_MUT=%s)' % own.MUT if own.MUT else ''))
    return 1 if fails else 0
if __name__ == '__main__': sys.exit(main())
