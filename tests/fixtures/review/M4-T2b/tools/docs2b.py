"""Shared pieces of the review set M4-T2b (the checker for calls): the documents of the M4-T3a prototype's builders made valid for the
product's validator, the prototype's interpreters with the operations they lack, and the JVM's heap against the value model of
docs/ownership.md section 2 on a method that the product accepts, with the callees' write-backs taken from the product's manifest
(not from the prototype's). Not product code."""
import itertools, os, re, sys
from types import SimpleNamespace
sys.dont_write_bytecode = True   # the prototype is read from docs/notes: write nothing there
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(HERE, '..', '..', '..', '..', '..'))
PROTO = os.path.join(ROOT, 'docs', 'notes', 'ownership-m4')
if PROTO not in sys.path:
    sys.path.insert(0, PROTO)
import irdsl                                          # noqa: E402
import diffrun                                        # noqa: E402
from irdsl import cdesc, cname, is_ref                # noqa: E402
from heap import HeapVM, Obj, Throw, Timeout, canon   # noqa: E402
from model import ModelVM, NotInModel, h2t, tcanon    # noqa: E402
import heap as _heap, model as _model                 # noqa: E402

# ---------------------------------------------------------------- valid documents from the prototype's builders
CONV = {'Z': 'ofBool', 'B': 'ofByte', 'S': 'ofShort', 'C': 'ofChar'}

def reset_lines():
    """irdsl numbers lines with one counter per process: a document of many starts again at 1 (V-SYN-3 allows 1 to 65535)"""
    irdsl._line = itertools.count(1)

def _walk(x, fn):
    if isinstance(x, dict):
        fn(x)
        for v in x.values():
            _walk(v, fn)
    elif isinstance(x, list):
        for v in x:
            _walk(v, fn)

def names_in(node, out):
    """the classes that a method names (docs/ir-spec.md 2.6, V-CLS-2)"""
    def one(x):
        if x.get('k') in ('field', 'new', 'throw'):
            out.add(x['class'])
        t = x.get('type')
        if isinstance(t, str) and t.startswith('L') and t.endswith(';'):
            out.add(t[1:-1].replace('/', '.'))
    _walk(node, one)

def _narrow(m):
    """V-BOOL-1: one copy of each Z, B, S, C parameter at the start of the body, and every other load of the parameter reads the copy"""
    if 'body' not in m:
        return
    names = [p['name'] for p in m['params'] if p['type'] in CONV]
    b = m['body']
    if not names or (b and b[0].get('k') == 'assign' and isinstance(b[0].get('value'), dict) and b[0]['value'].get('k') == 'conv'
                     and b[0]['value'].get('op') in CONV.values()):
        return
    ren = {n: 'nc_' + n for n in names}
    def one(x):
        if x.get('k') == 'load' and x['place'].get('k') == 'local' and x['place']['name'] in ren:
            x['place'] = {'k': 'local', 'name': ren[x['place']['name']]}
    _walk(m['body'], one)
    _walk(m.get('outlines', []), one)
    copies = [{'k': 'assign', 'local': ren[p['name']], 'value': {'k': 'conv', 'op': CONV[p['type']], 'arg': {'k': 'load', 'place': {'k': 'local', 'name': p['name']}}}}
              for p in m['params'] if p['type'] in CONV]
    m['body'] = copies + b
    m['locals'] = [{'name': ren[n], 'type': 'I'} for n in names] + m['locals']

def _recv_nn(m):
    """V-NN-1: the receiver of an instance call that is not a constructor's is checked earlier in its array (L34 writes the check)"""
    def lst(body):
        out = []
        for st in body:
            v = st.get('value')
            call = v if st.get('k') == 'assign' and isinstance(v, dict) and v.get('k') == 'call' else (st if st.get('k') == 'call' else None)
            if call is not None and 'dispatch' in call and not call['target'].split('#')[1].startswith('<init>') and call['args'][0]['k'] == 'load':
                x = call['args'][0]['place']['name']
                prev = out[-1] if out else None
                if not (prev and prev.get('k') == 'check.nonnull' and prev['place']['name'] == x):
                    out.append({'k': 'check.nonnull', 'place': {'k': 'local', 'name': x}})
            for key in ('then', 'else', 'body', 'default'):
                if isinstance(st.get(key), list):
                    st[key] = lst(st[key])
            for cs in st.get('cases', []) if isinstance(st.get('cases'), list) else []:
                cs['body'] = lst(cs['body'])
            out.append(st)
        return out
    if 'body' in m:
        m['body'] = lst(m['body'])
        for o in m.get('outlines', []):
            o['body'] = lst(o['body'])

def fix(d):
    """a document of the prototype's builders (gen.py, the M4-T3a set's review_cases.py) made valid for the product: the copies of
    V-BOOL-1, the receiver checks of V-NN-1, `dispatch: exact` on every call of a constructor (V-CALL-3; the prototype's builder
    leaves it out), and the class records cut to the ones a method reaches (V-CLS-2)"""
    for m in d['methods']:
        _narrow(m)
        _recv_nn(m)
    ms = {m['id']: m for m in d['methods']}
    def one(x):
        if x.get('k') == 'call' and 'dispatch' not in x:
            t = ms.get(x['target'])
            if t is not None and 'params' in t and t['params'] and t['params'][0]['name'] == 'this':
                x['dispatch'] = 'exact'
    _walk(d['methods'], one)
    by = {k['name']: k for k in d.get('classes', [])}
    named = set()
    names_in(d['methods'], named)
    reached, work = set(), [x for x in named if x in by]
    while work:
        x = work.pop()
        if x in reached:
            continue
        reached.add(x)
        k = by[x]
        if k['super'] in by:
            work.append(k['super'])
        for f in k['fields']:
            t = f['type']
            if t.startswith('L') and t[1:-1].replace('/', '.') in by:
                work.append(t[1:-1].replace('/', '.'))
    d['classes'] = [by[x] for x in sorted(reached, key=lambda n: n.encode())]
    if not d['classes']:
        del d['classes']
    return d

# ---------------------------------------------------------------- the interpreters: what the prototype's lack (as in the M4-T1d set)
def _conv(op, v):
    return {'i2l': lambda x: x, 'l2i': _heap.w32, 'i2b': lambda x: _heap.narrow('B', x), 'i2s': lambda x: _heap.narrow('S', x),
            'i2c': lambda x: _heap.narrow('C', x), 'ofBool': lambda x: x, 'ofByte': lambda x: x, 'ofShort': lambda x: x, 'ofChar': lambda x: x,
            'toBool': lambda x: x & 1, 'toByte': lambda x: _heap.narrow('B', x), 'toShort': lambda x: _heap.narrow('S', x),
            'toChar': lambda x: _heap.narrow('C', x)}[op](v)

def _binop(op, x, y):
    if op == 'idiv': return _heap.w32(-(abs(x) // abs(y)) if (x < 0) != (y < 0) else abs(x) // abs(y))
    if op == 'irem': return x - _binop('idiv', x, y) * y
    if op == 'ishr': return x >> (y & 31)
    if op == 'iushr': return _heap.w32((x & 0xffffffff) >> (y & 31))
    if op in ('ladd', 'lsub', 'lmul', 'land', 'lor', 'lxor'):
        return _heap.w64({'ladd': x + y, 'lsub': x - y, 'lmul': x * y, 'land': x & y, 'lor': x | y, 'lxor': x ^ y}[op])
    return None

_EXTRA = ('idiv', 'irem', 'ishr', 'iushr', 'ladd', 'lsub', 'lmul', 'land', 'lor', 'lxor')
_heap_expr = _heap.HeapVM.expr
def _expr(s, e, l):
    if e['k'] == 'conv': return _conv(e['op'], s.expr(e['arg'], l))
    if e['k'] == 'binop' and e['op'] in _EXTRA: return _binop(e['op'], s.expr(e['left'], l), s.expr(e['right'], l))
    return _heap_expr(s, e, l)
_heap.HeapVM.expr = _expr
_model_ev = _model.Act.ev
def _ev(a, e):
    if e['k'] == 'conv': return _conv(e['op'], a.ev(e['arg']))
    if e['k'] == 'binop' and e['op'] in _EXTRA: return _binop(e['op'], a.ev(e['left']), a.ev(e['right']))
    return _model_ev(a, e)
_model.Act.ev = _ev

# ---------------------------------------------------------------- the product's lines
LINE = re.compile(r'ACCEPT reads=\[(.*?)\] writes=\[(.*?)\] ret=(\S+) assumes=\[(.*?)\]')

def product_res(by_id):
    """{id: the product's line} -> {id: namespace(writes=[..])} for the accepted ones: what the value model writes back at a call"""
    out = {}
    for mid, line in by_id.items():
        m = LINE.match(line)
        if m:
            out[mid] = SimpleNamespace(writes=[x for x in m.group(2).split(', ') if x], status='ACCEPTED')
    return out

def head(line):
    """the product's line cut to what the prototype also writes: reads, writes, ret, assumes; a REJECT with its reasons sorted"""
    if line.startswith('REJECT'):
        inner = line[line.index('[') + 1:line.index(']')]
        return 'REJECT [%s]' % ', '.join(sorted(e for e in inner.split(', ') if e))
    return LINE.match(line).group(0)

def proto_lines(own, docj):
    """the prototype's entry of each method in the product's form; None when it cannot read the document (block, switch, outline)"""
    out = {}
    try:
        entries = own.manifest(docj)
    except Exception:
        return None
    for e in entries:
        if e['status'] == 'REJECTED':
            rs = ['%s%s%s' % (r['code'], ':' + r['detail'] if r.get('detail') else '', '@%d' % r['line'] if r.get('line') else '') for r in e['reasons']]
            out[e['id']] = 'REJECT [%s]' % ', '.join(sorted(rs))
        else:
            out[e['id']] = 'ACCEPT reads=[%s] writes=[%s] ret=%s assumes=[%s]' % (', '.join(e['reads']), ', '.join(e['writes']), e['returns']['kind'], ', '.join(e['assumes']))
    return out

def parse(text):
    """the driver's output -> {probe: {id: line}}, {probe: doc-level lines}"""
    by, docl = {}, {}
    for l in text.split('\n'):
        ps = l.split(' ', 2)
        if len(ps) < 2:
            continue
        if ps[1] in ('FACTS', 'DRIFT') or len(ps) < 3:
            continue
        if ps[1] in ('UNNAMED', 'NOMANIFEST', 'CRASH', 'INVALID', 'STOP'):
            docl.setdefault(ps[0], []).append(ps[1] + ' ' + ps[2])
            continue
        by.setdefault(ps[0], {})[ps[1]] = ps[2]
    return by, docl

# ---------------------------------------------------------------- the JVM's heap against the value model
def run_inputs(D, res, mid, rng, n_in):
    """the method `mid` that the product accepts, on n_in inputs that satisfy A, on the JVM's heap (heap.py) and in the value model
    (model.py) with the product's write-backs (res): -> failure strings. One input in two shares an object of a value class between a
    field of an argument and another argument (A allows it: no footprint holds one)."""
    r = res[mid]; m = D.methods[mid]; out = []
    hv = HeapVM(D.doc); mv = ModelVM(D, res)
    is_ctor = mid.split('#')[1].startswith('<init>') and m['params'] and m['params'][0]['name'] == 'this'
    names = [p['name'] for p in m['params']]
    for it in range(n_in):
        args = []
        for k, p in enumerate(m['params']):
            if is_ctor and k == 0:
                args.append(Obj(cname(p['type']), {f['name']: (0 if f['type'] in diffrun.PRIM_ else None) for f in D.cls[cname(p['type'])]['fields']}))
            elif p['type'] == 'Z':
                args.append(rng.choice([0, 1]))
            elif p['type'] == 'C':
                args.append(rng.choice([0, 1, 2, 7, 65535]))
            else:
                args.append(diffrun.gen_val(rng, D, p['type']))
        if it % 2 == 1:
            vals = [(k, a) for k, a in enumerate(args) if isinstance(a, Obj) and D.ckind(cdesc(a.cls)) == 'value' and not (is_ctor and k == 0)]
            holders = [a for k, a in enumerate(args) if isinstance(a, Obj) and not (is_ctor and k == 0)]
            for k, v in vals:
                for h in holders:
                    for f in D.cls[h.cls]['fields']:
                        if f['type'] == cdesc(v.cls) and h is not v:
                            h.f[f['name']] = v
        entry = [canon(a, hv) for a in args]
        entry_ids = set(); del diffrun.KEEP[:]
        for k, a in enumerate(args):
            if is_ref(m['params'][k]['type']) and not (is_ctor and k == 0):
                diffrun.tracked_ids(a, D, entry_ids)
        targs = [h2t(a) if is_ref(m['params'][k]['type']) else a for k, a in enumerate(args)]
        if is_ctor:
            targs[0] = mv.default_tree(cname(m['params'][0]['type']))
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
        if hres[0] == 'throw':
            continue
        hr = hres[1]; mval, finals = mres[1], mres[2]; rt = m['ret']['type']
        if is_ctor:
            if canon(args[0], hv) != tcanon(finals[0]): out.append('CTOR RESULT heap=%s model=%s args=%s' % (canon(args[0], hv), tcanon(finals[0]), entry))
        elif rt != 'V':
            hc = canon(hr, hv); mc = tcanon(mval) if is_ref(rt) else mval
            if hc != mc: out.append('RESULT heap=%s model=%s args=%s' % (hc, mc, entry))
        for k, a in enumerate(args):
            if not is_ref(m['params'][k]['type']) or (is_ctor and k == 0):
                continue
            after = canon(a, hv)
            if names[k] in r.writes:
                if after != tcanon(finals[k]): out.append('WRITTEN %s heap=%s model=%s args=%s' % (names[k], after, tcanon(finals[k]), entry))
            elif after != entry[k]:
                out.append('UNWRITTEN %s changed: %s -> %s' % (names[k], entry[k], after))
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
