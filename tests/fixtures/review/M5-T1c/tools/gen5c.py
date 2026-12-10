#!/usr/bin/env python3
"""M5-T1c review: IR documents with extracted constants (docs/ir-spec.md 2.7, 3.1 `static`), each with the Java program it stands for.

    tools/gen5c.py <out dir> <first seed> <count> [edges]

For each seed s, <out dir>/g<s>/doc.ir.json (a valid document of M5: holders of constants and the reader methods of class g<s>.R) and
<out dir>/g<s>/java/g<s>/R.java (the same holders as `static final` fields with initializers, and the same methods). With `edges`,
<out dir>/edges/ too (package c6): one document of fixed shapes (the names of naming.md's encoding: a nested holder, a holder of BMP and
supplementary letters with a combining mark in a field name; every element type at the edges of its range; a table of N = 1024
elements; rows of length 0; the reader's own class as a holder).

The methods are drawn from shapes that follow docs/ownership.md section 6, `statics`, and docs/naming.md, "Reads and ownership": a
scalar read at the access width (narrow returns too), an element at the end of a chain of rows, a row's length, sums over every row in
nested loops, a row or a table handed to a read-only helper, a parameter written from a table's values and through a callee that writes
it beside a borrowed row, a fresh array of copied scalars returned, a row kept across the rebinding of its table's local, joins that bind
one path on both arms, recursion over a table, an outlined block that reads a constant, a switch over a table's value; and a few shapes
the checker refuses (a table returned, written, stored, or a table read by a callee). The Java of a method is the same computation (the IR
need not be what a lifter writes, only mean the same: docs/ir-spec.md section 4); its constants are what <clinit> leaves in the fields.
Not product code; nothing here reads frontend/.
"""
import json, os, random, sys

MIN = {'Z': 0, 'B': -128, 'S': -32768, 'C': 0, 'I': -2**31, 'J': -2**63}
MAX = {'Z': 1, 'B': 127, 'S': 32767, 'C': 65535, 'I': 2**31 - 1, 'J': 2**63 - 1}
JTYPE = {'Z': 'boolean', 'B': 'byte', 'S': 'short', 'C': 'char', 'I': 'int', 'J': 'long'}
OPS = {'add': '+', 'sub': '-', 'mul': '*', 'and': '&', 'or': '|', 'xor': '^'}
CMP = {'icmplt': '<', 'icmpge': '>=', 'icmpeq': '==', 'icmpne': '!=', 'icmpgt': '>', 'icmple': '<='}


def leaf(t): return t.lstrip('[')
def dims(t): return len(t) - len(t.lstrip('['))
def access(t): return t if t.startswith('[') else ('J' if t == 'J' else 'I')
def jtype(t): return JTYPE[leaf(t)] + '[]' * dims(t) if t.startswith('[') or t in JTYPE else t


def jlit(t, v):
    """A Java literal of an element or scalar of type t."""
    if t == 'Z': return 'true' if v else 'false'
    if t == 'J': return 'Long.MIN_VALUE' if v == MIN['J'] else '%dL' % v
    if t == 'I': return 'Integer.MIN_VALUE' if v == MIN['I'] else str(v)
    return '(%s) %d' % (JTYPE[t], v) if v >= 0 else '(%s) (%d)' % (JTYPE[t], v)


def jinit(t, v):
    if not t.startswith('['): return jlit(t, v)
    return '{' + ', '.join(jinit(t[1:], x) for x in v) + '}'


# ---------------------------------------------------------------- expressions: tuples rendered to IR and to Java

def C(v, t='I'): return ('c', t, v)
def V(n): return ('v', n)
def B(op, l, r, t='I'): return ('b', ('l' if t == 'J' else 'i') + op, l, r, op)
def I2L(e): return ('cv', 'i2l', e)
def L2I(e): return ('cv', 'l2i', e)


def ir(e):
    k = e[0]
    if k == 'c': return {'k': 'const', 'type': e[1], 'value': str(e[2])}
    if k == 'v': return {'k': 'load', 'place': {'k': 'local', 'name': e[1]}}
    if k == 'b': return {'k': 'binop', 'op': e[1], 'left': ir(e[2]), 'right': ir(e[3])}
    if k == 'cv': return {'k': 'conv', 'op': e[1], 'arg': ir(e[2])}
    if k == 'alen': return {'k': 'alen', 'array': {'k': 'local', 'name': e[1]}}
    if k == 'cmp': return {'k': 'cmp', 'op': e[1], 'left': ir(e[2]), 'right': ir(e[3])}
    raise ValueError(e)


def java(e):
    k = e[0]
    if k == 'c': return jlit(e[1], e[2]) if e[2] >= 0 or e[1] in ('I', 'J') else str(e[2])
    if k == 'v': return e[1]
    if k == 'b': return '(%s %s %s)' % (java(e[2]), OPS[e[4]], java(e[3]))
    if k == 'cv': return '((long) %s)' % java(e[2]) if e[1] == 'i2l' else '((int) %s)' % java(e[2])
    if k == 'alen': return '%s.length' % e[1]
    if k == 'cmp': return '%s %s %s' % (java(e[2]), CMP[e[1]], java(e[3]))
    raise ValueError(e)


# ---------------------------------------------------------------- a method, written as IR and as Java side by side

class Method:
    def __init__(self, cls, name, params, ret):
        self.cls, self.name, self.params, self.rtype = cls, name, params, ret
        desc = ''.join(t for _, t in params)
        self.id = '%s#%s(%s)%s' % (cls, name, desc, ret)
        self.types = dict(params)
        self.locals = []                 # (name, type), in the order of the first assignment in the text
        self.body, self.jbody = [], []
        self.cur, self.jcur, self.ind = self.body, self.jbody, 2
        self.loops = 0
        self.outlines = []
        self.reads = set()               # the field triples the method reads
        self.calls = []

    def local(self, x, t):
        if x not in self.types:
            self.types[x] = t
            self.locals.append((x, t))
        elif self.types[x] != t:
            raise ValueError('%s: %s is %s, not %s' % (self.id, x, self.types[x], t))

    def emit(self, node, jline):
        self.cur.append(node)
        if jline is not None: self.jcur.append('  ' * self.ind + jline)

    # statements
    def static(self, x, holder, key):
        cls, f, t = key
        self.reads.add(key)
        self.local(x, access(t))
        self.emit({'k': 'assign', 'local': x, 'value': {'k': 'load', 'place': {'k': 'static', 'class': cls, 'name': f, 'type': t}}},
                  '%s = %s.%s%s;' % (x, holder, f, ' ? 1 : 0' if t == 'Z' else ''))

    def let(self, x, e, t='I'):
        self.local(x, t)
        self.emit({'k': 'assign', 'local': x, 'value': ir(e)}, '%s = %s;' % (x, java(e)))

    def copy(self, x, y):
        self.local(x, self.types[y])
        self.emit({'k': 'assign', 'local': x, 'value': ir(V(y))}, '%s = %s;' % (x, y))

    def null(self, x, t):
        self.local(x, t)
        self.emit({'k': 'assign', 'local': x, 'value': {'k': 'const', 'type': t, 'value': 'null'}}, '%s = null;' % x)

    def nonnull(self, a): self.emit({'k': 'check.nonnull', 'place': {'k': 'local', 'name': a}}, None)

    def get(self, x, a, i):
        t = self.types[a][1:]
        self.nonnull(a)
        self.emit({'k': 'check.index', 'array': {'k': 'local', 'name': a}, 'index': ir(i)}, None)
        self.local(x, access(t))
        self.emit({'k': 'assign', 'local': x, 'value': {'k': 'load', 'place': {'k': 'elem', 'array': {'k': 'local', 'name': a}, 'index': ir(i)}}},
                  '%s = %s[%s]%s;' % (x, a, java(i), ' ? 1 : 0' if t == 'Z' else ''))

    def put(self, a, i, v):
        t = self.types[a][1:]
        self.nonnull(a)
        self.emit({'k': 'check.index', 'array': {'k': 'local', 'name': a}, 'index': ir(i)}, None)
        jv = java(v)
        if t == 'Z': jv = '((%s) & 1) != 0' % jv
        elif t in ('B', 'S', 'C'): jv = '(%s) %s' % (JTYPE[t], jv)
        self.emit({'k': 'store', 'place': {'k': 'elem', 'array': {'k': 'local', 'name': a}, 'index': ir(i)}, 'value': ir(v)},
                  '%s[%s] = %s;' % (a, java(i), jv))

    def alen(self, x, a):
        self.nonnull(a)
        self.let(x, ('alen', a))

    def newarr(self, x, t, n):
        self.emit({'k': 'check.newsize', 'length': ir(n)}, None)
        self.local(x, t)
        self.emit({'k': 'assign', 'local': x, 'value': {'k': 'newarray', 'type': t, 'length': ir(n)}}, '%s = new %s[%s];' % (x, JTYPE[t[1]], java(n)))

    def call(self, x, callee, args):
        self.calls.append(callee)
        node = {'k': 'call', 'target': callee.id, 'args': [ir(a) for a in args]}
        ja = ', '.join(java(a) for a in args)
        if x is None: self.emit(node, '%s(%s);' % (callee.name, ja)); return
        self.local(x, access(callee.rtype))
        self.emit({'k': 'assign', 'local': x, 'value': node}, '%s = %s(%s);' % (x, callee.name, ja))

    def ret(self, e=None):
        if e is None: self.emit({'k': 'return'}, 'return;'); return
        if self.rtype in ('Z', 'B', 'S', 'C'):
            to = {'Z': 'toBool', 'B': 'toByte', 'S': 'toShort', 'C': 'toChar'}[self.rtype]
            self.emit({'k': 'return', 'value': {'k': 'conv', 'op': to, 'arg': ir(e)}},
                      'return %s;' % (('(%s & 1) != 0' % java(e)) if self.rtype == 'Z' else '(%s) %s' % (JTYPE[self.rtype], java(e))))
        else: self.emit({'k': 'return', 'value': ir(e)}, 'return %s;' % java(e))

    def _nest(self, fill):
        arr, jl = [], []
        saved = (self.cur, self.jcur, self.ind)
        self.cur, self.jcur, self.ind = arr, jl, self.ind + 1
        fill()
        self.cur, self.jcur, self.ind = saved
        return arr, jl

    def if_(self, cond, then, els=None):
        node = {'k': 'if', 'cond': ir(cond)}
        self.cur.append(node)
        a, ja = self._nest(then)
        b, jb = self._nest(els or (lambda: None))
        node['then'], node['else'] = a, b
        pad = '  ' * self.ind
        self.jcur.append(pad + 'if (%s) {' % java(cond)); self.jcur.extend(ja)
        if jb: self.jcur.append(pad + '} else {'); self.jcur.extend(jb)
        self.jcur.append(pad + '}')

    def loop(self, body):
        lid = self.loops; self.loops += 1
        node = {'k': 'loop', 'id': lid}
        self.cur.append(node)
        a, ja = self._nest(lambda: body(lid))
        node['body'] = a
        pad = '  ' * self.ind
        self.jcur.append(pad + 'L%d: while (true) {' % lid); self.jcur.extend(ja); self.jcur.append(pad + '}')

    def brk(self, lid): self.emit({'k': 'break', 'target': lid}, 'break L%d;' % lid)
    def cont(self, lid): self.emit({'k': 'continue', 'target': lid}, 'continue L%d;' % lid)

    def switch(self, sel, cases, dflt):
        node = {'k': 'switch', 'selector': ir(sel)}
        self.cur.append(node)
        pad = '  ' * self.ind
        self.jcur.append(pad + 'switch (%s) {' % java(sel))
        out = []
        for keys, fill in cases:
            a, ja = self._nest(fill)
            out.append({'keys': [str(k) for k in keys], 'body': a})
            for k in keys: self.jcur.append(pad + 'case %d:' % k)
            self.jcur.append(pad + '{'); self.jcur.extend(ja); self.jcur.append(pad + '}')
        d, jd = self._nest(dflt)
        node['cases'], node['default'] = out, d
        self.jcur.append(pad + 'default: {'); self.jcur.extend(jd); self.jcur.append(pad + '}')
        self.jcur.append(pad + '}')

    def outlined(self, fill):
        """An outlined block (docs/ir-spec.md 3.5): its statements in the outline's body, the Java inline."""
        oid = len(self.outlines)
        self.cur.append({'k': 'outlined', 'outline': oid})
        self.jcur.append('/*outlined %d*/' % oid)
        self.outlines.append((oid, fill))

    def finish(self):
        # outline bodies come after `body` in the order of V-LOC-1 and V-LBL-1: written last, inlined in the Java at their place
        outs = []
        self._outline_java = {}
        for oid, fill in self.outlines:
            arr, jl = self._nest(fill)
            outs.append({'id': oid, 'body': arr})
            self._outline_java[oid] = jl
        rec = {'id': self.id, 'compiler': 'javac',
               'params': [{'name': n, 'type': t, 'nullable': False, 'unsigned': False} for n, t in self.params],
               'ret': {'type': self.rtype, 'nullable': False, 'unsigned': False},
               'locals': [{'name': n, 'type': t} for n, t in self.locals], 'body': self.body}
        if outs: rec['outlines'] = outs
        return rec

    def java_text(self):
        ps = ', '.join('%s %s' % (jtype(t), n) for n, t in self.params)
        rt = 'void' if self.rtype == 'V' else jtype(self.rtype)
        lines = ['  static %s %s(%s) {' % (rt, self.name, ps)]
        for n, t in self.locals:
            lines.append('    %s %s = %s;' % (jtype(t), n, 'null' if t.startswith('[') else ('0L' if t == 'J' else '0')))
        for line in self.jbody:
            if line.strip().startswith('/*outlined '):
                oid = int(line.strip()[len('/*outlined '):-2])
                lines.extend(self._outline_java[oid])
            else: lines.append(line)
        lines.append('  }')
        return '\n'.join(lines)


# ---------------------------------------------------------------- a document

class Doc:
    def __init__(self, seed, pkg='c5'):
        self.rng = random.Random(seed)
        self.pkg = pkg
        self.holders = {}    # binary class name -> Java name (as written in the reader), list of (field, type, value)
        self.methods = []
        self.n = 0

    def holder(self, binary, javaname):
        self.holders.setdefault(binary, (javaname, []))
        return javaname

    def value(self, t, depth=0, size=None):
        r = self.rng
        if not t.startswith('['):
            pick = r.random()
            if pick < 0.3: return r.choice([MIN[t], MAX[t]])
            if pick < 0.5: return r.choice([0, 1, -1 if MIN[t] < 0 else MAX[t] - 1])
            return r.randint(MIN[t], MAX[t])
        n = size if size is not None else r.choice([0, 1, 2, 3, 3, 4])
        return [self.value(t[1:], depth + 1) for _ in range(n)]

    def field(self, binary, t, value=None, name=None):
        jn, fs = self.holders[binary]
        name = name or '%s%d' % ('T' if t.startswith('[') else 'N', len(fs))
        if value is None: value = self.value(t)
        fs.append((name, t, value))
        return (binary, name, t), jn, value

    def method(self, name, params, ret):
        m = Method(self.pkg + '.R', name, params, ret)
        self.methods.append(m)
        return m

    def write(self, out):
        os.makedirs(os.path.join(out, 'java', self.pkg), exist_ok=True)
        reads = set()
        recs = []
        for m in self.methods: recs.append(m.finish()); reads |= m.reads
        recs.sort(key=lambda r: r['id'].encode('utf-8'))
        consts = []
        values = {}
        for binary, (jn, fs) in self.holders.items():
            for f, t, v in fs: values[(binary, f, t)] = v
        for key in sorted(reads, key=lambda k: tuple(s.encode('utf-8') for s in k)):
            cls, f, t = key
            v = values[key]
            if not t.startswith('['):
                consts.append({'class': cls, 'name': f, 'type': t, 'value': str(v)})
                continue
            nodes = []
            def walk(x, tt):
                kids = [walk(y, tt[1:]) for y in x] if tt[1:].startswith('[') else [str(y) for y in x]
                nodes.append({'id': len(nodes), 'type': tt, 'elements': kids})
                return len(nodes) - 1
            root = walk(v, t)
            consts.append({'class': cls, 'name': f, 'type': t, 'root': root, 'arrays': nodes})
        doc = {'schema': 'achates-ir/0.1', 'methods': recs}
        if consts: doc['constants'] = consts
        with open(os.path.join(out, 'doc.ir.json'), 'w', encoding='utf-8') as fh:
            json.dump(doc, fh, ensure_ascii=False)
            fh.write('\n')
        # Java: the holders (nested ones inside their outer class), then the reader
        src = ['package %s;' % self.pkg, '']
        outer = {}
        for binary, (jn, fs) in sorted(self.holders.items()):
            simple = binary[len(self.pkg) + 1:]
            body = ['  static final %s %s = %s;' % (jtype(t), f, jinit(t, v)) for f, t, v in fs]
            if '$' in simple:
                o, inner = simple.split('$', 1)
                outer.setdefault(o, []).append('  static final class %s {\n%s\n  }' % (inner, '\n'.join('  ' + b for b in body)))
            elif simple != 'R':
                outer.setdefault(simple, []).extend(body)
        for o, body in outer.items():
            src.append('final class %s {' % o); src.extend(body); src.append('}'); src.append('')
        src.append('public final class R {')
        if self.pkg + '.R' in self.holders:
            for f, t, v in self.holders[self.pkg + '.R'][1]: src.append('  static final %s %s = %s;' % (jtype(t), f, jinit(t, v)))
        for m in self.methods: src.append(m.java_text())
        src.append('}')
        with open(os.path.join(out, 'java', self.pkg, 'R.java'), 'w', encoding='utf-8') as fh:
            fh.write('\n'.join(src) + '\n')


# ---------------------------------------------------------------- the shapes

def helpers(d):
    """Read-only helpers and one writer, shared by the shapes that call."""
    h = {}
    for t in ('[I', '[J', '[B', '[C'):
        m = d.method('at' + t[1], [('a', t), ('i', 'I')], access(t[1]))
        m.get('x', 'a', V('i')); m.ret(V('x'))
        h['at' + t[1]] = m
    m = d.method('at2', [('a', '[[I'), ('i', 'I'), ('j', 'I')], 'I')
    m.get('r', 'a', V('i')); m.get('x', 'r', V('j')); m.ret(V('x')); h['at2'] = m
    m = d.method('first', [('dst', '[I'), ('src', '[I')], 'V')   # writes dst, reads src
    m.get('x', 'src', C(0)); m.put('dst', C(0), B('add', V('x'), C(1))); m.ret(); h['first'] = m
    m = d.method('sumRow', [('a', '[I')], 'I')
    m.let('s', C(0)); m.let('i', C(0))
    def body(l):
        m.alen('n', 'a')
        m.if_(('cmp', 'icmpge', V('i'), V('n')), lambda: m.brk(l))
        m.get('x', 'a', V('i')); m.let('s', B('add', V('s'), V('x'))); m.let('i', B('add', V('i'), C(1)))
    m.loop(body); m.ret(V('s')); h['sumRow'] = m
    return h


def shapes(d, h, holders):
    r = d.rng
    out = []
    def table(t, size=None):
        hb = r.choice(holders)
        return d.field(hb, t, None if size is None else d.value(t, size=size))
    k = 0
    def name(base):
        nonlocal k; k += 1
        return '%s%d' % (base, k)

    # scalars at the access width, and narrow returns
    for t in ('Z', 'B', 'S', 'C', 'I', 'J'):
        key, jn, _ = table(t)
        m = d.method(name('sc'), [], access(t)); m.static('x', jn, key); m.ret(V('x'))
        if t in ('Z', 'B', 'S', 'C'):
            m = d.method(name('nr'), [], t); m.static('x', jn, key); m.ret(V('x'))
    # an element at the end of a chain of rows, every leaf type
    for t in ('[I', '[J', '[B', '[S', '[C', '[Z', '[[I', '[[[J', '[[Z', '[[C'):
        key, jn, _ = table(t)
        n = dims(t)
        m = d.method(name('el'), [('i%d' % j, 'I') for j in range(n)], access(leaf(t)))
        m.static('t0', jn, key)
        for j in range(1, n): m.get('t%d' % j, 't%d' % (j - 1), V('i%d' % (j - 1)))
        m.get('x', 't%d' % (n - 1), V('i%d' % (n - 1))); m.ret(V('x'))
    # the length of a row
    key, jn, _ = table('[[I')
    m = d.method(name('len'), [('i', 'I')], 'I'); m.static('t', jn, key); m.alen('a', 't'); m.get('r', 't', V('i')); m.alen('b', 'r')
    m.ret(B('add', B('mul', V('a'), C(100)), V('b')))
    # sums over every row, nested loops (long and int leaves)
    for t in ('[[I', '[[J', '[[B'):
        key, jn, _ = table(t)
        lt = 'J' if leaf(t) == 'J' else 'I'
        m = d.method(name('sum'), [], lt)
        m.static('t', jn, key); m.let('s', C(0, lt), lt); m.let('i', C(0))
        def outer(l0, m=m, lt=lt):
            m.alen('n', 't'); m.if_(('cmp', 'icmpge', V('i'), V('n')), lambda: m.brk(l0))
            m.get('row', 't', V('i')); m.let('j', C(0))
            def inner(l1):
                m.alen('k', 'row'); m.if_(('cmp', 'icmpge', V('j'), V('k')), lambda: m.brk(l1))
                m.get('x', 'row', V('j')); m.let('s', B('add', V('s'), V('x'), lt), lt); m.let('j', B('add', V('j'), C(1)))
            m.loop(inner); m.let('i', B('add', V('i'), C(1)))
        m.loop(outer); m.ret(V('s'))
    # a row and a table handed to read-only helpers
    key, jn, _ = table('[[I')
    m = d.method(name('cr'), [('i', 'I'), ('j', 'I')], 'I'); m.static('t', jn, key); m.get('r', 't', V('i'))
    m.call('x', h['atI'], [V('r'), V('j')]); m.call('y', h['at2'], [V('t'), V('i'), V('j')]); m.call('z', h['sumRow'], [V('r')])
    m.ret(B('add', B('add', V('x'), V('y')), V('z')))
    for t in ('[J', '[B', '[C'):
        key, jn, _ = table(t)
        m = d.method(name('cx'), [('i', 'I')], access(t[1])); m.static('t', jn, key); m.call('x', h['at' + t[1]], [V('t'), V('i')]); m.ret(V('x'))
    # a parameter written from a table's values, and through a callee that writes it beside a borrowed row
    key, jn, _ = table('[I')
    m = d.method(name('fill'), [('p', '[I')], 'V'); m.static('t', jn, key); m.let('i', C(0))
    def fl(l, m=m):
        m.alen('n', 'p'); m.if_(('cmp', 'icmpge', V('i'), V('n')), lambda: m.brk(l))
        m.alen('k', 't'); m.if_(('cmp', 'icmpge', V('i'), V('k')), lambda: m.brk(l))
        m.get('x', 't', V('i')); m.put('p', V('i'), B('xor', V('x'), C(r.randint(-9, 9)))); m.let('i', B('add', V('i'), C(1)))
    m.loop(fl); m.ret()
    key, jn, _ = table('[[I')
    m = d.method(name('wb'), [('p', '[I'), ('i', 'I')], 'I'); m.static('t', jn, key); m.get('r', 't', V('i'))
    m.call(None, h['first'], [V('p'), V('r')]); m.get('x', 'p', C(0)); m.ret(V('x'))
    # a fresh array of copied scalars, returned
    key, jn, _ = table('[I')
    m = d.method(name('fresh'), [], '[I'); m.static('t', jn, key); m.alen('n', 't'); m.newarr('f', '[I', V('n')); m.let('i', C(0))
    def cp(l, m=m):
        m.if_(('cmp', 'icmpge', V('i'), V('n')), lambda: m.brk(l))
        m.get('x', 't', V('i')); m.put('f', V('i'), B('mul', V('x'), C(3))); m.let('i', B('add', V('i'), C(1)))
    m.loop(cp); m.ret(V('f'))
    # P(0), A(0) and two frozen roots in one method: a row kept across the rebinding of its table's local to null and back, a second
    # table, the parameter written from both, a fresh array written and read (the builder's `mix`, as a document with its JVM)
    key, jn, _ = table('[[I'); key2, jn2, _ = table('[I')
    m = d.method(name('mix'), [('p', '[I'), ('c', 'I')], 'I'); m.static('t', jn, key); m.get('row', 't', C(0)); m.static('u', jn2, key2)
    m.null('t', '[[I'); m.get('x', 'row', V('c')); m.get('y', 'u', C(0)); m.put('p', C(0), B('add', V('x'), V('y')))
    m.newarr('f', '[I', C(2)); m.put('f', C(1), V('y')); m.get('q', 'f', C(1))
    m.static('t', jn, key); m.get('z', 't', C(0)); m.alen('w', 'z'); m.ret(B('add', B('add', V('x'), V('w')), V('q')))
    # joins that bind one path on both arms, and a switch over a table's value
    key, jn, _ = table('[[I')
    m = d.method(name('join'), [('c', 'I'), ('j', 'I')], 'I'); m.static('t', jn, key)
    m.if_(('cmp', 'icmpgt', V('c'), C(0)), lambda: m.get('r', 't', C(0)), lambda: m.get('r', 't', C(0)))
    m.get('x', 'r', V('j')); m.ret(V('x'))
    key, jn, _ = table('[I')
    m = d.method(name('sw'), [('i', 'I')], 'I'); m.static('t', jn, key); m.get('x', 't', V('i'))
    m.switch(L2I(I2L(V('x'))), [([MIN['I']], lambda: m.ret(C(11))), ([0, 1], lambda: m.ret(C(10)))], lambda: m.ret(B('sub', V('x'), C(1))))
    # recursion over a table (the depth bounded by the table, not by an input)
    key, jn, _ = table('[I')
    m = d.method(name('rec'), [('n', 'I')], 'I'); m.static('t', jn, key); m.alen('k', 't')
    m.if_(('cmp', 'icmpge', V('n'), V('k')), lambda: m.ret(C(0)))
    m.if_(('cmp', 'icmplt', V('n'), C(0)), lambda: m.ret(C(-1)))
    m.get('x', 't', V('n')); m.call('y', m, [B('add', V('n'), C(1))]); m.ret(B('add', V('x'), V('y')))
    # an outlined block that reads a constant
    key, jn, _ = table('[J')
    m = d.method(name('out'), [('i', 'I')], 'J')
    m.outlined(lambda m=m, jn=jn, key=key: (m.static('t', jn, key), m.get('x', 't', V('i'))))
    m.ret(V('x'))
    # a local rebound between two tables, or a table and a parameter, on one arm or in a later turn of a loop: the checker must follow
    # each binding (or refuse), and the JVM tells a model that reads the other table
    keyA, jnA, _ = table('[I', size=3); keyB, jnB, _ = table('[I', size=3)
    m = d.method(name('rb'), [('c', 'I')], 'I'); m.static('t', jnA, keyA)
    m.if_(('cmp', 'icmpgt', V('c'), C(0)), lambda: m.static('t', jnB, keyB)); m.get('x', 't', C(1)); m.ret(V('x'))
    m = d.method(name('rb'), [('c', 'I')], 'I'); m.static('t', jnA, keyA); m.get('r', 't', C(0))
    m.if_(('cmp', 'icmpgt', V('c'), C(0)), lambda: m.static('t', jnB, keyB), lambda: m.null('t', '[I'))
    m.if_(('cmp', 'icmpgt', V('c'), C(0)), lambda: m.get('y', 't', C(2)), lambda: m.let('y', C(5)))
    m.ret(B('add', V('r'), V('y')))
    m = d.method(name('rb'), [('p', '[I'), ('c', 'I')], 'I'); m.static('t', jnA, keyA)
    m.if_(('cmp', 'icmpgt', V('c'), C(0)), lambda: m.copy('t', 'p')); m.get('x', 't', C(0)); m.ret(V('x'))
    m = d.method(name('rb'), [], 'I'); m.static('t', jnA, keyA); m.let('s', C(0)); m.let('i', C(0))
    def lp(l, m=m):
        m.if_(('cmp', 'icmpge', V('i'), C(3)), lambda: m.brk(l))
        m.get('x', 't', V('i')); m.let('s', B('add', B('mul', V('s'), C(31)), V('x'))); m.static('t', jnB, keyB)
        m.let('i', B('add', V('i'), C(1)))
    m.loop(lp); m.ret(V('s'))
    m = d.method(name('ct'), [], 'I'); m.static('t', jnA, keyA); m.let('s', C(0)); m.let('i', C(-1))
    def lc(l, m=m):
        m.let('i', B('add', V('i'), C(1)))
        m.alen('n', 't'); m.if_(('cmp', 'icmpge', V('i'), V('n')), lambda: m.brk(l))
        m.get('x', 't', V('i')); m.if_(('cmp', 'icmplt', V('x'), C(0)), lambda: m.cont(l))
        m.let('s', B('add', V('s'), V('x')))
    m.loop(lc); m.ret(V('s'))
    # a join point in a recursive method (a function of its own in a cycle), the table's local live across it
    key, jn, _ = table('[I')
    m = d.method(name('rj'), [('n', 'I')], 'I'); m.static('t', jn, key); m.alen('k', 't')
    m.if_(('cmp', 'icmpge', V('n'), V('k')), lambda: m.ret(C(1)))
    m.if_(('cmp', 'icmplt', V('n'), C(0)), lambda: m.let('x', C(7)), lambda: m.get('x', 't', V('n')))
    m.get('z', 't', C(0)); m.call('y', m, [B('add', V('n'), C(1))]); m.ret(B('add', B('xor', V('x'), V('z')), V('y')))
    # refused by the checker: a table returned, written, stored into a fresh array of rows, read by a callee
    key, jn, _ = table('[I')
    m = d.method(name('bad'), [], '[I'); m.static('t', jn, key); m.ret(V('t'))
    key, jn, _ = table('[I', size=2)
    m = d.method(name('bad'), [], 'V'); m.static('t', jn, key); m.put('t', C(0), C(7)); m.ret()
    key, jn, _ = table('[I', size=1)
    m = d.method(name('bad'), [], 'I'); m.static('t', jn, key); m.call(None, h['first'], [V('t'), V('t')]); m.ret(C(0))
    reader = d.method(name('rd'), [('a', '[I')], 'I'); reader.static('t', jn, key); reader.get('x', 't', C(0)); reader.ret(V('x'))
    m = d.method(name('bad'), [], 'I'); m.static('t', jn, key); m.call('x', reader, [V('t')]); m.ret(V('x'))


def gen(seed):
    d = Doc(seed, 'g%d' % seed)
    p = d.pkg + '.'
    holders = [p + 'H0', p + 'H1']
    d.holder(p + 'H0', 'H0'); d.holder(p + 'H1', 'H1')
    if d.rng.random() < 0.5: d.holder(p + 'H0$In', 'H0.In'); holders.append(p + 'H0$In')
    if d.rng.random() < 0.5: d.holder(p + 'R', 'R'); holders.append(p + 'R')
    h = helpers(d)
    shapes(d, h, holders)
    return d


def edges():
    d = Doc(0, 'c6')
    d.holder('c6.Hπ', 'Hπ'); d.holder('c6.H0$In', 'H0.In'); d.holder('c6.Big', 'Big'); d.holder('c6.R', 'R'); d.holder('c6.H𝔸', 'H𝔸')
    k = 0
    for t in ('Z', 'B', 'S', 'C', 'I', 'J'):
        for v in (MIN[t], MAX[t]):
            k += 1
            key, jn, _ = d.field('c6.Hπ', t, v, 'é%d' % k)
            m = d.method('edge%d' % k, [], access(t)); m.static('x', jn, key); m.ret(V('x'))
        key, jn, _ = d.field('c6.H𝔸', '[' + t, [MIN[t], MAX[t], 0], '𝔸' + t)
        m = d.method('row' + t, [('i', 'I')], access(t)); m.static('a', jn, key); m.get('x', 'a', V('i')); m.ret(V('x'))
    key, jn, _ = d.field('c6.Big', '[I', [(i * 7919) % 2000003 - 1000001 for i in range(1024)], 'N1024')
    m = d.method('big', [('i', 'I')], 'I'); m.static('a', jn, key); m.get('x', 'a', V('i')); m.alen('n', 'a'); m.ret(B('add', V('x'), V('n')))
    key, jn, _ = d.field('c6.H0$In', '[[J', [[], [], [5], []], 'E')
    m = d.method('empties', [('i', 'I'), ('j', 'I')], 'J'); m.static('a', jn, key); m.get('r', 'a', V('i')); m.get('x', 'r', V('j')); m.ret(V('x'))
    key, jn, _ = d.field('c6.R', '[[[Z', [[[]], [], [[1, 0]]], 'own')
    m = d.method('own', [('i', 'I'), ('j', 'I'), ('k', 'I')], 'Z'); m.static('a', jn, key); m.get('r', 'a', V('i')); m.get('s', 'r', V('j'))
    m.get('x', 's', V('k')); m.ret(V('x'))
    return d


def main(argv):
    out, first, count = argv[0], int(argv[1]), int(argv[2])
    for s in range(first, first + count):
        gen(s).write(os.path.join(out, 'g%d' % s))
    if 'edges' in argv[3:]:
        edges().write(os.path.join(out, 'edges'))


if __name__ == '__main__':
    main(sys.argv[1:])
