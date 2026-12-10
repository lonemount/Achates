"""M6-T1e reviewer step (2026-10-20): docs/ownership.md's KN4, as M6-T1a's text gives it, over the M4-T3a prototype
(docs/notes/ownership-m4/own.py). Not product code. The prototype is the M4 text's: a maybe-null binding (`Null ⊔ Ref(p)`) is unusable at
every use, a null test included, and a store reports without writing. This module reads the M6 words of sections 4, 5 and 5.1 and
installs them on the prototype's module object, the way review/M4-T2a's own5.py installs M5's:

  - section 4, "Copy groups": beside the bindings the state partitions the reference locals into groups, and a group may hold slots (paths);
    a group has one binding, which it keeps while it holds a slot, locals or not; `assign y (load x)` puts y in x's group; a heap read whose
    binding has one path q and is not stale puts its target in the group that holds q (taking that group's binding), or makes one; each
    reference parameter starts a group that holds (P(k)); an allocation's target makes a group that holds (A(s)); any other reference
    assignment makes the target a group of its own. At a join two locals, or a local and a slot, stay together only when both states have
    them together; a slot is held only when both states hold it, with the join of the bindings;
  - section 4, "The two null refinements": at `if (nullcmp op x)` and `check.nonnull x` with x bound `M(p)` (nullable, one path, not
    stale): no report; the null arm binds x's group `Null`, the other arm (and the state after the check) binds x's group `Ref(p)` and so
    the group that holds p. A stale or two-path binding there is AMBIGUOUS_PATH alone and refines nothing; `Null` and `Ref` as before;
  - section 4, "The write rule": every store whose base is usable is `write(q)` of its slot, whatever its value and whatever it reports
    (a `const null`, a Null or maybe-null value, a refused one); `write(q)` adds q's shape to W, stales every binding (of a local or of a
    group) with a path that q covers, and ends every hold on a slot that q covers. A call writes `pₖ ++ w` for each shape of the callee's W
    at each argument bound `Ref(pₖ)` or `M(pₖ)`, and rules 3 and 4 of 5.1 read an `M(pₖ)` argument as `Ref(pₖ)`;
  - section 4, event 1: an assignment to z also ends every hold on a slot whose index expressions mention z; the move rewrites held slots
    as it rewrites paths;
  - section 4, event 3 (and 5.1 rule 6): before an allocation statement s (new, newarray, multianewarray, a call with a reference result)
    binds its target, every binding with a path rooted at A(s) is stale and every hold of a slot rooted at A(s) ends.

M6-T1c owner update (2026-10-21): the flags of 5.0 (KN4 (d)), read from the document's slots as M6-T1c's lifter writes them (one function
each: `pflag`, `rflag`, `fflag`, `cflag`), the table's rows and nothing else:
  - an entry parameter with `nullable` (never the receiver: a flagged `this` stops this module, NotImplementedError) starts `M((P(k)))` in
    the group that holds (P(k)); `nonnull(p)` stays in `assumes` (its first part waived);
  - a call argument for a callee parameter with `nullable`: `const null`, `Null` and `M(p)` report no null reason (a stale or two-path
    binding is AMBIGUOUS_PATH as at every use); an `M(p)` argument is read as `Ref(p)` by rules 3 and 4 as before;
  - a call result whose callee `ret` is `nullable` binds the target `M((A(s)))` in the group that holds (A(s)), after event 3;
  - a return where the method's `ret` is `nullable`: `const null`, `Null` and `M(p)` report no null reason, and ALIAS_RETURN reads `p` as
    for `Ref(p)`;
  - a read of a `nullable` instance field gives `M(p ++ [.f])` (nullable true also from an unusable base), then the heap-read group rule;
  - a `nullable` reference field is outside DA and every "all fields assigned" requirement (a constructor's `reffields`), and a read of it
    before an assignment is no NULLABLE_FIELD;
  - a store into a `nullable` reference field: `const null` and `Null` report nothing (write(q), then the null store); `M((A(s)))` into an
    owned type: write(q), then the value's group is `M(q)` and holds q, and every other binding rooted at A(s) is stale; `M(p)` with p not
    a bare fresh root into an owned type: write(q) and ALIAS_STORE; `M(p)` into a value-class type: write(q) and the copy; a `Ref` value as
    before. A stale or two-path value is AMBIGUOUS_PATH, and the write all the same. Unflagged fields, rows and returns keep their reports.
The prototype's planted faults (OWN_MUT) keep their places: `nokillmove` turns off what a write ends (bindings and holds), `nokillassign`
what event 1 ends, `nomovewrite` the move's shape in W, `norewrite` the move's rewrite (paths and holds). `install(own)` is idempotent.
"""


def install(own):
    if getattr(own, '_m6_kn4', False):
        return
    own._m6_kn4 = True
    A = own.Analysis
    St0 = own.St
    orig_run, orig_if, orig_init, orig_store, orig_return = A.run, A.st_if, A.__init__, A.st_store, A.st_return
    PRIM, is_ref, covers, step_i, step_f, NULLB, refb = own.PRIM, own.is_ref, own.covers, own.step_i, own.step_f, own.NULLB, own.refb

    class St6(St0):
        """the prototype's state and the copy groups: G is a frozenset of (frozenset of locals, frozenset of held slots, binding)"""
        __slots__ = ('G',)

        def __init__(s, B=None, DA=None, bot=False, L=False, G=frozenset()):
            St0.__init__(s, B, DA, bot, L)
            s.G = G

        def copy(s):
            return St6(dict(s.B), s.DA, s.bot, s.L, s.G)

        def key(s):
            return (St0.key(s), s.G)

    # ------------------------------------------------------------ the groups
    def group_of(st, x):
        for g in st.G:
            if x in g[0]:
                return g
        return None

    def holder(st, q):
        for g in st.G:
            if q in g[1]:
                return g
        return None

    def put(st, groups):
        """the groups, without an empty one, and each local's binding its group's (one binding per group, by construction)"""
        out = frozenset((ls, qs, b) for ls, qs, b in groups if ls or qs)
        st.G = out
        for ls, _, b in out:
            for x in ls:
                st.B[x] = b

    def without(st, x):
        """x leaves its group (the group keeps its binding while it holds a slot)"""
        put(st, [(ls - {x}, qs, b) for ls, qs, b in st.G])

    def rebind(st, f):
        """f(binding) -> binding, for every group"""
        put(st, [(ls, qs, f(b)) for ls, qs, b in st.G])

    def unhold(st, pred):
        put(st, [(ls, frozenset(q for q in qs if not pred(q)), b) for ls, qs, b in st.G])

    def stale_if(pred):
        def f(b):
            return (b[0], b[1], True) if any(pred(p) for p in b[1]) else b
        return f

    def mentions_z(z):
        return lambda p: any(sp[0] == 'i' and z in sp[2] for sp in p[1])

    # ------------------------------------------------------------ the flags of 5.0: one function per slot kind, reading the document
    def pflag(m, k):
        return bool(m['params'][k].get('nullable'))

    def rflag(m):
        return bool(m['ret'].get('nullable'))

    def fflag(D, cn, f):
        return any(x['name'] == f and x.get('nullable') for x in D.cls.get(cn, {}).get('fields', []))

    def cflag(callee, i):
        return bool(callee['params'][i].get('nullable'))

    # ------------------------------------------------------------ the join
    def join6(s, t):
        if s is None or s.bot:
            return t
        if t is None or t.bot:
            return s
        B = dict(s.B)
        for k, v in t.B.items():
            B[k] = own.bjoin(B.get(k), v)
        DA = None if s.DA is None else ((s.DA | t.DA) if own.MUT == 'daunion' else (s.DA & t.DA))
        es = {}
        for i, (ls, qs, b) in enumerate(s.G):
            for x in ls:
                es[('l', x)] = (i, b)
            for q in qs:
                es[('q', q)] = (i, b)
        et = {}
        for i, (ls, qs, b) in enumerate(t.G):
            for x in ls:
                et[('l', x)] = (i, b)
            for q in qs:
                et[('q', q)] = (i, b)
        groups = {}
        for e, (i, b) in es.items():
            if e in et:
                j, c = et[e]
                g = groups.setdefault((i, j), [set(), set(), own.bjoin(b, c)])
                (g[0] if e[0] == 'l' else g[1]).add(e[1])
        for x in B:   # a local bound in one state only: a group of its own
            if (('l', x) in es) != (('l', x) in et):
                groups[('one', x)] = [{x}, set(), B[x]]
        out = St6(B, DA, False, s.L or t.L)
        put(out, [(frozenset(a), frozenset(b), c) for a, b, c in groups.values()])
        return out

    # ------------------------------------------------------------ the three events and the write
    def write6(s, st, path):
        sh = own.shape_of(path)
        if sh and s.reporting:
            s.W.add(sh)
        if own.MUT != 'nokillmove':
            rebind(st, stale_if(lambda p: covers(path, p)))
            unhold(st, lambda q: covers(path, q))

    def after_assign6(s, st, z):
        g = group_of(st, z)
        if g is not None and st.B.get(z) != g[2]:
            # z was bound by a rule installed over this module (review/M4-T2a's own5: `load static`): a group of its own
            b = st.B.get(z)
            without(st, z)
            if b is not None:
                put(st, list(st.G) + [(frozenset([z]), frozenset(), b)])
        if own.MUT != 'nokillassign':
            rebind(st, stale_if(mentions_z(z)))
            unhold(st, mentions_z(z))

    def event3(st, site):
        rebind(st, stale_if(lambda p: p[0] == site))
        unhold(st, lambda q: q[0] == site)

    def write_move6(s, st, slot, site):
        sh = own.shape_of(slot)
        if sh and own.MUT != 'nomovewrite' and s.reporting:
            s.W.add(sh)
        if own.MUT != 'nokillmove':
            rebind(st, stale_if(lambda p: covers(slot, p) and p[0] != site))
            unhold(st, lambda q: covers(slot, q))

    # ------------------------------------------------------------ the tests
    def test_class(s, x, st, line):
        """a local at a null test: 'null', 'maybe' (no report), 'ref', or None (AMBIGUOUS_PATH, refines nothing)"""
        b = st.B.get(x)
        if b is None:
            return 'unassigned'
        nullable, paths, stale = b
        if stale or len(paths) >= 2:
            if own.MUT != 'nojoin':
                s.report('AMBIGUOUS_PATH', None, line)
            return None
        if not paths:
            return 'null'
        return 'maybe' if nullable else 'ref'

    def refine_nonnull(st, x):
        b = st.B[x]
        (p,) = tuple(b[1])
        g, h = group_of(st, x), holder(st, p)
        put(st, [(ls, qs, refb(p)) if (ls, qs, bb) in (g, h) else (ls, qs, bb) for ls, qs, bb in st.G])

    def refine_null(st, x):
        g = group_of(st, x)
        put(st, [(ls, qs, NULLB) if (ls, qs, bb) == g else (ls, qs, bb) for ls, qs, bb in st.G])

    def st_check_nonnull(s, stmt, st, line):
        x = stmt['place']['name']
        c = test_class(s, x, st, line)
        if c == 'null':
            return own.St(bot=True)
        if c == 'maybe':
            refine_nonnull(st, x)
        return st

    def st_if(s, stmt, st, line):
        c = stmt['cond']
        if c['k'] == 'cmp' or c['arg']['k'] == 'const':
            return orig_if(s, stmt, st, line)
        x = c['arg']['place']['name']
        cl = test_class(s, x, st, line)
        null_arm, nonnull_arm = (stmt['then'], stmt['else']) if c['op'] == 'isnull' else (stmt['else'], stmt['then'])
        sn = st.copy()
        sx = st.copy()
        if cl == 'null':
            sx = own.St(bot=True)
        elif cl == 'maybe':
            refine_null(sn, x)
            refine_nonnull(sx, x)
        a = s.run(null_arm, sn)
        b = s.run(nonnull_arm, sx)
        return own.join(a, b) if c['op'] == 'isnull' else own.join(b, a)

    # ------------------------------------------------------------ the assignments (the prototype's rows, then the group of the target)
    def st_assign(s, stmt, st, line):
        x = stmt['local']; v = stmt['value']; xt = s.types[x]
        k = v['k']
        nb = None
        fread = False   # 5.0: a read of a nullable field (its M binding takes the heap-read group rule)
        how = None      # ('copy', y) | ('read', q) | ('alloc', site)
        if k == 'const':
            if v['value'] == 'null':
                nb = NULLB
        elif k == 'load':
            p = v['place']
            if p['k'] == 'local':
                if is_ref(xt):
                    s.flow(xt, s.types[p['name']], line)
                    nb = st.B.get(p['name'])
                    how = ('copy', p['name'])
            elif p['k'] == 'elem':
                a = p['array']['name']; i = p['index']
                s.scan(i, st, line)
                u = s.use(a, st, line)
                et = s.types[a][1:]
                if u and u[0] == 'ref':
                    s.read((u[1][0], u[1][1] + (step_i(i),)))
                if is_ref(et):
                    b = st.B.get(a)
                    if b is not None:
                        stale = b[2] or s.idx_stale(i, st)
                        nb = (False, frozenset((r, ss + (step_i(i),)) for r, ss in b[1]), stale)
                    s.flow(xt, et, line)
            elif p['k'] == 'field':
                bn = p['base']['name']; cn = p['class']; f = p['name']
                u = s.use(bn, st, line)
                ft = s.D.ftype(cn, f)
                if u and u[0] == 'ref':
                    s.read((u[1][0], u[1][1] + (step_f(f),)))
                if ft not in PRIM:
                    flagged = fflag(s.D, cn, f)          # 5.0: a nullable field is outside DA, and its read is M(p ++ [.f])
                    if u and u[0] == 'ref' and s.is_ctor and u[1] == (('P', 0), ()) and f not in (st.DA or ()) and not flagged and own.MUT != 'noctorread':
                        s.report('NULLABLE_FIELD', None, line)
                    b = st.B.get(bn)
                    if b is not None:
                        nb = (flagged, frozenset((r, ss + (step_f(f),)) for r, ss in b[1]), b[2])
                        fread = flagged
                    s.flow(xt, ft, line)
            if nb is not None and how is None and not nb[2] and len(nb[1]) == 1 and (not nb[0] or fread):
                how = ('read', next(iter(nb[1])))
        elif k == 'new':
            s.flow(xt, own.cdesc(v['class']), line)
            nb = refb((s.site(stmt), ()))
            how = ('alloc', s.site(stmt))
        elif k in ('newarray', 'multianewarray'):
            for e in ([v['length']] if k == 'newarray' else v['lengths']):
                s.scan(e, st, line)
            nb = refb((s.site(stmt), ()))
            how = ('alloc', s.site(stmt))
        elif k == 'call':
            nb = s.do_call(stmt, v, x, st, line)
            if nb is not None:
                how = ('alloc', s.site(stmt))
        else:
            s.scan(v, st, line)
        if how and how[0] == 'alloc':
            event3(st, how[1])          # before the target is bound (event 3; 5.1 rule 6)
        if nb is not None:
            if how and how[0] == 'copy' and how[1] == x:
                pass
            elif how and how[0] == 'copy' and group_of(st, how[1]) is not None:
                without(st, x)
                g = group_of(st, how[1])
                put(st, [(ls | {x}, qs, b) if (ls, qs, b) == g else (ls, qs, b) for ls, qs, b in st.G])
            elif how and how[0] == 'read' and holder(st, how[1]) is not None:
                without(st, x)
                g = holder(st, how[1])
                put(st, [(ls | {x}, qs, b) if (ls, qs, b) == g else (ls, qs, b) for ls, qs, b in st.G])
            else:
                without(st, x)
                held = frozenset([how[1]]) if how and how[0] == 'read' else frozenset([(how[1], ())]) if how and how[0] == 'alloc' else frozenset()
                put(st, list(st.G) + [(frozenset([x]), held, nb)])
        elif x in st.B and not is_ref(xt):
            del st.B[x]
        s.after_assign(st, x)
        return st

    # ------------------------------------------------------------ the stores: the universal write
    def store_flagged(s, st, slot, v, et, line):
        """5.0's rows for a store into a nullable reference field; a Ref value as the unflagged rows (None)"""
        if v['k'] == 'const':      # const null: no report; write(q), then the null store
            if slot is not None:
                s.write(st, slot)
            return st, False
        t = v['place']['name']
        b = st.B.get(t)
        if b is None or not b[0]:
            return None
        s.flow(et, s.types[t], line)
        nullable, paths, stale = b
        if stale or len(paths) >= 2:
            s.report('AMBIGUOUS_PATH', None, line)
            if slot is not None:
                s.write(st, slot)
            return st, False
        if not paths or slot is None:   # Null: the null store; an unusable base was reported at the base
            if slot is not None:
                s.write(st, slot)
            return st, False
        p = next(iter(paths))
        s.write(st, slot)                # write(q) first, in every row
        if s.D.valuecls(et):             # the copy on a non-null execution, the null store otherwise
            return st, True
        if not (p[0][0] == 'A' and p[1] == ()):
            if own.MUT != 'noaliasstore':
                s.report('ALIAS_STORE', None, line)
            return st, True
        site = p[0]                      # M((A(s))): moved or cleared; the value's group is M(q) and holds q, the rest rooted at A(s) stale
        g = group_of(st, t)
        put(st, [(ls, frozenset(q for q in qs if q[0] != site) | {slot}, (True, frozenset([slot]), False)) if (ls, qs, bb) == g
                 else (ls, frozenset(q for q in qs if q[0] != site), stale_if(lambda pp: pp[0] == site)(bb)) for ls, qs, bb in st.G])
        return st, True

    def st_store(s, stmt, st, line):
        pl = stmt['place']
        s._m6_fflag = pl['k'] == 'field' and fflag(s.D, pl['class'], pl['name'])
        try:
            return orig_store(s, stmt, st, line)
        finally:
            s._m6_fflag = False

    def store_ref(s, st, slot, v, et, line, nullcode, idx):
        if nullcode == 'NULLABLE_FIELD' and getattr(s, '_m6_fflag', False):
            r = store_flagged(s, st, slot, v, et, line)
            if r is not None:
                return r
        if v['k'] == 'const':      # const null: reported, and still the write of its slot
            s.report(nullcode, None, line)
            if slot is not None:
                s.write(st, slot)
            return st, False
        t = v['place']['name']
        s.flow(et, s.types[t], line)
        b = st.B.get(t)
        u = None
        if b is not None:
            nullable, paths, stale = b
            if nullcode == 'NULLABLE_FIELD':
                if (stale or len(paths) >= 2):
                    s.report('AMBIGUOUS_PATH', None, line)
                if nullable and own.MUT != 'nofieldnull':
                    s.report('NULLABLE_FIELD', None, line)
                if not stale and len(paths) <= 1 and not nullable:
                    u = ('ref', next(iter(paths)))
            else:
                u = s.use(t, st, line)
                if u and u[0] == 'null':
                    s.report('NULL_ELEMENTS', None, line)
                    u = None
        if u is None or slot is None:
            if slot is not None:
                s.write(st, slot)      # a value that the row refuses: the write all the same
            return st, u is not None
        path = u[1]
        if s.D.valuecls(et):
            s.write(st, slot)
            if s.is_vctor and path == (('P', 0), ()):
                if set(s.reffields) - set(st.DA or ()) and own.MUT != 'noleak':
                    s.report('NULLABLE_FIELD', None, line)
                st.L = True
            return st, True
        if not (path[0][0] == 'A' and path[1] == ()):
            if own.MUT != 'noaliasstore':
                s.report('ALIAS_STORE', None, line)
            s.write(st, slot)          # ALIAS_STORE, and the write of the slot
            return st, True
        site = path[0]
        s.write_move(st, slot, site)
        stale_len = idx is not None and s.idx_stale(idx, st)
        if own.MUT != 'norewrite':
            def mv(p):
                return (slot[0], slot[1] + p[1]) if p[0] == site else p
            put(st, [(ls, frozenset(mv(q) for q in qs if not (stale_len and q[0] == site)),
                      (bb[0], frozenset(mv(p) for p in bb[1]), bb[2] or (stale_len and any(p[0] == site for p in bb[1]))))
                     for ls, qs, bb in st.G])
        return st, True

    # ------------------------------------------------------------ the calls (the prototype's do_call, with M(p) arguments read as Ref(p))
    def do_call(s, stmt, call, dst, st, line):
        target = call['target']; args = call['args']
        callee = s.D.methods[target]
        cparams = callee['params']
        cis_ctor = target.split('#')[1].startswith('<init>')
        R, W = s.sigma.get(target, (frozenset(), frozenset()))
        paths = {}      # arg position -> path (usable references)
        maybes = {}     # arg position -> path (M(p): reported, and read as Ref(p) by rules 3 and 4)
        for i, a in enumerate(args):
            pt = cparams[i]['type']
            if is_ref(pt):
                if a['k'] == 'const':
                    if not cflag(callee, i):     # 5.0: a flagged parameter takes null
                        s.report('NULL_ELEMENTS', None, line)
                    continue
                name = a['place']['name']
                s.flow(pt, s.types[name], line)
                b = st.B.get(name)
                if cflag(callee, i) and b is not None and b[0]:   # 5.0: Null or M(p) at a flagged parameter, no null reason
                    if b[2] or len(b[1]) >= 2:
                        if own.MUT != 'nojoin':
                            s.report('AMBIGUOUS_PATH', None, line)
                    elif b[1]:
                        maybes[i] = next(iter(b[1]))
                    continue
                u = s.use(name, st, line)
                if u is None:
                    if b is not None and b[0] and len(b[1]) == 1 and not b[2]:
                        maybes[i] = next(iter(b[1]))
                elif u[0] == 'null' and not (cis_ctor and i == 0):
                    s.report('NULL_ELEMENTS', None, line)
                elif u[0] == 'ref':
                    paths[i] = u[1]
            else:
                s.scan(a, st, line)
        if s.is_ctor and own.MUT != 'noleak':
            if any(p == (('P', 0), ()) and not (cis_ctor and i == 0) for i, p in paths.items()) and set(s.reffields) - set(st.DA or ()):
                s.report('NULLABLE_FIELD', None, line)
        if s.is_vctor and own.MUT != 'noleft' and any(p == (('P', 0), ()) for p in paths.values()):
            if cis_ctor and paths.get(0) == (('P', 0), ()) and st.L:
                s.report('NULLABLE_FIELD', None, line)
            st.L = True
        both = dict(maybes); both.update(paths)
        tr = {i: p for i, p in both.items() if s.D.tracked(cparams[i]['type'])}

        def mapped(i, shapes):
            return [(tr[i][0], tr[i][1] + steps) for (k, steps) in shapes if k == i]
        if own.MUT != 'noaliasargs':
            for i in tr:
                Wi = mapped(i, W)
                if not Wi:
                    continue
                for j in tr:
                    if i == j:
                        continue
                    Rj = mapped(j, R | W)
                    if any(own.overlap(a, b) for a in Wi for b in Rj):
                        s.report('ALIAS_ARGS', None, line)
            written = [i for i in tr if any(k == i for k, _ in W)] if own.MUT != 'nowrittenclause' else []
            for a_i in range(len(written)):
                for a_j in range(a_i + 1, len(written)):
                    if own.overlap(tr[written[a_i]], tr[written[a_j]]):
                        s.report('ALIAS_ARGS', None, line)
        for i, p in sorted(both.items()):
            for (k, steps) in W:
                if k == i:
                    if own.MUT == 'nocallwrite':
                        continue
                    if own.MUT == 'nocallkill':
                        sh = own.shape_of((p[0], p[1] + steps))
                        if sh and s.reporting:
                            s.W.add(sh)
                        continue
                    s.write(st, (p[0], p[1] + steps))
            for (k, steps) in R:
                if k == i:
                    s.read((p[0], p[1] + steps))
        if cis_ctor and s.is_ctor and 0 in paths and paths[0] == (('P', 0), ()) and st.DA is not None:
            st.DA = frozenset(s.reffields)
        if dst is None:
            return None
        rt = callee['ret']['type']
        if is_ref(rt):
            s.flow(s.types[dst], rt, line)
            if rflag(callee):            # 5.0: a nullable result is M((A(s))) in the group that holds (A(s))
                return (True, frozenset([(s.site(stmt), ())]), False)
            return refb((s.site(stmt), ()))
        return None

    # ------------------------------------------------------------ the returns (5.0: a nullable return takes null, Null and M(p))
    def st_return(s, stmt, st, line):
        v = stmt.get('value')
        if not rflag(s.m) or v is None:
            return orig_return(s, stmt, st, line)
        rt = s.m['ret']['type']
        if v['k'] == 'const' and v['value'] == 'null':
            return own.St(bot=True)
        if v['k'] == 'load' and v['place']['k'] == 'local' and is_ref(rt):
            name = v['place']['name']
            b = st.B.get(name)
            if b is not None and b[0]:
                s.flow(rt, s.types[name], line)
                if b[2] or len(b[1]) >= 2:
                    if own.MUT != 'nojoin':
                        s.report('AMBIGUOUS_PATH', None, line)
                elif b[1]:
                    p = next(iter(b[1]))
                    if s.D.tracked(rt) and p[0][0] == 'P' and own.MUT != 'noaliasreturn':
                        s.report('ALIAS_RETURN', None, line)
                return own.St(bot=True)
        return orig_return(s, stmt, st, line)

    # ------------------------------------------------------------ the entry: a group for each reference parameter, holding (P(k))
    def __init__(s, D, m, sigma):
        if m['params'] and m['params'][0]['name'] == 'this' and m['params'][0].get('nullable'):
            raise NotImplementedError('own6: a nullable receiver (V-FLAG-1 forbids it) is not read here: ' + m['id'])
        orig_init(s, D, m, sigma)
        if s.is_ctor:                    # 5.0: a nullable field is outside DA
            s.reffields = [f for f in s.reffields if not fflag(D, s.cls_of_this, f)]
        s._m6_entry = True

    def run(s, body, st):
        if getattr(s, '_m6_entry', False):
            s._m6_entry = False
            if not isinstance(st, St6):
                st = St6(dict(st.B), st.DA, st.bot, st.L)
            for k, p in enumerate(s.m['params']):   # 5.0: a nullable parameter starts M((P(k)))
                if pflag(s.m, k) and p['name'] in st.B:
                    st.B[p['name']] = (True, st.B[p['name']][1], st.B[p['name']][2])
            put(st, [(frozenset([x]), frozenset([b1]), b) for x, b in st.B.items() for b1 in b[1]])
        return orig_run(s, body, st)

    own.St, own.join = St6, join6
    A.__init__, A.run, A.write, A.after_assign, A.write_move = __init__, run, write6, after_assign6, write_move6
    A.st_check_nonnull, A.st_if, A.st_assign, A.store_ref, A.do_call = st_check_nonnull, st_if, st_assign, store_ref, do_call
    A.st_store, A.st_return = st_store, st_return
