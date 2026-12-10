"""The judge of tests/fixtures/review/M4-T1d (the checker for objects): the product's lines (tools/Judge1d.java, one JVM over the
documents of tools/probes1d.py) against the reviewer's expectations, the pin expected/probes.txt, the M4-T3a prototype as a third
opinion, the JVM's heap against the value model on what the product accepts, and the prototype's planted faults as a power check of
the probe set. Not product code.

usage: python3 judge1d.py [--update] [--inputs N] [--faults all|gate] [--quiet] <set dir> <work dir> <classpath>
  1. tools/probes1d.py writes <work dir>/probes/*.ir.json and expect.txt; Judge1d runs on them (java -cp <classpath>) -> product.txt;
  2. every expectation must be the product's line (compare1d.py: a REJECT as the set of codes and details, an ACCEPT byte for byte);
  3. product.txt must be expected/probes.txt byte for byte (the lines of the reasons, the shapes and the resolution's facts included; --update writes it);
  4. the prototype of docs/notes/ownership-m4 (own.py) judges every document: each difference from the product is printed as `note`
     with both lines (the prototype is not under review), and the differences must be expected/notes.txt line by line, in the group
     `standing` (the readings that docs/reviews/M4-T1d.md records; the group `until-M4-T16d` of M4-T16c's leaf rule was emptied at
     M4-T16d's review, every line an agreement); run.sh pins the count too;
  5. every method the product accepts and the prototype accepts is run on the JVM's heap (heap.py) and in the value model (model.py)
     on N inputs that satisfy A (12; one input in two shares an object of a value class between a field of an argument and another
     argument): a difference in the result, a written parameter, an unwritten one, or the forest is a failure;
  6. power: with each of the prototype's planted faults (OWN_MUT) some document's prototype lines must change, or the probes cannot
     see the rule that the fault removes; --faults all takes all 22 (--deep), gate takes eight.
exit 1 on any failure."""
import os, random, re, subprocess, sys
sys.dont_write_bytecode = True   # the prototype is read from docs/notes: write nothing there
here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, here)
root = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(here, '..', '..', '..', '..', '..'))
proto = os.path.join(root, 'docs', 'notes', 'ownership-m4')
sys.path.insert(0, proto)
import own, diffrun                                  # noqa: E402
sys.path.insert(0, os.path.join(root, 'tests', 'fixtures', 'review', 'M4-T2b', 'tools'))
import own6                                          # noqa: E402  (M6-T1e reviewer step: docs/ownership.md's KN4 over the prototype)
own6.install(own)
from irdsl import cdesc, cname, is_ref               # noqa: E402
from heap import HeapVM, Obj, Throw, Timeout, canon  # noqa: E402
from model import ModelVM, NotInModel, h2t, tcanon   # noqa: E402
import heap as _heap, model as _model                # noqa: E402
import json

NOTES_GROUPS = ('standing',)

def read_notes(path):
    """expected/notes.txt -> {note text: group}; a line is `<group> <probe> <method id>: the prototype says ..; the product says ..`"""
    out = {}
    for l in open(path).read().split('\n'):
        if not l.strip() or l.startswith('#'): continue
        group, text = l.split(' ', 1)
        if group not in NOTES_GROUPS: raise SystemExit('%s: unknown group %r' % (path, group))
        if text in out: raise SystemExit('%s: twice: %s' % (path, text))
        out[text] = group
    return out

# the prototype's interpreters have no `conv` (as in the M4-T3a set's judge): added here, with the narrowing of docs/ir-spec.md section 1
def _conv(op, v):
    return {'i2l': lambda x: x, 'l2i': _heap.w32, 'i2b': lambda x: _heap.narrow('B', x), 'i2s': lambda x: _heap.narrow('S', x), 'i2c': lambda x: _heap.narrow('C', x),
            'ofBool': lambda x: x, 'ofByte': lambda x: x, 'ofShort': lambda x: x, 'ofChar': lambda x: x}[op](v)
# and no idiv, irem, ishl, ishr, iushr (JVMS 6.5; a division by zero is checked by the statement before it)
def _binop(op, x, y):
    if op == 'idiv': return _heap.w32(-(abs(x) // abs(y)) if (x < 0) != (y < 0) else abs(x) // abs(y))
    if op == 'irem': return x - _binop('idiv', x, y) * y
    if op == 'ishl': return _heap.w32(x << (y & 31))
    if op == 'ishr': return x >> (y & 31)
    if op == 'iushr': return _heap.w32((x & 0xffffffff) >> (y & 31))
    return None
_heap_expr = _heap.HeapVM.expr
def _expr(s, e, l):
    if e['k'] == 'conv': return _conv(e['op'], s.expr(e['arg'], l))
    if e['k'] == 'binop' and e['op'] in ('idiv', 'irem', 'ishl', 'ishr', 'iushr'): return _binop(e['op'], s.expr(e['left'], l), s.expr(e['right'], l))
    return _heap_expr(s, e, l)
_heap.HeapVM.expr = _expr
_model_ev = _model.Act.ev
def _ev(a, e):
    if e['k'] == 'conv': return _conv(e['op'], a.ev(e['arg']))
    if e['k'] == 'binop' and e['op'] in ('idiv', 'irem', 'ishl', 'ishr', 'iushr'): return _binop(e['op'], a.ev(e['left']), a.ev(e['right']))
    return _model_ev(a, e)
_model.Act.ev = _ev

GATE_FAULTS = ['noleak', 'nofieldnull', 'noaliasstore', 'noleft', 'nobase', 'nokillmove', 'noctorexit', 'nojoin']
ALL_FAULTS = ['noaliasstore', 'noaliasreturn', 'norewrite', 'nomovewrite', 'nojoin', 'nomaybenull', 'nokillmove', 'noindexok', 'coverexact', 'nokillassign',
              'noctorexit', 'noctorread', 'noleak', 'noaliasargs', 'nowrittenclause', 'nocallkill', 'nocallwrite', 'nofieldnull', 'daunion', 'nosccfix', 'noleft', 'nobase']
NO_CALL_FAULTS = {'noaliasargs', 'nowrittenclause', 'nocallkill', 'nocallwrite', 'nosccfix'}   # the rules of calls: the set M4-T2b judges them (its probes have the calls)

def proto_lines(docj):
    """the prototype's entry of each method in the product's form (lines kept), for the comparison and the power check; None when the
    prototype cannot read the document (it has no `block`, `switch` or `continue`: the product's lines of those probes are judged by the pin)"""
    out = {}
    try: entries = own.manifest(docj)
    except Exception as e:
        return None
    for e in entries:
        if e['status'] == 'REJECTED':
            rs = ['%s%s%s' % (r['code'], ':' + r['detail'] if r.get('detail') else '', '@%d' % r['line'] if r.get('line') else '') for r in e['reasons']]
            out[e['id']] = 'REJECT [%s]' % ', '.join(sorted(rs))
        else:
            out[e['id']] = 'ACCEPT reads=[%s] writes=[%s] ret=%s assumes=[%s]' % (', '.join(e['reads']), ', '.join(e['writes']), e['returns']['kind'], ', '.join(e['assumes']))
    return out

def product_head(line):
    """the product's line cut to what the prototype also writes: reads, writes, ret, assumes; a REJECT with its reasons sorted"""
    if line.startswith('REJECT'):
        inner = line[line.index('[') + 1:line.rindex(']')]
        return 'REJECT [%s]' % ', '.join(sorted(e for e in inner.split(', ') if e))
    m = re.match(r'(ACCEPT reads=\[.*?\] writes=\[.*?\] ret=\S+ assumes=\[.*?\])', line)
    return m.group(1)

def run_inputs(D, res, mid, rng, n_in):
    """the JVM's heap against the value model (the M4-T3a set's judge, the same checks): -> failure strings"""
    r = res[mid]; m = D.methods[mid]; out = []
    hv = HeapVM(D.doc); mv = ModelVM(D, res)
    is_ctor = mid.split('#')[1].startswith('<init>') and m['params'] and m['params'][0]['name'] == 'this' and m['params'][0]['type'] == cdesc(mid.split('#')[0])
    names = [p['name'] for p in m['params']]
    for it in range(n_in):
        args = []
        for k, p in enumerate(m['params']):
            if is_ctor and k == 0:
                args.append(Obj(cname(p['type']), {f['name']: (0 if f['type'] in diffrun.PRIM_ else None) for f in D.cls[cname(p['type'])]['fields']}))
            else: args.append(diffrun.gen_val(rng, D, p['type']))
        if it % 2 == 1:
            vals = [(k, a) for k, a in enumerate(args) if isinstance(a, Obj) and D.ckind(cdesc(a.cls)) == 'value' and not (is_ctor and k == 0)]
            holders = [a for k, a in enumerate(args) if isinstance(a, Obj) and not (is_ctor and k == 0)]
            for k, v in vals:
                for h in holders:
                    for f in D.cls[h.cls]['fields']:
                        if f['type'] == cdesc(v.cls) and h is not v: h.f[f['name']] = v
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
    argv = sys.argv[1:]; update = quiet = False; n_in = 12; faults = 'gate'
    while argv and argv[0].startswith('--'):
        a = argv.pop(0)
        if a == '--update': update = True
        elif a == '--quiet': quiet = True
        elif a == '--inputs': n_in = int(argv.pop(0))
        elif a == '--faults': faults = argv.pop(0)
        else: raise SystemExit('unknown option ' + a)
    setdir, work, cp = argv
    fails = 0; notes = 0
    probes = os.path.join(work, 'probes'); os.makedirs(probes, exist_ok=True)
    # 1. the documents and the product
    subprocess.run([sys.executable, os.path.join(here, 'probes1d.py'), probes], check=True, stdout=subprocess.DEVNULL)
    jvm = ['java', '-XX:ActiveProcessorCount=1', '-XX:TieredStopAtLevel=1', '-XX:+UseSerialGC', '-XX:-UsePerfData', '-cp', cp, 'achates.own.Judge1d', '-emit', probes]
    p = subprocess.run(jvm, capture_output=True, text=True)
    product = os.path.join(work, 'product.txt'); open(product, 'w').write(p.stdout)
    if p.returncode != 0:
        print('FAIL the driver exited %d: %s' % (p.returncode, p.stderr[-800:])); return 1
    lines = p.stdout.split('\n')
    bad = [l for l in lines if ' INVALID ' in l]
    for l in bad: print('FAIL ' + l)
    fails += len(bad)
    # 2. the expectations
    q = subprocess.run([sys.executable, os.path.join(here, 'compare1d.py'), os.path.join(probes, 'expect.txt'), product], capture_output=True, text=True)
    for l in q.stdout.split('\n'):
        if l.startswith('FAIL') or (not quiet and l.startswith('ok')): print(l)
    print('   ' + q.stdout.strip().split('\n')[-1])
    if q.returncode != 0: fails += 1
    emit = [l for l in lines if l.startswith('EMIT ')]
    # M4-T4b reviewer step: docs/naming.md ("Objects, calls and exceptions (M4)", "Which methods") has the emitter write every accepted method, so
    # the accepted constructor of c01 is written (until M4-T4b the emitter stopped there naming M4-T4b); its text is review/M4-T4b's to judge
    if emit != ['EMIT c01_ctor_assigns_every_field WROTE']: fails += 1; print('FAIL the emitter did not write the document with an accepted object (c01): %s' % emit)
    else: print('ok   the emitter writes a document with an accepted object (c01_ctor_assigns_every_field)')
    # 3. the pin
    pin = os.path.join(setdir, 'expected', 'probes.txt')
    if update: open(pin, 'w').write(p.stdout); print('wrote', pin)
    elif open(pin).read() != p.stdout:
        fails += 1; print('FAIL product.txt differs from expected/probes.txt:')
        old = open(pin).read().split('\n')
        shown = 0
        for a, b in zip(old, lines):
            if a != b and shown < 6: print('   pin: ' + a[:200]); print('   got: ' + b[:200]); shown += 1
        if len(old) != len(lines): print('   %d lines in the pin, %d in the product' % (len(old), len(lines)))
    else: print('ok   the product\'s %d lines are expected/probes.txt byte for byte' % len([l for l in lines if l]))
    # 4. the prototype, 5. the JVM against the model
    docs = sorted(f for f in os.listdir(probes) if f.endswith('.ir.json'))
    by_probe = {}
    for l in lines:
        parts = l.split(' ', 2)
        if len(parts) == 3 and parts[1] not in ('FACTS', 'STOP', 'INVALID') and parts[0] != 'EMIT': by_probe.setdefault(parts[0], {})[parts[1]] = parts[2]
    accepted = compared = 0; unread = []
    pinned = read_notes(os.path.join(setdir, 'expected', 'notes.txt')); seen = set(); groups = {g: 0 for g in NOTES_GROUPS}
    note_fails = 0
    for f in docs:
        name = f[:-len('.ir.json')]; docj = json.load(open(os.path.join(probes, f)))
        if name not in by_probe: continue
        pl = proto_lines(docj)
        if pl is None:
            unread.append(name); continue
        D, res, sigma = own.check(docj)
        for mid, line in by_probe[name].items():
            if product_head(line) != pl.get(mid):
                notes += 1
                text = '%s %s: the prototype says %s; the product says %s' % (name, mid, pl.get(mid), product_head(line))
                seen.add(text); group = pinned.get(text)
                print('note [%s] %s' % (group or 'NEW', text))
                if group is None:
                    note_fails += 1; print('FAIL a difference from the prototype that expected/notes.txt does not hold (judge it against the text first)')
                    continue
                groups[group] += 1
        rng = random.Random(len(name))
        if not quiet: print('     %s: JVM against the model' % name, flush=True)
        for mid, line in by_probe[name].items():
            if not line.startswith('ACCEPT'): continue
            accepted += 1
            if res[mid].status != 'ACCEPTED': continue
            if 'rests_on_L31' in name or 'nomodel' in name:
                # a `new` with no constructor call after it: the value model has no value for the unset field (section 2), and the lifter writes
                # no such document (L31); the product's verdict is pinned, the model is not asked. `nomodel`: the inputs cannot be generated (255 dimensions)
                continue
            compared += 1
            fs = run_inputs(D, res, mid, rng, n_in)
            if fs:
                fails += 1; print('FAIL %s %s: accepted by the product and its model differs from the JVM (%d of %d inputs):' % (name, mid, len(fs), n_in))
                for x in fs[:2]: print('   ' + x[:300])
    for text, group in sorted(pinned.items()):
        if text not in seen:
            note_fails += 1
            print('FAIL the standing difference is not seen: %s (docs/reviews/M4-T1d.md records it; say why it went)' % text)
    fails += note_fails
    if notes == len(pinned) == len(seen) and set(pinned) == seen and not note_fails:
        print('ok   the prototype\'s %d differences are expected/notes.txt line by line (%d standing)' % (notes, groups['standing']))
    print('   the JVM agrees with the value model on %d of the %d accepted methods (%d inputs each); %d methods on which the prototype differs are not run; the prototype cannot read %d probes (%s)' % (compared, accepted, n_in, accepted - compared, len(unread), ', '.join(unread)))
    # 6. power: the prototype's faults
    base = {}
    for f in docs:
        base[f] = proto_lines(json.load(open(os.path.join(probes, f))))
    docs = [f for f in docs if base[f] is not None]
    for fault in (ALL_FAULTS if faults == 'all' else GATE_FAULTS):
        if fault in NO_CALL_FAULTS: continue
        own.MUT = fault
        seen = [f for f in docs if proto_lines(json.load(open(os.path.join(probes, f)))) != base[f]]
        own.MUT = ''
        if not seen: fails += 1; print('FAIL power: the prototype\'s fault %s changes no probe\'s lines' % fault)
        else: print('ok   power: %-14s changes %d probes (%s, ...)' % (fault, len(seen), seen[0][:-8]))
    print('M4-T1d judge: %d documents, %d expectations, %d notes (prototype differences), %d failures' % (len(docs), len(open(os.path.join(probes, 'expect.txt')).read().split('\n')) - 1, notes, fails))
    return 1 if fails else 0

if __name__ == '__main__': sys.exit(main())
