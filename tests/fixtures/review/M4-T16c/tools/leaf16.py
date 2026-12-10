"""A second reading of the leaf rule, written from the text alone (docs/promise/assumptions.md section 1, "Leaf class" and
"Classes that an activation names", and section 4; docs/ownership.md section 3, the type classes, and section 8, item 7 and
"Callees"). It computes, for an IR document: the type class of each record (value, owned, open), the set N of classes that
each method's activation names, and whether the manifest lists `closed_world`. It is compared with the author's prototype
(docs/notes/ownership-m4/own.py) by judge16.py, on the hand-written cases and on random documents of the leaf profile.

`Reading(variant)` gives the readings that the text rules out, for the power checks (each must differ from the prototype
on some case): the names of the variants say what they drop or add."""
OBJ, REC = 'java.lang.Object', 'java.lang.Record'
PRIM = ('Z', 'B', 'S', 'C', 'I', 'J')
VARIANTS = ('ext-ignored', 'super-ignored', 'no-ctor-receiver', 'no-locals', 'no-fields', 'no-callees', 'direct-callees',
            'static-own-class', 'no-own-class', 'no-new', 'kind-final-only')

def is_cls(t): return t.startswith('L')
def cname(t): return t[1:-1].replace('/', '.')

def desc_params(mid):
    """the parameter descriptors of a method id's descriptor, so that the receiver is found by the count (docs/ir-spec.md 2.3)"""
    d = mid[mid.index('(') + 1:mid.index(')')]
    out = []; i = 0
    while i < len(d):
        j = i
        while d[j] == '[': j += 1
        if d[j] == 'L': j = d.index(';', j)
        out.append(d[i:j + 1]); i = j + 1
    return out

class Reading:
    def __init__(s, variant=''):
        assert variant in ('',) + VARIANTS, variant
        s.v = variant
    # ---- section 3: the type classes
    def final_class(s, c): return c['kind'] == 'final' and c['super'] in (OBJ, REC)
    def leaf_class(s, cls, c):
        if s.v == 'kind-final-only': return False
        if c['kind'] != 'class': return False
        if c['super'] != OBJ and s.v != 'super-ignored': return False
        if s.v != 'ext-ignored' and any(o['super'] == c['name'] for o in cls.values()): return False
        return True
    def plain(s, cls, c): return s.final_class(c) or s.leaf_class(cls, c)
    def type_classes(s, cls):
        """{name: 'value' | 'owned' | 'open'}: the least fixed point of rules 1 and 2 over the plain classes"""
        kind = {}
        changed = True
        while changed:
            changed = False
            for n, c in cls.items():
                if n in kind or not s.plain(cls, c): continue
                fs = c['fields']
                def value_t(t): return t in PRIM or (is_cls(t) and kind.get(cname(t)) == 'value')
                def owned_t(t): return t in PRIM or (t.startswith('[') and t.lstrip('[') in PRIM) or (is_cls(t) and kind.get(cname(t)) in ('value', 'owned'))
                if all(f['final'] and value_t(f['type']) for f in fs): kind[n] = 'value'; changed = True
                elif all(owned_t(f['type']) for f in fs): kind[n] = 'owned'; changed = True
        return {n: kind.get(n, 'open') for n in cls}
    # ---- section 8: the callees and the closure
    @staticmethod
    def calls(body):
        out = []
        def walk(b):
            for st in b:
                k = st['k']
                if k == 'call': out.append(st['target'])
                elif k == 'assign' and st['value']['k'] == 'call': out.append(st['value']['target'])
                elif k == 'if': walk(st['then']); walk(st['else'])
                elif k == 'loop': walk(st['body'])
        walk(body); return out
    @staticmethod
    def news(body):
        out = []
        def walk(b):
            for st in b:
                k = st['k']
                if k == 'assign' and st['value']['k'] == 'new': out.append(st['value']['class'])
                elif k == 'if': walk(st['then']); walk(st['else'])
                elif k == 'loop': walk(st['body'])
        walk(body); return out
    def closure(s, ms, mid):
        """the activation's methods: mid and every method it calls, directly or not, reachable or not, among those that have a body"""
        if s.v == 'no-callees': return [mid]
        out = []; todo = [mid]
        while todo:
            x = todo.pop(0)
            if x in out or x not in ms or 'refused' in ms[x]: continue
            out.append(x)
            if s.v == 'direct-callees' and x != mid: continue
            todo += s.calls(ms[x]['body'])
        return out
    # ---- section 1 of the promise: the classes that an activation names
    def names(s, cls, ms, mids):
        N = set()
        for mid in mids:
            m = ms[mid]
            is_ctor = mid.split('#')[1].startswith('<init>')
            is_inst = len(m['params']) == len(desc_params(mid)) + 1
            for k, p in enumerate(m['params']):
                if s.v == 'no-ctor-receiver' and is_ctor and k == 0: continue
                if is_cls(p['type']): N.add(cname(p['type']))
            if is_cls(m['ret']['type']): N.add(cname(m['ret']['type']))
            if s.v != 'no-locals':
                for l in m['locals']:
                    if is_cls(l['type']): N.add(cname(l['type']))
            if s.v != 'no-new': N.update(s.news(m['body']))
            own = mid.split('#')[0]
            if (is_inst or is_ctor) and s.v != 'no-own-class' and not (s.v == 'no-ctor-receiver' and is_ctor): N.add(own)
            if s.v == 'static-own-class': N.add(own)
        if s.v != 'no-fields':
            todo = list(N)
            while todo:
                c = todo.pop()
                if c not in cls: continue
                for f in cls[c]['fields']:
                    if is_cls(f['type']) and cname(f['type']) not in N: N.add(cname(f['type'])); todo.append(cname(f['type']))
        return N
    def has_cha(s, ms, mids):
        for mid in mids:
            def walk(b):
                for st in b:
                    k = st['k']
                    if k == 'call' and st.get('dispatch') == 'cha': return True
                    if k == 'assign' and st['value']['k'] == 'call' and st['value'].get('dispatch') == 'cha': return True
                    if k == 'if' and (walk(st['then']) or walk(st['else'])): return True
                    if k == 'loop' and walk(st['body']): return True
                return False
            if walk(ms[mid]['body']): return True
        return False
    # ---- the whole: per document
    def judge(s, docj):
        """-> (type classes, {mid: (closed_world, has_cha, names_leaf, N)} for every method with a body)"""
        cls = {c['name']: c for c in docj.get('classes', [])}
        ms = {m['id']: m for m in docj['methods']}
        tc = s.type_classes(cls)
        leaves = {n for n, c in cls.items() if s.leaf_class(cls, c)}
        out = {}
        for mid, m in ms.items():
            if 'refused' in m: continue
            act = s.closure(ms, mid)
            N = s.names(cls, ms, act)
            cha = s.has_cha(ms, act)
            nl = bool(N & leaves)
            out[mid] = (cha or nl, cha, nl, N)
        return tc, out
    def open_descriptors(s, docj, tc, mid):
        """the descriptors of open classes among the parameters, the result and the locals of a method (type-classes, section 6)"""
        m = next(x for x in docj['methods'] if x['id'] == mid)
        ts = [p['type'] for p in m['params']] + [m['ret']['type']] + [l['type'] for l in m['locals']]
        return sorted({t for t in ts if is_cls(t) and tc.get(cname(t), 'open') == 'open'})
