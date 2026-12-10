"""Heap against value model on the methods that the checker accepts (docs/promise/same-behavior.md section 3, as docs/ownership.md section 1 uses it)."""
import random, sys, collections
from irdsl import *
from heap import HeapVM, Obj, Arr, Throw, Timeout, canon, deep_copy_args
from model import ModelVM, NotInModel, h2t, tcanon, TObj, TArr
import own

SMALL = [-2, -1, 0, 0, 1, 1, 2, 3, 5, 7]
STATS = collections.Counter()
def subclasses_of(D, cn): return [c['name'] for c in D.cls.values() if c['super'] == cn]
def mkobj(rng, D, cn, fieldgen):
    """an object for a place of the declared class cn. Usually of cn itself. Where cn has a record that names it as super (an analysed subclass), sometimes an
    object of that subclass; where cn is of kind `class` and no record extends it, sometimes an object of a class outside the analysed classes (`cn$Out`,
    which has cn's fields and one more): the object that closed_world puts outside A (docs/promise/assumptions.md section 2, case 2)"""
    fields = {f['name']: fieldgen(f['type']) for f in D.cls[cn]['fields']}
    subs = subclasses_of(D, cn)
    if subs and rng.random() < 0.4:
        sub = rng.choice(subs)
        for f in D.cls[sub]['fields']: fields[f['name']] = fieldgen(f['type'])
        return Obj(sub, fields)
    if D.cls[cn]['kind'] == 'class' and not subs and rng.random() < 0.3:
        fields['out$x'] = rng.choice(SMALL)
        return Obj(cn + '$Out', fields)
    return Obj(cn, fields)
def gen_val(rng, D, t):
    if t == 'Z': return rng.choice([0, 1])
    if t in ('B', 'S', 'C', 'I', 'J'): return rng.choice(SMALL)
    if is_arr(t): return Arr(t, [gen_val(rng, D, t[1:]) for _ in range(rng.choice([0, 1, 2, 3, 3]))])
    return mkobj(rng, D, cname(t), lambda ft: gen_val(rng, D, ft))
def is_out(o): return isinstance(o, Obj) and o.cls.endswith('$Out')
def is_sub(D, o): return isinstance(o, Obj) and o.cls in D.cls and D.cls[o.cls]['super'] in D.cls
def reachable(v, acc=None):
    """every object reachable from v (arrays and objects), once"""
    if acc is None: acc = {}
    if v is None or isinstance(v, int) or id(v) in acc: return acc
    acc[id(v)] = v
    for x in (v.xs if isinstance(v, Arr) else v.f.values()): reachable(x, acc)
    return acc

KEEP = []     # the objects of the entry state stay alive, so that no id is used twice
def tracked_ids(v, D, acc):
    """the ids of the owned objects reachable from v (arrays and owned class objects); False when one is reached twice"""
    if v is None or isinstance(v, int): return True
    if isinstance(v, Obj) and D.ckind(cdesc(v.cls)) == 'value': return True
    if id(v) in acc: return False
    acc.add(id(v)); KEEP.append(v)
    if isinstance(v, Arr): return all(tracked_ids(x, D, acc) for x in v.xs)
    return all(tracked_ids(x, D, acc) for x in v.f.values())

class Finding(Exception): pass

def check_method(D, res, mid, rng, n_in=6, verbose=False):
    """-> list of findings (strings) for the accepted method mid"""
    r = res[mid]; m = D.methods[mid]
    out = []
    hv = HeapVM(D.doc); mv = ModelVM(D, res)
    is_ctor = mid.split('#')[1].startswith('<init>')
    names = [p['name'] for p in m['params']]
    for it in range(n_in):
        args = []
        for k, p in enumerate(m['params']):
            if is_ctor and k == 0:
                args.append(mkobj(rng, D, cname(p['type']), lambda ft: 0 if ft in PRIM_ else None))
            else: args.append(gen_val(rng, D, p['type']))
        if it % 2 == 1:
            # one object of a value class in a field of one argument and as another argument (A allows it: no footprint holds a value class's object)
            vals = [(k, a) for k, a in enumerate(args) if isinstance(a, Obj) and D.ckind(cdesc(a.cls)) == 'value' and not (is_ctor and k == 0)]
            holders = [a for k, a in enumerate(args) if isinstance(a, Obj) and not (is_ctor and k == 0) and a.cls in D.cls]
            for k, v in vals:
                for h in holders:
                    for f in D.cls[h.cls]['fields']:
                        if f['type'] == cdesc(v.cls) and h is not v: h.f[f['name']] = v
        # the objects that the activation meets at entry: every object reachable from an argument, and the object that a constructor builds
        met = {}
        for a in args: reachable(a, met)
        outs = [o for o in met.values() if is_out(o)]
        start = len(out)
        one_run(D, res, mid, m, r, hv, mv, is_ctor, names, args, out)
        if outs:
            # an object of a class outside the analysed classes is met: the run is outside A exactly when the manifest lists closed_world
            STATS['out_runs'] += 1
            new = out[start:]; del out[start:]
            if r.closed_world:
                STATS['out_listed_differ' if new else 'out_listed_same'] += 1
            else:
                STATS['out_unlisted'] += 1
                out.append('UNLISTED: the run meets %s, an object of a class outside the analysed classes, and the manifest lacks closed_world%s' % (outs[0].cls, ' (and the run differs: %s)' % new[0][:200] if new else ''))
        elif any(is_sub(D, o) for o in met.values()): STATS['sub_runs'] += 1
    return out

def one_run(D, res, mid, m, r, hv, mv, is_ctor, names, args, out):
    entry = [canon(a, hv) for a in args]
    # entry footprints (ids of owned objects reachable from the arguments)
    entry_ids = set(); del KEEP[:]
    for k, a in enumerate(args):
        if is_ref(m['params'][k]['type']) and not (is_ctor and k == 0): tracked_ids(a, D, entry_ids)
    targs = [h2t(a, D, m['params'][k]['type']) if is_ref(m['params'][k]['type']) else a for k, a in enumerate(args)]
    if is_ctor:
        targs[0] = mv.default_tree(cname(m['params'][0]['type']))
    # heap run
    hv.fuel = 20000; mv.fuel = 20000
    try: hres = ('ret', hv.call(mid, args))
    except Throw as t: hres = ('throw', t.c)
    except Timeout: return
    except RecursionError: return
    try: mres = ('ret',) + mv.run(mid, targs)
    except Throw as t: mres = ('throw', t.c)
    except Timeout: return
    except RecursionError: return
    except NotInModel as e:
        out.append('NOT IN MODEL (%s): args=%s' % (e, entry)); return
    if hres[0] != mres[0] or (hres[0] == 'throw' and hres[1] != mres[1]):
        out.append('OUTCOME heap=%s model=%s args=%s' % (hres, mres[:2] if mres[0] == 'throw' else mres[0], entry)); return
    if hres[0] == 'throw': return
    # return: the result and the written parameters
    hr = hres[1]; mval, finals = mres[1], mres[2]
    rt = m['ret']['type']
    if is_ctor:
        if canon(args[0], hv) != tcanon(finals[0]): out.append('CTOR RESULT heap=%s model=%s' % (canon(args[0], hv), tcanon(finals[0])))
    elif rt != 'V':
        hc = canon(hr, hv); mc = tcanon(mval) if is_ref(rt) else mval
        if hc != mc: out.append('RESULT heap=%s model=%s args=%s' % (hc, mc, entry))
    for k, a in enumerate(args):
        if not is_ref(m['params'][k]['type']) or (is_ctor and k == 0): continue
        after = canon(a, hv)
        if names[k] in r.writes:
            if after != tcanon(finals[k]): out.append('WRITTEN %s heap=%s model=%s args=%s' % (names[k], after, tcanon(finals[k]), entry))
        else:
            if after != entry[k]: out.append('UNWRITTEN %s changed: %s -> %s' % (names[k], entry[k], after))
    # the shape of the state after the call
    acc = set()
    for k, a in enumerate(args):
        if is_ref(m['params'][k]['type']) and not (is_ctor and k == 0):
            if not tracked_ids(a, D, acc): out.append('SHAPE: arguments are not a forest after the call; args=%s' % entry)
    if rt != 'V' and is_ref(rt) and not is_ctor:
        racc = set()
        if not tracked_ids(hr, D, racc): out.append('SHAPE: the result is not a tree')
        if racc & acc: out.append('SHAPE: the result shares with an argument after the call')
        if racc & entry_ids: out.append('SHAPE: the result was reachable from an argument at entry')
PRIM_ = ('Z', 'B', 'S', 'C', 'I', 'J')

def run_doc(docj, rng, n_in=6, verbose=False):
    D, res, sigma = own.check(docj)
    acc = 0; findings = []
    for mid, r in res.items():
        if r.status != 'ACCEPTED': continue
        acc += 1
        for f in check_method(D, res, mid, rng, n_in, verbose):
            findings.append((mid, f))
    return D, res, acc, findings

if __name__ == '__main__':
    from cases import build
    d, exp = build()
    rng = random.Random(1)
    D, res, acc, findings = run_doc(d, rng, n_in=30)
    print(acc, 'accepted methods run, findings:', len(findings))
    for mid, f in findings[:20]: print(mid, f[:300])
