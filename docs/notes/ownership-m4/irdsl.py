"""A builder of IR documents (docs/ir-spec.md, M4 subset) for the scratch prototype of docs/ownership.md.

Not product code. It writes valid IR by construction (the checks of V-NN-1, V-IDX-1, V-NEW-1 come before the statements that need them)."""
import itertools, json

_line = itertools.count(1)
def nl(): return next(_line)

def loc(n): return {'k': 'local', 'name': n}
def ld(n): return {'k': 'load', 'place': loc(n)}
def c(v, t='I'): return {'k': 'const', 'type': t, 'value': str(v)}
def null(t): return {'k': 'const', 'type': t, 'value': 'null'}
def fld(base, cls, name): return {'k': 'field', 'base': loc(base), 'class': cls, 'name': name}
def elem(arr, idx): return {'k': 'elem', 'array': loc(arr), 'index': idx}
def bi(op, l, r): return {'k': 'binop', 'op': op, 'left': l, 'right': r}
def alen(a): return {'k': 'alen', 'array': loc(a)}
def cmp_(op, l, r): return {'k': 'cmp', 'op': op, 'left': l, 'right': r}
def nullcmp(op, x): return {'k': 'nullcmp', 'op': op, 'arg': ld(x)}

def cname(t): return t[1:-1].replace('/', '.')
def cdesc(n): return 'L' + n.replace('.', '/') + ';'
def is_arr(t): return t.startswith('[')
def is_cls(t): return t.startswith('L')
def is_ref(t): return is_arr(t) or is_cls(t)

class MB:
    """Method builder. Statements go to the innermost open array."""
    def __init__(self, cls, name, desc_params, ret, static=True, doc=None, pnames=None, compiler='javac'):
        self.cls, self.name, self.ret, self.static = cls, name, ret, static
        self.params = []
        if not static:
            self.params.append(('this', cdesc(cls)))
        for i, t in enumerate(desc_params):
            self.params.append(((pnames[i] if pnames else 'p%d' % i), t))
        self.locals = {}
        self.stack = [[]]
        self.ids = 0
        self.tmp = 0
        self.compiler = compiler
        desc = '(' + ''.join(desc_params) + ')' + ret
        self.id = '%s#%s%s' % (cls, name, desc)
    # --- structure
    @property
    def body(self): return self.stack[-1]
    def emit(self, st, line=True):
        if line and 'line' not in st: st['line'] = nl()
        self.body.append(st); return st
    def local(self, name, t):
        self.locals[name] = t; return name
    def fresh(self, t, base='t'):
        self.tmp += 1; n = '%s%d' % (base, self.tmp); self.locals[n] = t; return n
    def pnames_set(self): return {p for p, _ in self.params}
    def type_of(self, n):
        for p, t in self.params:
            if p == n: return t
        return self.locals[n]
    # --- statements
    def assign(self, x, v, t=None):
        if x not in self.locals and x not in [p for p, _ in self.params]:
            self.locals[x] = t or 'I'
        return self.emit({'k': 'assign', 'local': x, 'value': v})
    def nn(self, x): return self.emit({'k': 'check.nonnull', 'place': loc(x)})
    def idx(self, a, i): return self.emit({'k': 'check.index', 'array': loc(a), 'index': i})
    def newsize(self, n): return self.emit({'k': 'check.newsize', 'length': n})
    def div(self, d): return self.emit({'k': 'check.divisor', 'divisor': d})
    # arrays
    def aload(self, x, a, i, t=None):
        self.nn(a); self.idx(a, i)
        at = self.type_of(a)[1:]
        return self.assign(x, {'k': 'load', 'place': elem(a, i)}, t=t or ('I' if at in 'ZBSCI' else at))
    def astore(self, a, i, v):
        self.nn(a); self.idx(a, i)
        return self.emit({'k': 'store', 'place': elem(a, i), 'value': v})
    def newarr(self, x, t, n):
        self.newsize(n)
        return self.assign(x, {'k': 'newarray', 'type': t, 'length': n}, t=t)
    def newarr2(self, x, t, n, m):
        self.newsize(n); self.newsize(m)
        return self.assign(x, {'k': 'multianewarray', 'type': t, 'lengths': [n, m]}, t=t)
    # objects
    def new(self, x, cls):
        return self.assign(x, {'k': 'new', 'class': cls}, t=cdesc(cls))
    def getf(self, x, b, cls, f, ftype):
        self.nn(b)
        t = 'I' if ftype in ('Z', 'B', 'S', 'C', 'I') else ftype
        return self.assign(x, {'k': 'load', 'place': fld(b, cls, f)}, t=t)
    def putf(self, b, cls, f, v):
        self.nn(b)
        return self.emit({'k': 'store', 'place': fld(b, cls, f), 'value': v})
    # calls
    def call(self, target, args, dispatch=None, dst=None, ret=None, recv_nn=True):
        node = {'k': 'call', 'target': target, 'args': args}
        inst = target.split('#')[1].startswith('<init>') or dispatch is not None
        if dispatch is not None: node['dispatch'] = dispatch
        if dispatch is not None and recv_nn and args and args[0]['k'] == 'load':
            self.nn(args[0]['place']['name'])
        if dst is None:
            st = dict(node); st['line'] = nl(); self.body.append(st); return st
        return self.assign(dst, node, t=ret)
    def ret_(self, v=None):
        st = {'k': 'return'}
        if v is not None: st['value'] = v
        return self.emit(st)
    def throw(self, cls): return self.emit({'k': 'throw', 'class': cls})
    # control
    def if_(self, cond, then, els=None):
        st = {'k': 'if', 'cond': cond, 'then': [], 'else': [], 'line': nl()}
        self.body.append(st)
        for key, fn in (('then', then), ('else', els)):
            if fn is None: continue
            self.stack.append(st[key]); fn(); self.stack.pop()
        return st
    def loop(self, body):
        lid = self.ids; self.ids += 1
        st = {'k': 'loop', 'id': lid, 'body': []}
        self.body.append(st)
        self.stack.append(st['body']); body(lid); self.stack.pop()
        return st
    def brk(self, t): return self.emit({'k': 'break', 'target': t}, line=False)
    def cont(self, t): return self.emit({'k': 'continue', 'target': t}, line=False)
    # result
    def done(self):
        locs = [{'name': n, 'type': t} for n, t in self.locals.items() if n not in [p for p, _ in self.params]]
        return {'id': self.id, 'compiler': self.compiler,
                'params': [{'name': n, 'type': t, 'nullable': False, 'unsigned': False} for n, t in self.params],
                'ret': {'type': self.ret, 'nullable': False, 'unsigned': False},
                'locals': locs, 'body': self.stack[0]}

def klass(name, kind='final', fields=(), sup='java.lang.Object'):
    return {'name': name, 'kind': kind, 'super': sup,
            'fields': [{'name': n, 'type': t, 'final': fin, 'nullable': False, 'unsigned': False} for n, t, fin in fields]}

def refused(mid, reasons, compiler='javac'):
    return {'id': mid, 'compiler': compiler, 'refused': reasons}

def doc(methods, classes=()):
    d = {'schema': 'achates-ir/0.1', 'methods': sorted(methods, key=lambda m: m['id'].encode())}
    if classes: d['classes'] = sorted(classes, key=lambda c: c['name'].encode())
    return d
