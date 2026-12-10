"""M6-T4c reviewer step after the triage dry run (2026-10-23), brought to M6-T4e's text at M6-T4e's reviewer step before round 1
(2026-10-23): the closed class trees over both readings of goldens4.py, the M4-T3a prototype (docs/notes/ownership-m4/own.py) and the
leaf rule read again (review/M4-T16d's judge16d.Reading over review/M4-T16c's leaf16, with names6's guard). Not product code. Both
readings are the M4 text's, which has no hierarchy: a class whose `super` is a node is no final class, an abstract class is no plain
class, and a node names no word. The texts read here:

  docs/ir-spec.md 2.6.1, the rule on the records (KS1, the table's right column): a *candidate record* is a marked record of kind
  `abstract` whose list has at least one entry; the *tree* of a candidate record R whose `super` is `java.lang.Object` is the smallest set
  of names holding R and, for each candidate record in it, every name its list names; it is *closed* when (c) every entry of a candidate's
  list has a record whose `super` is that candidate, (d) every name is R, a name whose record is of kind `final`, or a candidate record,
  and (e) no list names a name twice. Then each candidate record of the tree is a node and each `final` name a variant. "The rule: the
  marked records are exactly the nodes of the closed trees of the document" (a document that breaks it stops this module: no valid
  document does, V1 to V6);
  docs/ownership.md 3.1: "A variant is a type by section 3's final-class rules, with the single exception that its superclass is a node.
  No node on its chain may declare an instance field." A node "is a type only when no node of its tree declares an instance field and
  every variant of its tree is a type under the variant rule" (its tree: the root's, 2.6.1); "A node-typed field is judged in the same
  least fixed point as the other class-typed fields: it is supported when that node is supported. A cycle through a node and its
  variants remains open, including a cycle between trees" (so the typed nodes join the fixed point of section 3); "If all variants are
  value classes, copies share no owned footprint. If any is owned, uses of the node follow the owned-reference restrictions
  conservatively" (a typed node is a value class when every variant below it is one, else owned); "The boundary (promise v4). A
  supported node is a type at every ordinary class boundary" (no rule refuses a node parameter, `this`, result or field: M6-T4c's first
  boundary rule, KS7, is gone); "An ordinary instance method declared on a node is judged with its node-typed `this` by the same
  rules"; "its constructors remain the omitted delegations of ir-spec 6.1, not modeled constructor entries; a document that presents one
  as an entry is `UNSUPPORTED_TYPE:<node descriptor>`"; "Section 3's Class flow gains exactly one ordinary unequal-class flow: C into D
  when D is a node and C lies below D in its tree"; "The special downward flow is only `assign` with `narrow: true`"; "A test reads the
  tag, not fields; it introduces no root, borrowed path or summary write" (the prototype reads nothing of an expression it does not
  know: its `alens` and `mentions` give none for a `test`);
  docs/ownership.md 8, item 7: `closed_world` when the activation "names a node of a closed hierarchy"; the set N of "a leaf class or
  node that the activation names" holds the classes of M4's set "and the class of each field of a class type of each class in N; for
  each node in N, every class its permitted list names. The word is listed when N holds a leaf class or a node"; "M6's node trigger ...
  A test or narrowing uses the same named-class rule; a variant-only test does not name ancestor nodes, and the operation alone adds no
  trigger. A variant type alone does not name its ancestor nodes" (M6-T4c's match trigger, a `test` or a `narrow: true` assignment
  anywhere in the activation, is gone with M6-T4e's text).

Section 3's class-name guard holds for a node as for any class (names6). `install(own)` is idempotent; `reading(base)` gives the leaf
reading's class. Other readings, for goldens4.py's power (each one the text rules out), by ALT: 'marks' (the marks not read: a closed
tree read as open, M4's reading), 'nodefield' (a node's fields not read: an open tree read as closed), 'below' (a node a type when the
variants below it are, not every variant of its tree: an open tree read as closed), 'nodefieldopen' (a node-typed field open: M6-T4c's
first form), 'nonode' (no node trigger), 'match' (M6-T4c's match trigger in place of the node trigger), 'ks7' (M6-T4c's first boundary
rule: a node parameter, `this` included, or result, and any method declared on a node, refused), and in the prototype 'noflow' (no flow
into a node), 'nonarrow' (a narrowing judged as an ordinary flow), 'testuse' (a test's operand a use, as a field read is). Since M6-T4e's
reviewer step after the dry run, the leaf reading reads a reason UNSUPPORTED_TYPE of a typed variant or node, with a line, as a class flow
only where `unequal_flows` finds one at that line (a node receiver into a variant method's `this`, Round4eJ#callOne); 'noflowtree' (M4's
reading alone: a flow reason only into an open record) and 'flowany' (any such reason with a line taken as a flow, unread) are the
readings it rules out.
"""
import json
import names6   # noqa: E402  (the class-name guard of the prototype's plain classes, as names6.install's classify has it)

OBJ, REC = 'java.lang.Object', 'java.lang.Record'
PRIM = ('Z', 'B', 'S', 'C', 'I', 'J')
ALT = ''   # goldens4.py's reading plants set it around one judge

def is_cls(t): return t.startswith('L')
def cname(t): return t[1:-1].replace('/', '.')

def closed_trees(cls):
    """{root: [names of its tree]} for the closed trees of the records `cls` ({name: record}); the rule checked (ValueError when broken)"""
    marked = {n for n, c in cls.items() if c.get('sealed') is True}
    cand = lambda n: n in marked and cls[n]['kind'] == 'abstract' and len(cls[n].get('permitted', [])) > 0
    out, nodes = {}, set()
    for r, c in cls.items():
        if not cand(r) or c['super'] != OBJ:
            continue
        tree, closed, i = [r], True, 0
        while i < len(tree):
            n = tree[i]; i += 1
            if not cand(n):
                continue
            lst = cls[n]['permitted']
            if len(set(lst)) != len(lst): closed = False                                    # (e)
            for q in lst:
                if q not in cls or cls[q]['super'] != n: closed = False                      # (c)
                elif cls[q]['kind'] != 'final' and not cand(q): closed = False               # (d)
                if q not in tree: tree.append(q)
        if closed:
            out[r] = tree
            nodes |= {n for n in tree if cand(n)}
    if nodes != marked:
        raise ValueError('the marked records %s are not the nodes of the closed trees %s (docs/ir-spec.md 2.6.1, the rule)' % (sorted(marked), sorted(nodes)))
    return out

class Trees:
    """the hierarchy facts of a document's records"""
    def __init__(s, cls):
        s.cls = cls
        s.trees = {} if ALT == 'marks' else closed_trees(cls)
        s.nodes, s.variants, s.root = set(), set(), {}
        for r, tree in s.trees.items():
            for n in tree:
                s.root[n] = r
                (s.variants if cls[n]['kind'] == 'final' else s.nodes).add(n)
    def chain_ok(s, v):
        """no node on the variant's chain declares an instance field"""
        if ALT == 'nodefield': return True
        c = s.cls[v]['super']
        while c in s.nodes:
            if s.cls[c]['fields']: return False
            c = s.cls[c]['super']
        return True
    def below(s, n):
        """the variants below node n"""
        out = []
        for q in s.cls[n]['permitted']:
            out += [q] if q in s.variants else s.below(q)
        return out
    def node_kinds(s, kind):
        """{node: 'value' | 'owned'} for the typed nodes, given the variants' type classes `kind` (None or 'open' for an open one)"""
        out = {}
        for r, tree in s.trees.items():
            fields = ALT != 'nodefield' and any(s.cls[n]['fields'] for n in tree if n in s.nodes)
            if ALT != 'below' and (fields or any(kind.get(n) not in ('value', 'owned') for n in tree if n in s.variants)):
                continue
            for n in tree:
                if n in s.nodes and (ALT != 'below' or all(kind.get(v) in ('value', 'owned') for v in s.below(n))):
                    out[n] = 'value' if all(kind.get(v) == 'value' for v in s.below(n)) else 'owned'
        return out
    def lies_below(s, c, d):
        """C lies below the node D in its tree"""
        if d not in s.nodes or c not in s.root or s.root.get(d) != s.root[c]: return False
        x = s.cls[c]['super']
        while x in s.nodes:
            if x == d: return True
            x = s.cls[x]['super']
        return False

def matches(m):
    """a `test` expression or a `narrow: true` assignment anywhere in a method's body or outlines (any depth, reachable or not)"""
    hit = []
    def walk(x):
        if hit: return
        if isinstance(x, dict):
            if x.get('k') == 'test' or (x.get('k') == 'assign' and x.get('narrow') is True): hit.append(1); return
            for v in x.values(): walk(v)
        elif isinstance(x, list):
            for v in x: walk(v)
    walk(m.get('body', [])); walk(m.get('outlines', []))
    return bool(hit)

def has_match(ms, mids):
    """M6-T4c's match trigger (the reading 'match' alone since M6-T4e)"""
    return any(matches(ms[x]) for x in mids if x in ms)

def all_callees(m):
    """the targets of every call of a method's body and outlines, any depth (docs/ownership.md 8, "Callees")"""
    out = []
    def walk(x):
        if isinstance(x, dict):
            if x.get('k') == 'call' and 'target' in x: out.append(x['target'])
            for v in x.values(): walk(v)
        elif isinstance(x, list):
            for v in x: walk(v)
    walk(m.get('body', [])); walk(m.get('outlines', []))
    return out

def activation(ms, mid):
    """the method and every method it calls, directly or not, whether the call can run or not (those with a lifted body)"""
    out, todo = [], [mid]
    while todo:
        x = todo.pop()
        if x in out or x not in ms or 'refused' in ms[x]: continue
        out.append(x)
        todo += all_callees(ms[x])
    return out

def ndesc(sig):
    """the number of parameters of a method descriptor `name(...)R`"""
    d, n, i = sig[sig.index('(') + 1:sig.index(')')], 0, 0
    while i < len(d):
        while d[i] == '[': i += 1
        i = d.index(';', i) + 1 if d[i] == 'L' else i + 1
        n += 1
    return n

def permitted_closure(N, cls, t):
    """N closed again (ownership 8, item 7): for each node in it every class its permitted list names, and the fields of a class type of
    each class added, to the smallest set"""
    out, todo = set(N), list(N)
    while todo:
        c = todo.pop()
        r = cls.get(c)
        if r is None: continue
        more = list(r.get('permitted', [])) if c in t.nodes else []
        more += [cname(f['type']) for f in r['fields'] if is_cls(f['type'])]
        for q in more:
            if q not in out: out.add(q); todo.append(q)
    return out

def named(cls, ms, mids, t):
    """the classes that the activation `mids` names (ownership 8, item 7; promise assumptions.md section 1): of each method, the class of
    each parameter (`this` included), of the result and of each local, when its type is a class type; the class of each `new` (any
    container, outlines included); the method's own class, when it is an instance method or a constructor; then closed over the fields of
    a class type and the permitted lists of the nodes"""
    N = set()
    for mid in mids:
        m = ms[mid]
        own, sig = mid.split('#', 1)
        for x in m['params'] + [m['ret']] + m.get('locals', []):
            if is_cls(x['type']): N.add(cname(x['type']))
        def walk(x):
            if isinstance(x, dict):
                if x.get('k') == 'new': N.add(x['class'])
                for v in x.values(): walk(v)
            elif isinstance(x, list):
                for v in x: walk(v)
        walk(m.get('body', [])); walk(m.get('outlines', []))
        if sig.startswith('<init>') or len(m['params']) == ndesc(sig) + 1: N.add(own)
    return permitted_closure(N, cls, t)

def node_trigger(cls, ms, mids, t):
    """M6's node trigger of `closed_world` on the activation (ALT 'nonode': none; 'match': M6-T4c's match trigger instead)"""
    if ALT == 'nonode': return False
    if ALT == 'match': return has_match(ms, mids)
    return bool(named(cls, ms, mids, t) & t.nodes)

def node_ctor(t, mid):
    """the descriptor of a node whose constructor `mid` is (ownership 3.1: an entry of one is UNSUPPORTED_TYPE of the node), or None"""
    own, sig = mid.split('#', 1)
    return 'L%s;' % own.replace('.', '/') if sig.startswith('<init>') and own in t.nodes else None

def ks7(t, m):
    """ALT 'ks7', M6-T4c's first boundary rule: a node parameter (`this` included) or result, and a method declared on a node"""
    out = {ty for ty in [p['type'] for p in m['params']] + [m['ret']['type']] if is_cls(ty) and cname(ty) in t.nodes}
    own = m['id'].split('#', 1)[0]
    if own in t.nodes: out.add('L%s;' % own.replace('.', '/'))
    return out

def params_of(sig):
    """the parameter descriptors of a method descriptor `name(...)R`, in order"""
    d, out, i = sig[sig.index('(') + 1:sig.index(')')], [], 0
    while i < len(d):
        j = i
        while d[j] == '[': j += 1
        j = d.index(';', j) + 1 if d[j] == 'L' else j + 1
        out.append(d[i:j]); i = j
    return out

def unequal_flows(docj, m, t):
    """M6-T4e's reviewer step after the dry run: docs/ownership.md section 3, "Class flow" ("The checker compares them where a value of a
    class type flows into a place of a class type: the `assign x (load y)` of two locals, a heap read or a call result into its target, an
    argument for a parameter, the value of a `store` to a field, and a `return`. If the two descriptors differ, the method is rejected with
    `UNSUPPORTED_TYPE:<the descriptor of the place's type>`"), with 3.1's "Flow and narrowing" ("Section 3's Class flow gains exactly one
    ordinary unequal-class flow: C into D when D is a node and C lies below D in its tree ... Every other ordinary unequal-class flow
    retains `UNSUPPORTED_TYPE:<destination descriptor>` at its statement. The special downward flow is only `assign` with `narrow: true`"):
    the set of (the place's descriptor, the statement's line) of each such flow of the method's body and outlines whose place is a class
    of a closed tree (a variant or a node; the receiver of a call is the argument for the callee's `this`). A flow into an open record is
    M4's reading of goldens4.py; a `null` has no class."""
    cls = {c['name']: c for c in docj.get('classes', [])}
    ms = {x['id']: x for x in docj['methods']}
    types = {x['name']: x['type'] for x in m.get('params', []) + m.get('locals', [])}
    out = set()
    def ftype(c, f):
        return next((x['type'] for x in cls.get(c, {'fields': []})['fields'] if x['name'] == f), '')
    def vtype(v):
        """the descriptor of the class of a value expression, or None (a scalar, a `null`, an expression that holds no reference)"""
        k = v.get('k')
        if k == 'load':
            p = v['place']
            if p['k'] == 'local': return types.get(p['name'])
            if p['k'] == 'field': return ftype(p['class'], p['name'])
            return None
        if k == 'new': return 'L%s;' % v['class'].replace('.', '/')
        if k == 'call': return v['target'][v['target'].index(')') + 1:]
        return None
    def note(dst, src, line):
        if not (dst and src and is_cls(dst) and is_cls(src)) or dst == src or line is None: return
        if cname(dst) not in t.nodes | t.variants: return
        if t.lies_below(cname(src), cname(dst)): return                         # 3.1's one ordinary unequal-class flow
        out.add((dst, line))
    def call(c, line):
        own, sig = c['target'].split('#', 1)
        callee = ms.get(c['target'])
        pts = [p['type'] for p in callee['params']] if callee and 'params' in callee else params_of(sig)
        if len(pts) == len(c['args']) - 1: pts = ['L%s;' % own.replace('.', '/')] + pts   # the receiver for the callee's `this`
        for a, pt in zip(c['args'], pts):
            note(pt, vtype(a), line)
    def walk(x, line):
        if isinstance(x, dict):
            line = x.get('line', line)
            k = x.get('k')
            if k == 'assign' and x.get('narrow') is not True: note(types.get(x['local']), vtype(x['value']), line)
            elif k == 'store' and x['place']['k'] == 'field': note(ftype(x['place']['class'], x['place']['name']), vtype(x['value']), line)
            elif k == 'return' and 'value' in x: note(m['ret']['type'], vtype(x['value']), line)
            if k == 'call' and 'target' in x: call(x, line)
            for v in x.values(): walk(v, line)
        elif isinstance(x, list):
            for v in x: walk(v, line)
    walk(m.get('body', []), None); walk(m.get('outlines', []), None)
    return out

# ---------------------------------------------------------------- the leaf reading (judge16d.Reading, names6's guard)
def reading(base):
    class Reading(base):
        def _facts(s, cls):
            if getattr(s, '_tcls', None) is not cls or getattr(s, '_talt', None) != ALT:   # the records held, so no other dict takes their id
                s._tcls, s._talt, s._t = cls, ALT, Trees(cls)
            return s._t
        def plain(s, cls, c):
            t = s._facts(cls)
            if c['name'] in t.variants:
                # "a type by section 3's final-class rules, with the single exception that its superclass is a node"
                return t.chain_ok(c['name']) and base.plain(s, cls, dict(c, super=OBJ))
            return base.plain(s, cls, c)
        def type_classes(s, cls):
            """section 3's least fixed point with the typed nodes in it (ownership 3.1 under promise v4; ALT 'nodefieldopen': the nodes
            after it, M6-T4c's first form, where a node-typed field is open)"""
            t = s._facts(cls)
            if ALT == 'nodefieldopen':
                tc = base.type_classes(s, cls)
                tc.update(t.node_kinds(tc))
                return tc
            nodes = {}
            while True:
                kind = s._fixed(cls, nodes)
                more = t.node_kinds(kind)
                if more == nodes: break
                nodes = more
            return {n: kind.get(n, 'open') for n in cls}
        def _fixed(s, cls, nodes):
            """rules 1 and 2 of section 3 to their least fixed point over the plain classes, from the typed nodes `nodes`"""
            kind = dict(nodes)
            changed = True
            while changed:
                changed = False
                for n, c in cls.items():
                    if n in kind or not s.plain(cls, c): continue
                    def value_t(t): return t in PRIM or (is_cls(t) and kind.get(cname(t)) == 'value')
                    def owned_t(t): return t in PRIM or (t.startswith('[') and t.lstrip('[') in PRIM) or (is_cls(t) and kind.get(cname(t)) in ('value', 'owned'))
                    if all(f['final'] and value_t(f['type']) for f in c['fields']): kind[n] = 'value'; changed = True
                    elif all(owned_t(f['type']) for f in c['fields']): kind[n] = 'owned'; changed = True
            return kind
        def judge(s, docj):
            tc, out = base.judge(s, docj)
            cls = {c['name']: c for c in docj.get('classes', [])}
            t = Trees(cls)
            ms = {m['id']: m for m in docj['methods']}
            leaves = {n for n, c in cls.items() if s.leaf_class(cls, c)}
            for mid, (cw, cha, nl, N) in out.items():
                if ALT in ('nonode', 'match'):   # M6-T4c's set N, no permitted list, and its trigger or none
                    out[mid] = (cw or node_trigger(cls, ms, activation(ms, mid), t), cha, nl, N)
                    continue
                N2 = permitted_closure(N, cls, t)
                nl2 = bool(N2 & leaves)
                out[mid] = (cha or nl2 or bool(N2 & t.nodes), cha, nl2, N2)
            return tc, out
        def open_descriptors(s, docj, tc, mid):
            ds = set(base.open_descriptors(s, docj, tc, mid))
            t = Trees({c['name']: c for c in docj.get('classes', [])})
            m = next(x for x in docj['methods'] if x['id'] == mid)
            if node_ctor(t, mid): ds.add(node_ctor(t, mid))
            if ALT == 'ks7': ds |= ks7(t, m)
            return sorted(ds)
    return Reading

# ---------------------------------------------------------------- the prototype
def install(own):
    if getattr(own, '_m6_trees', False):
        return
    own._m6_trees = True
    D0, A = own.Doc, own.Analysis
    orig_classify, orig_flow, orig_assign, orig_type_reasons, orig_check, orig_scan = D0.classify, A.flow, A.st_assign, own.type_reasons, own.check, A.scan

    def classify(s):
        """the prototype's Doc.classify (names6's, with its guard) with the variants among the plain classes, then the typed nodes, in the
        same least fixed point (ALT 'nodefieldopen': once, after it)"""
        s.trees6 = Trees(s.cls)
        saved = {v: s.cls[v] for v in s.trees6.variants}
        try:
            for v in s.trees6.variants:
                if s.trees6.chain_ok(v): s.cls[v] = dict(s.cls[v], super=OBJ)   # the final-class rule, its superclass a node excepted
            orig_classify(s)
            plain = {n for n, c in s.cls.items() if names6.spellable(n) and ((c['kind'] == 'final' and c['super'] in (OBJ, REC)) or s.is_leaf(n))}
            while True:
                more = {n: k for n, k in s.trees6.node_kinds(s.kind).items() if n not in s.kind}
                s.kind.update(more)
                if not more or ALT == 'nodefieldopen': break
                changed = True
                while changed:   # rules 1 and 2 again, from the kinds so far: a class with a field of a node just typed
                    changed = False
                    for n in plain:
                        if n in s.kind: continue
                        fs = s.cls[n]['fields']
                        def ok_value(f): return f['final'] and (f['type'] in own.PRIM or (own.is_cls(f['type']) and s.kind.get(own.cname(f['type'])) == 'value'))
                        def ok_owned(f):
                            t = f['type']
                            if t in own.PRIM: return True
                            if own.is_arr(t): return t.lstrip('[') in own.PRIM
                            if own.is_cls(t): return s.kind.get(own.cname(t)) in ('value', 'owned')
                            return False
                        if all(ok_value(f) for f in fs): s.kind[n] = 'value'; changed = True
                        elif all(ok_owned(f) for f in fs): s.kind[n] = 'owned'; changed = True
        finally:
            s.cls.update(saved)

    def facts(D):
        """the document's trees (a Doc.classify that another plant puts in place of this one's builds none: names6's unguarded, late)"""
        if getattr(D, 'trees6', None) is None:
            D.trees6 = Trees(D.cls)
        return D.trees6

    def flow(s, expect, actual, line):
        if getattr(s, 'narrow6', False) and ALT != 'nonarrow': return            # the special downward flow: assign with narrow: true
        if own.is_cls(expect) and own.is_cls(actual) and facts(s.D).lies_below(own.cname(actual), own.cname(expect)) and ALT != 'noflow': return
        return orig_flow(s, expect, actual, line)

    def scan(s, e, st, line):
        """-ALT testuse only: a test's local operand used as a field read's base is"""
        if ALT == 'testuse':
            def walk(x):
                if isinstance(x, dict):
                    if x.get('k') == 'test' and x['arg'].get('k') == 'load' and x['arg']['place']['k'] == 'local': s.use(x['arg']['place']['name'], st, line)
                    for v in x.values(): walk(v)
                elif isinstance(x, list):
                    for v in x: walk(v)
            walk(e)
        return orig_scan(s, e, st, line)

    def st_assign(s, stmt, st, line):
        s.narrow6 = stmt.get('narrow') is True
        try:
            return orig_assign(s, stmt, st, line)
        finally:
            s.narrow6 = False

    def type_reasons(D, m):
        out = orig_type_reasons(D, m)
        t = facts(D)
        if node_ctor(t, m['id']): out.add(('UNSUPPORTED_TYPE', node_ctor(t, m['id']), None))
        if ALT == 'ks7': out |= {('UNSUPPORTED_TYPE', d, None) for d in ks7(t, m)}
        return out

    def check(docj):
        D, res, sigma = orig_check(docj)
        ms, t = D.methods, facts(D)
        for mid, r in res.items():
            if hasattr(r, 'callees') and node_trigger(D.cls, ms, activation(ms, mid), t):
                r.closed_world = True
        return D, res, sigma

    D0.classify, A.flow, A.st_assign, A.scan = classify, flow, st_assign, scan
    own.type_reasons, own.check = type_reasons, check
