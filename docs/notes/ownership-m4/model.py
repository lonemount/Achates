"""The value model of docs/ownership.md section 2, as an interpreter of the IR: no heap.

Roots hold trees by value, a reference local is a binding (a root and steps evaluated where it is used), a store of a fresh root is a move
that rewrites the bindings, a call passes trees by value and writes back the trees of the callee's written parameters.
It raises NotInModel where the text says that an accepted method never goes: that is a finding against the checker."""
import copy
from irdsl import *
from heap import w32, w64, narrow, Throw, Ret, Brk, Cont, Timeout, Obj, Arr

class NotInModel(Exception): pass
UNSET = 'UNSET'
class TArr:
    __slots__ = ('t', 'xs')
    def __init__(s, t, xs): s.t = t; s.xs = xs
class TObj:
    __slots__ = ('cls', 'f')
    def __init__(s, cls, f): s.cls = cls; s.f = f
class Bind:
    __slots__ = ('root', 'steps')
    def __init__(s, root, steps): s.root = root; s.steps = steps

def tcopy(t):
    if isinstance(t, TArr): return TArr(t.t, [tcopy(x) for x in t.xs])
    if isinstance(t, TObj): return TObj(t.cls, {k: tcopy(v) for k, v in t.f.items()})
    return t
def complete(t):
    if t is UNSET: return False
    if isinstance(t, TArr): return all(complete(x) for x in t.xs)
    if isinstance(t, TObj): return all(complete(x) for x in t.f.values())
    return True
def tcanon(t):
    if t is None or isinstance(t, int): return t
    if isinstance(t, TArr): return ('A', t.t, tuple(tcanon(x) for x in t.xs))
    if isinstance(t, TObj): return ('O', t.cls, tuple((n, tcanon(x)) for n, x in sorted(t.f.items())))
    return t
def h2t(v, D=None, t=None):
    """the model's tree for a heap value. With D and the declared type t, an object becomes a structure of the *declared* class with that class's fields
    alone (the model has one structure for a final or leaf class): an object of a subclass is projected onto it, and then equals no model value
    (docs/promise/same-behavior.md section 2, the row for a leaf class)."""
    if v is None or isinstance(v, int): return v
    if isinstance(v, Arr): return TArr(v.t, [h2t(x, D, v.t[1:]) for x in v.xs])
    if D is None or t is None: return TObj(v.cls, {k: h2t(x) for k, x in v.f.items()})
    cn = cname(t)
    return TObj(cn, {f['name']: h2t(v.f[f['name']], D, f['type']) for f in D.cls[cn]['fields']})

class ModelVM:
    def __init__(s, D, res, fuel=20000):
        s.D, s.res, s.methods = D, res, D.methods
        s.fuel = fuel
    def default_tree(s, cn):
        return TObj(cn, {f['name']: (0 if f['type'] in ('Z', 'B', 'S', 'C', 'I', 'J') else UNSET) for f in s.D.cls[cn]['fields']})
    def run(s, mid, argvals):
        """-> (value, finals): finals[k] is the final tree of the reference parameter k"""
        m = s.methods[mid]
        a = Act(s, m, argvals)
        try:
            a.runb(m['body'])
        except Ret as r:
            return r.v, [a.roots.get(('P', k)) for k in range(len(m['params']))]
        raise Exception('fell off ' + mid)

class Act:
    def __init__(a, vm, m, argvals):
        a.vm, a.m, a.D = vm, m, vm.D
        a.types = {p['name']: p['type'] for p in m['params']}
        for l in m['locals']: a.types[l['name']] = l['type']
        a.roots = {}; a.loc = {}
        for k, (p, v) in enumerate(zip(m['params'], argvals)):
            if is_ref(p['type']):
                if v is None: a.loc[p['name']] = None
                else:
                    a.roots[('P', k)] = v; a.loc[p['name']] = Bind(('P', k), ())
            else: a.loc[p['name']] = v
    # --- paths
    def node(a, b):
        t = a.roots[b.root]
        for st in b.steps:
            if st[0] == 'i':
                i = a.ev(st[1])
                if not (0 <= i < len(t.xs)): raise NotInModel('path index out of range')
                t = t.xs[i]
            else: t = t.f[st[1]]
        return t
    def set_at(a, b, tree):
        if not b.steps: a.roots[b.root] = tree; return
        parent = a.node(Bind(b.root, b.steps[:-1])); st = b.steps[-1]
        if st[0] == 'i': parent.xs[a.ev(st[1])] = tree
        else: parent.f[st[1]] = tree
    # --- expressions (scalars)
    def ev(a, e):
        k = e['k']
        if k == 'const': return None if e['value'] == 'null' else int(e['value'])
        if k == 'load':
            p = e['place']
            if p['k'] == 'local': return a.loc[p['name']]
            raise NotInModel('heap read inside an expression')
        if k == 'binop':
            x = a.ev(e['left']); y = a.ev(e['right']); op = e['op']
            if op == 'iadd': return w32(x + y)
            if op == 'isub': return w32(x - y)
            if op == 'imul': return w32(x * y)
            if op == 'iand': return w32(x & y)
            if op == 'ior': return w32(x | y)
            if op == 'ixor': return w32(x ^ y)
            if op == 'ishl': return w32(x << (y & 31))
            raise Exception(op)
        if k == 'alen':
            b = a.loc[e['array']['name']]
            return len(a.node(b).xs)
        raise Exception('ev ' + k)
    def cond(a, c):
        if c['k'] == 'nullcmp':
            x = c['arg']
            isnull = (x['k'] == 'const') or a.loc[x['place']['name']] is None
            return isnull if c['op'] == 'isnull' else not isnull
        x = a.ev(c['left']); y = a.ev(c['right'])
        return {'icmpeq': x == y, 'icmpne': x != y, 'icmplt': x < y, 'icmpge': x >= y, 'icmpgt': x > y, 'icmple': x <= y}[c['op']]
    # --- statements
    def runb(a, body):
        for st in body: a.stmt(st)
    def tick(a):
        a.vm.fuel -= 1
        if a.vm.fuel < 0: raise Timeout()
    def stmt(a, st):
        a.tick()
        k = st['k']
        if k == 'assign': a.assign(st)
        elif k == 'store': a.store(st)
        elif k == 'check.nonnull':
            if a.loc[st['place']['name']] is None: raise Throw('java.lang.NullPointerException')
        elif k == 'check.index':
            b = a.loc[st['array']['name']]; i = a.ev(st['index'])
            if i < 0 or i >= len(a.node(b).xs): raise Throw('java.lang.ArrayIndexOutOfBoundsException')
        elif k == 'check.newsize':
            if a.ev(st['length']) < 0: raise Throw('java.lang.NegativeArraySizeException')
        elif k == 'check.divisor':
            if a.ev(st['divisor']) == 0: raise Throw('java.lang.ArithmeticException')
        elif k == 'return': a.do_return(st)
        elif k == 'throw': raise Throw(st['class'])
        elif k == 'call': a.do_call(st, st)
        elif k == 'if': a.runb(st['then'] if a.cond(st['cond']) else st['else'])
        elif k == 'loop':
            while True:
                a.tick()
                try: a.runb(st['body'])
                except Brk as b:
                    if b.t == st['id']: break
                    raise
                except Cont as c:
                    if c.t == st['id']: continue
                    raise
        elif k == 'break': raise Brk(st['target'])
        elif k == 'continue': raise Cont(st['target'])
        else: raise Exception(k)
    def assign(a, st):
        x = st['local']; v = st['value']; k = v['k']; xt = a.types[x]
        if k == 'const':
            a.loc[x] = None if v['value'] == 'null' else int(v['value'])
        elif k == 'load':
            p = v['place']
            if p['k'] == 'local':
                a.loc[x] = a.loc[p['name']]
            elif p['k'] == 'elem':
                b = a.loc[p['array']['name']]; arr = a.node(b); i = a.ev(p['index'])
                if not (0 <= i < len(arr.xs)): raise NotInModel('read out of range')
                if is_ref(arr.t[1:]): a.loc[x] = Bind(b.root, b.steps + (('i', p['index']),))
                else: a.loc[x] = arr.xs[i]
            else:
                b = a.loc[p['base']['name']]; o = a.node(b); f = p['name']
                val = o.f[f]
                if val is UNSET: raise NotInModel('read of an unassigned reference field')
                ft = a.D.ftype(p['class'], f)
                if is_ref(ft): a.loc[x] = Bind(b.root, b.steps + (('f', f),))
                else: a.loc[x] = val
        elif k == 'new':
            r = ('A', id(st)); a.roots[r] = a.vm.default_tree(v['class']); a.loc[x] = Bind(r, ())
        elif k == 'newarray':
            n = a.ev(v['length']); r = ('A', id(st))
            a.roots[r] = TArr(v['type'], [0 if v['type'][1:] in ('Z', 'B', 'S', 'C', 'I', 'J') else None] * n); a.loc[x] = Bind(r, ())
        elif k == 'multianewarray':
            ns = [a.ev(e) for e in v['lengths']]; r = ('A', id(st))
            def mk(t, ns):
                if len(ns) == 1: return TArr(t, [0] * ns[0])
                return TArr(t, [mk(t[1:], ns[1:]) for _ in range(ns[0])])
            a.roots[r] = mk(v['type'], ns); a.loc[x] = Bind(r, ())
        elif k == 'call':
            a.loc[x] = a.do_call(st, v)
        else:
            a.loc[x] = a.ev(v)
    def store(a, st):
        place = st['place']; v = st['value']
        if place['k'] == 'elem':
            b = a.loc[place['array']['name']]; arr = a.node(b); i = a.ev(place['index'])
            if not (0 <= i < len(arr.xs)): raise NotInModel('store out of range')
            et = arr.t[1:]
            if not is_ref(et):
                arr.xs[i] = narrow(et, a.ev(v)); return
            slot = Bind(b.root, b.steps + (('i', place['index']),))
            a.store_ref(slot, v, et, lambda tree: arr.xs.__setitem__(i, tree))
        else:
            b = a.loc[place['base']['name']]; o = a.node(b); f = place['name']
            ft = a.D.ftype(place['class'], f)
            if ft in ('Z', 'B', 'S', 'C', 'I', 'J'):
                o.f[f] = narrow(ft, a.ev(v)); return
            slot = Bind(b.root, b.steps + (('f', f),))
            a.store_ref(slot, v, ft, lambda tree: o.f.__setitem__(f, tree))
    def store_ref(a, slot, v, et, setter):
        if v['k'] == 'const': raise NotInModel('null stored in a slot')
        tb = a.loc[v['place']['name']]
        if tb is None: raise NotInModel('null stored in a slot')
        tree = a.node(tb)
        if not complete(tree): raise NotInModel('an incomplete object stored')
        if a.D.valuecls(et):
            setter(tcopy(tree)); return
        if not (tb.root[0] == 'A' and not tb.steps): raise NotInModel('store of a reference that is not a fresh root')
        site = tb.root
        moved = a.roots.pop(site)
        setter(moved)
        for kk, bb in list(a.loc.items()):
            if isinstance(bb, Bind) and bb.root == site:
                a.loc[kk] = Bind(slot.root, slot.steps + bb.steps)
    def do_return(a, st):
        if 'value' not in st: raise Ret(None)
        v = st['value']; rt = a.m['ret']['type']
        if is_ref(rt):
            if v['k'] == 'const': raise NotInModel('null returned')
            b = a.loc[v['place']['name']]
            if b is None: raise NotInModel('null returned')
            tree = a.node(b)
            if not complete(tree): raise NotInModel('an incomplete object returned')
            if a.D.valuecls(rt): raise Ret(tcopy(tree))
            if b.root[0] == 'P': raise NotInModel('return of a reference rooted at a parameter')
            raise Ret(tcopy(tree))
        raise Ret(a.ev(v))
    def do_call(a, stmt, call):
        target = call['target']; callee = a.D.methods[target]; res = a.vm.res[target]
        is_ctor = target.split('#')[1].startswith('<init>')
        argvals = []; argb = []
        for k, (arg, p) in enumerate(zip(call['args'], callee['params'])):
            if is_ref(p['type']):
                if arg['k'] == 'const': raise NotInModel('null argument')
                b = a.loc[arg['place']['name']]
                if b is None: raise NotInModel('null argument')
                tree = a.node(b)
                if not (is_ctor and k == 0) and not complete(tree): raise NotInModel('an incomplete object passed')
                argvals.append(tcopy(tree)); argb.append(b)
            else:
                argvals.append(a.ev(arg)); argb.append(None)
        val, finals = a.vm.run(target, argvals)
        names = [p['name'] for p in callee['params']]
        for k, n in enumerate(names):
            if argb[k] is None: continue
            if n in res.writes or (is_ctor and k == 0):
                a.set_at(argb[k], finals[k])
        rt = callee['ret']['type']
        if is_ref(rt):
            r = ('A', id(stmt)); a.roots[r] = val
            return Bind(r, ())
        return val
