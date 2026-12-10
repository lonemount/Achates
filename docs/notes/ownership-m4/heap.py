"""The IR with the JVM's heap (docs/ir-spec.md section 4): objects have identity, two references can name one object.

The ground truth of the scratch prototype. Not product code."""
from irdsl import *

def w32(v): return ((v + 2**31) % 2**32) - 2**31
def w64(v): return ((v + 2**63) % 2**64) - 2**63
def narrow(t, v):
    if t == 'Z': return v & 1
    if t == 'B':
        v &= 0xff; return v - 256 if v >= 128 else v
    if t in ('S',):
        v &= 0xffff; return v - 65536 if v >= 32768 else v
    if t == 'C': return v & 0xffff
    if t == 'J': return w64(v)
    return w32(v)
def default(t): return None if t[0] in 'L[' else 0

class Obj:
    __slots__ = ('cls', 'f')
    def __init__(s, cls, f): s.cls = cls; s.f = f
class Arr:
    __slots__ = ('t', 'xs')
    def __init__(s, t, xs): s.t = t; s.xs = xs

class Throw(Exception):
    def __init__(s, c): s.c = c
class Ret(Exception):
    def __init__(s, v): s.v = v
class Brk(Exception):
    def __init__(s, t): s.t = t
class Cont(Exception):
    def __init__(s, t): s.t = t
class Timeout(Exception): pass

class HeapVM:
    def __init__(s, doc, fuel=20000):
        s.m = {m['id']: m for m in doc['methods']}
        s.cls = {c['name']: c for c in doc.get('classes', [])}
        s.fuel = fuel
    def ftype(s, cn, name):
        for f in s.cls[cn]['fields']:
            if f['name'] == name: return f['type']
        raise KeyError((cn, name))
    def new(s, cn):
        return Obj(cn, {f['name']: default(f['type']) for f in s.cls[cn]['fields']})
    def call(s, mid, args):
        m = s.m[mid]
        l = {p['name']: a for p, a in zip(m['params'], args)}
        try:
            s.run(m['body'], l)
        except Ret as r:
            return r.v
        raise Exception('fell off ' + mid)
    def run(s, body, l):
        for st in body: s.stmt(st, l)
    def tick(s):
        s.fuel -= 1
        if s.fuel < 0: raise Timeout()
    def stmt(s, st, l):
        s.tick()
        k = st['k']
        if k == 'assign':
            l[st['local']] = s.expr(st['value'], l)
        elif k == 'store':
            v = s.expr(st['value'], l); p = st['place']
            if p['k'] == 'field':
                o = l[p['base']['name']]; t = s.ftype(p['class'], p['name'])
                o.f[p['name']] = v if t[0] in 'L[' else narrow(t, v)
            else:
                a = l[p['array']['name']]; i = s.expr(p['index'], l)
                t = a.t[1:]
                a.xs[i] = v if t[0] in 'L[' else narrow(t, v)
        elif k == 'check.nonnull':
            if l[st['place']['name']] is None: raise Throw('java.lang.NullPointerException')
        elif k == 'check.index':
            a = l[st['array']['name']]; i = s.expr(st['index'], l)
            if i < 0 or i >= len(a.xs): raise Throw('java.lang.ArrayIndexOutOfBoundsException')
        elif k == 'check.newsize':
            if s.expr(st['length'], l) < 0: raise Throw('java.lang.NegativeArraySizeException')
        elif k == 'check.divisor':
            if s.expr(st['divisor'], l) == 0: raise Throw('java.lang.ArithmeticException')
        elif k == 'return':
            raise Ret(s.expr(st['value'], l) if 'value' in st else None)
        elif k == 'throw': raise Throw(st['class'])
        elif k == 'call': s.expr(st, l)
        elif k == 'if':
            s.run(st['then'] if s.cond(st['cond'], l) else st['else'], l)
        elif k == 'loop':
            while True:
                s.tick()
                try: s.run(st['body'], l)
                except Brk as b:
                    if b.t == st['id']: break
                    raise
                except Cont as c:
                    if c.t == st['id']: continue
                    raise
        elif k == 'break': raise Brk(st['target'])
        elif k == 'continue': raise Cont(st['target'])
        else: raise Exception('stmt ' + k)
    def cond(s, c, l):
        if c['k'] == 'nullcmp':
            v = s.expr(c['arg'], l)
            return (v is None) if c['op'] == 'isnull' else (v is not None)
        a = s.expr(c['left'], l); b = s.expr(c['right'], l)
        return {'icmpeq': a == b, 'icmpne': a != b, 'icmplt': a < b, 'icmpge': a >= b, 'icmpgt': a > b, 'icmple': a <= b}[c['op']]
    def expr(s, e, l):
        k = e['k']
        if k == 'const': return None if e['value'] == 'null' else int(e['value'])
        if k == 'load':
            p = e['place']
            if p['k'] == 'local': return l[p['name']]
            if p['k'] == 'field': return l[p['base']['name']].f[p['name']]
            if p['k'] == 'elem': return l[p['array']['name']].xs[s.expr(p['index'], l)]
        if k == 'unop': return w32(-s.expr(e['arg'], l))
        if k == 'binop':
            a = s.expr(e['left'], l); b = s.expr(e['right'], l); op = e['op']
            if op == 'iadd': return w32(a + b)
            if op == 'isub': return w32(a - b)
            if op == 'imul': return w32(a * b)
            if op == 'iand': return w32(a & b)
            if op == 'ior': return w32(a | b)
            if op == 'ixor': return w32(a ^ b)
            if op == 'ishl': return w32(a << (b & 31))
            raise Exception('op ' + op)
        if k == 'alen': return len(l[e['array']['name']].xs)
        if k == 'new': return s.new(e['class'])
        if k == 'newarray': return Arr(e['type'], [default(e['type'][1:])] * s.expr(e['length'], l))
        if k == 'multianewarray':
            ns = [s.expr(x, l) for x in e['lengths']]
            def mk(t, ns):
                if len(ns) == 1: return Arr(t, [default(t[1:])] * ns[0])
                return Arr(t, [mk(t[1:], ns[1:]) for _ in range(ns[0])])
            return mk(e['type'], ns)
        if k == 'call':
            return s.call(e['target'], [s.expr(a, l) for a in e['args']])
        raise Exception('expr ' + k)

def canon(v, vm, seen=None):
    """A value as nested tuples (identity forgotten)."""
    if v is None: return None
    if isinstance(v, int): return v
    if isinstance(v, Arr): return ('A', v.t, tuple(canon(x, vm) for x in v.xs))
    if isinstance(v, Obj): return ('O', v.cls, tuple((n, canon(x, vm)) for n, x in sorted(v.f.items())))
    raise Exception(v)

def deep_copy_args(v, memo=None):
    """A copy of a heap value that keeps sharing inside it (for snapshots of the entry state)."""
    if memo is None: memo = {}
    if v is None or isinstance(v, int): return v
    if id(v) in memo: return memo[id(v)]
    if isinstance(v, Arr):
        n = Arr(v.t, []); memo[id(v)] = n
        n.xs = [deep_copy_args(x, memo) for x in v.xs]; return n
    n = Obj(v.cls, {}); memo[id(v)] = n
    n.f = {k: deep_copy_args(x, memo) for k, x in v.f.items()}; return n
