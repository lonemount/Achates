"""M5-T1d's dry run (reviewer, 2026-10-10): docs/ownership.md's M5 constants over the M4-T3a prototype (docs/notes/ownership-m4/own.py),
for goldens4.py. Not product code. The prototype is the M4 text's; a `load static` is no place of it, so a local loaded from a static table
was left unbound and nothing done through it was seen. This module reads the M5 words and installs them on the prototype's module object
(nothing changes for a method whose activation reads no static):

  - section 6, the roots: `S(F)`, for an array constant of the field triple F, is a read-only root: every read of F binds to it (the row
    `assign x (load static(F))`), a scalar binds nothing; it has no parameter index and is in no manifest `writes` (the prototype's
    summaries keep parameter roots only, so its reads and writes are in no `reads` or `writes`);
  - `statics` (M5): a store through any descendant of S(F) is `STATIC_ARRAY_WRITE`, a scalar, a row or through a local alias (through a
    usable base: section 4's write rule gives a non-usable base no slot, so a join of two paths is its use's AMBIGUOUS_PATH alone), and at a call
    a callee's summary write to an argument rooted at S(F) is the same code at the call; a static-derived reference stored is `ALIAS_STORE`
    (the prototype's store rule already: the value is no fresh allocation) and returned is `ALIAS_RETURN`; a constant table or row passed to
    a callee whose whole transitive call closure reads a reference-valued static is `ALIAS_ARGS` at the call;
  - section 8, item 6: `extracted_constants`, exactly when a `load static` (scalar or array) occurs in the method or its transitive callee
    closure, reachable or not, after `clinit_ok` and before `closed_world`.

The closure is the prototype's own for `closed_world` (the methods with an IR body that the method calls, directly or not), read here on the
whole record (body and outlines). `install(own)` is idempotent.
"""

def statics_of(rec):
    """the field triples (class, name, type) of the static places of a method record: its body and its outlines"""
    out = []
    def walk(v):
        if isinstance(v, dict):
            if v.get('k') == 'static' and 'class' in v and 'name' in v and 'type' in v:
                out.append((v['class'], v['name'], v['type']))
            for x in v.values():
                walk(x)
        elif isinstance(v, list):
            for x in v:
                walk(x)
    walk(rec)
    return out

def calls_of(rec):
    """the targets of every call node of a method record, reachable or not"""
    out = []
    def walk(v):
        if isinstance(v, dict):
            if v.get('k') == 'call' and 'target' in v:
                out.append(v['target'])
            for x in v.values():
                walk(x)
        elif isinstance(v, list):
            for x in v:
                walk(x)
    walk(rec)
    return out

def closure(methods, mid):
    """mid and every method with an IR body that it calls, directly or not, reachable or not"""
    seen, todo = [], [mid]
    while todo:
        x = todo.pop()
        if x in seen or x not in methods or 'refused' in methods[x]:
            continue
        seen.append(x)
        todo += calls_of(methods[x])
    return seen

def reads_static(methods, mid, ref_only=False, is_ref=None):
    for x in closure(methods, mid):
        for (_, _, t) in statics_of(methods[x]):
            if not ref_only or is_ref(t):
                return True
    return False

def install(own):
    if getattr(own, '_m5_statics', False):
        return
    own._m5_statics = True
    A = own.Analysis
    orig_stmt, orig_assign, orig_store, orig_return, orig_call, orig_write = A.stmt, A.st_assign, A.st_store, A.st_return, A.do_call, A.write
    orig_assumes = own.assumes

    def static_rooted(st, name):
        b = st.B.get(name)
        return b is not None and any(r[0] == 'S' for r, _ in b[1])

    def static_slot(st, name):
        """the store's base is usable and its one path is rooted at S(F). docs/ownership.md section 4, the write rule: "Every `store` whose
        base is usable calls `write(q)` ... `STATIC_ARRAY_WRITE`", and "A non-usable base reports its use and gives no usable slot". So a
        base that is stale, has two paths (a table joined with another table, a parameter, a fresh array or another row) or is maybe-null
        reports its use (AMBIGUOUS_PATH, NULL_ELEMENTS) and no STATIC_ARRAY_WRITE (M6-G4's step on the review sets, 2026-10-20: the
        document fixture DocStaticJoin; until then no golden had such a store, since L38 refuses a lifted one)"""
        b = st.B.get(name)
        if b is None:
            return False
        nullable, paths, stale = b
        return not stale and not nullable and len(paths) == 1 and next(iter(paths))[0][0] == 'S'

    def stmt(s, node, st):
        s.m5_line = node.get('line')
        return orig_stmt(s, node, st)

    def st_assign(s, node, st, line):
        v = node['value']
        if v['k'] == 'load' and v['place']['k'] == 'static':
            x, p = node['local'], v['place']
            if own.is_ref(p['type']):
                st.B[x] = own.refb((('S', (p['class'], p['name'], p['type'])), ()))
            elif x in st.B and not own.is_ref(s.types[x]):
                del st.B[x]
            s.after_assign(st, x)
            return st
        return orig_assign(s, node, st, line)

    def write(s, st, path):
        if path[0][0] == 'S':
            s.report('STATIC_ARRAY_WRITE', None, getattr(s, 'm5_line', None))
        return orig_write(s, st, path)

    def st_store(s, node, st, line):
        place = node['place']
        if place['k'] == 'elem' and static_slot(st, place['array']['name']):
            s.report('STATIC_ARRAY_WRITE', None, line)
        return orig_store(s, node, st, line)

    def st_return(s, node, st, line):
        rt, v = s.m['ret']['type'], node.get('value')
        if v is not None and v['k'] == 'load' and v['place']['k'] == 'local' and own.is_ref(rt) and s.D.tracked(rt) and static_rooted(st, v['place']['name']):
            s.report('ALIAS_RETURN', None, line)
        return orig_return(s, node, st, line)

    def do_call(s, node, call, dst, st, line):
        if reads_static(s.D.methods, call['target'], True, own.is_ref):
            if any(a['k'] == 'load' and a['place']['k'] == 'local' and static_rooted(st, a['place']['name']) for a in call['args']):
                s.report('ALIAS_ARGS', None, line)
        return orig_call(s, node, call, dst, st, line)

    def assumes(D, m, r, res):
        out = orig_assumes(D, m, r, res)
        if reads_static(D.methods, m['id']):
            out.insert(out.index('clinit_ok') + 1, 'extracted_constants')
        return out

    A.stmt, A.st_assign, A.st_store, A.st_return, A.do_call, A.write = stmt, st_assign, st_store, st_return, do_call, write
    own.assumes = assumes
