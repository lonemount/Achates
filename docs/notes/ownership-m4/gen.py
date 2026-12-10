"""A random generator of IR methods over objects, arrays and calls, for the scratch prototype (not product code).

It writes valid IR by construction. The classes are fixed; the methods are random: static methods of p.G and instance methods of the classes."""
import random, os
from irdsl import *
PROFILES = set(os.environ.get('GEN_PROFILE', '').split(','))        # alias, leaf (comma-separated)
ALIAS = 'alias' in PROFILES
from cases import BOX, PT, CELL, WRAP, SQ, tBox, tPt, tCell, tWrap, tSq, CLASSES

FIELDS = {BOX: [('x', 'I'), ('w', '[I')], CELL: [('b', tBox), ('m', '[[I'), ('k', 'I')], WRAP: [('pt', tPt), ('n', 'I')], PT: [('x', 'I'), ('y', 'I')], SQ: [('s', 'I')]}
FINAL = {PT}        # no putfield outside the constructor
OBJ = [BOX, CELL, WRAP, PT, SQ]
CTORS = {BOX: [('p.Box#<init>(II)V', ['I', 'I'])], CELL: [('p.Cell#<init>(I)V', ['I'])], WRAP: [('p.Wrap#<init>(I)V', ['I'])], PT: [('p.Pt#<init>(II)V', ['I', 'I'])], SQ: [('p.Sq#<init>(I)V', ['I'])]}
PEEK = {BOX: 'p.Box#peek()I', CELL: 'p.Cell#peek()I', WRAP: 'p.Wrap#peek()I', PT: 'p.Pt#peek()I', SQ: 'p.Sq#peek()I'}

def fixed_library():
    """the constructors, accepted by the checker"""
    ms = []
    b = MB(BOX, '<init>', ['I', 'I'], 'V', static=False, pnames=['x', 'n']); b.putf('this', BOX, 'x', ld('x')); b.newarr('t', '[I', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_(); ms.append(b.done())
    b = MB(PT, '<init>', ['I', 'I'], 'V', static=False, pnames=['x', 'y']); b.putf('this', PT, 'x', ld('x')); b.putf('this', PT, 'y', ld('y')); b.ret_(); ms.append(b.done())
    b = MB(SQ, '<init>', ['I'], 'V', static=False, pnames=['s']); b.putf('this', SQ, 's', ld('s')); b.ret_(); ms.append(b.done())
    b = MB(CELL, '<init>', ['I'], 'V', static=False, pnames=['k']); b.putf('this', CELL, 'k', ld('k')); b.new('t', BOX); b.call('p.Box#<init>(II)V', [ld('t'), ld('k'), c(2)]); b.putf('this', CELL, 'b', ld('t')); b.newarr2('mm', '[[I', c(2), c(2)); b.putf('this', CELL, 'm', ld('mm')); b.ret_(); ms.append(b.done())
    b = MB(WRAP, '<init>', ['I'], 'V', static=False, pnames=['n']); b.new('t', PT); b.call('p.Pt#<init>(II)V', [ld('t'), ld('n'), c(1)]); b.putf('this', WRAP, 'pt', ld('t')); b.putf('this', WRAP, 'n', ld('n')); b.ret_(); ms.append(b.done())
    b = MB('p.G', 'retPt', [tPt], tPt, static=True, pnames=['p']); b.ret_(ld('p')); ms.append(b.done())
    b = MB('p.G', 'setPt', [tWrap, tPt], 'V', static=True, pnames=['w', 'p']); b.putf('w', WRAP, 'pt', ld('p')); b.ret_(); ms.append(b.done())
    # peek(): a read through this, called on `this` by constructors that leak it
    b = MB(BOX, 'peek', [], 'I', static=False); b.getf('t', 'this', BOX, 'w', '[I'); b.aload('r', 't', c(0), 'I'); b.ret_(ld('r')); ms.append(b.done())
    b = MB(CELL, 'peek', [], 'I', static=False); b.getf('t', 'this', CELL, 'b', tBox); b.getf('r', 't', BOX, 'x', 'I'); b.ret_(ld('r')); ms.append(b.done())
    b = MB(WRAP, 'peek', [], 'I', static=False); b.getf('t', 'this', WRAP, 'pt', tPt); b.getf('r', 't', PT, 'x', 'I'); b.ret_(ld('r')); ms.append(b.done())
    b = MB(PT, 'peek', [], 'I', static=False); b.getf('r', 'this', PT, 'x', 'I'); b.ret_(ld('r')); ms.append(b.done())
    b = MB(SQ, 'peek', [], 'I', static=False); b.getf('r', 'this', SQ, 's', 'I'); b.ret_(ld('r')); ms.append(b.done())
    return ms

class Scope:
    def __init__(s): s.v = {}
    def copy(s):
        n = Scope(); n.v = {k: list(x) for k, x in s.v.items()}; return n
    def add(s, t, n): s.v.setdefault(t, []).append(n)
    def get(s, t): return s.v.get(t, [])

class Gen:
    def __init__(s, rng, lib, prof=None):
        s.rng = rng; s.lib = lib        # lib: list of (id, params types incl this, ret, is_instance)
        s.depth = 0; s.B = None
    # ---- helpers
    def pick(s, sc, t):
        xs = sc.get(t); return s.rng.choice(xs) if xs else None
    def iexpr(s, sc, d=0):
        r = s.rng
        ints = sc.get('I')
        p = r.random()
        if p < 0.35 or d > 1: return c(r.choice([0, 1, 1, 2, 3, -1])) if (not ints or r.random() < 0.4) else ld(r.choice(ints))
        if p < 0.45:
            a = s.pick(sc, '[I')
            if a: s.B.nn(a); return alen(a)
        return bi(r.choice(['iadd', 'isub', 'imul', 'iand']), s.iexpr(sc, d + 1), s.iexpr(sc, d + 1))
    def idx(s, sc, a=None):
        r = s.rng; ints = sc.get('I')
        p = r.random()
        if p < 0.6 or not ints: return c(r.choice([0, 0, 1, 2]))
        if p < 0.9: return ld(r.choice(ints))
        arr = s.pick(sc, '[I')
        if arr: s.B.nn(arr); return bi('iand', alen(arr), c(1))
        return c(0)
    # ---- statement patterns
    def s_scalar(s, B, sc):
        ints = [n for n in sc.get('I') if n not in B.pnames_set()]
        if ints and s.rng.random() < 0.35:
            x = s.rng.choice(ints); B.assign(x, s.iexpr(sc), 'I'); return
        x = B.fresh('I', 'v'); B.assign(x, s.iexpr(sc), 'I'); sc.add('I', x)
    def s_aread(s, B, sc):
        a = s.pick(sc, '[I')
        if not a: return s.s_scalar(B, sc)
        x = B.fresh('I', 'v'); B.aload(x, a, s.idx(sc), 'I'); sc.add('I', x)
    def s_awrite(s, B, sc):
        a = s.pick(sc, '[I')
        if not a: return s.s_scalar(B, sc)
        B.astore(a, s.idx(sc), s.iexpr(sc))
    def s_rowread(s, B, sc):
        m = s.pick(sc, '[[I')
        if not m: return s.s_aread(B, sc)
        t = B.fresh('[I', 'r'); B.aload(t, m, s.idx(sc), '[I'); sc.add('[I', t)
    def s_rowstore(s, B, sc):
        m = s.pick(sc, '[[I')
        if not m: return s.s_awrite(B, sc)
        i = s.idx(sc)
        if s.rng.random() < 0.8:
            u = B.fresh('[I', 'f'); B.newarr(u, '[I', c(s.rng.choice([1, 2, 3, 4]))); sc.add('[I', u)
        else:
            u = s.pick(sc, '[I')
            if not u: return
        B.nn(m); B.idx(m, i); B.emit({'k': 'store', 'place': elem(m, i), 'value': ld(u)})
        if s.rng.random() < 0.4: B.astore(u, c(0), s.iexpr(sc))
    def s_newarr(s, B, sc):
        u = B.fresh('[I', 'f'); B.newarr(u, '[I', c(s.rng.choice([2, 3, 4]))); sc.add('[I', u)
    def s_copyref(s, B, sc):
        t = s.rng.choice(['[I', '[[I', tBox, tCell, tWrap, tPt, tSq]); a = s.pick(sc, t)
        if not a: return
        u = B.fresh(t, 'u'); B.assign(u, ld(a), t); sc.add(t, u)
    def s_getf(s, B, sc):
        cn = s.rng.choice(OBJ); o = s.pick(sc, cdesc(cn))
        if not o: return s.s_scalar(B, sc)
        f, ft = s.rng.choice(FIELDS[cn])
        if ft == 'I':
            x = B.fresh('I', 'v'); B.getf(x, o, cn, f, 'I'); sc.add('I', x)
        else:
            x = B.fresh(ft, 'g'); B.getf(x, o, cn, f, ft); sc.add(ft, x)
    def s_putf(s, B, sc):
        cn = s.rng.choice([x for x in OBJ if x not in FINAL]); o = s.pick(sc, cdesc(cn))
        if not o: return s.s_scalar(B, sc)
        f, ft = s.rng.choice(FIELDS[cn])
        if ft == 'I':
            B.putf(o, cn, f, s.iexpr(sc)); return
        r = s.rng.random()
        if ft in ('[I', '[[I'):
            if r < 0.7:
                u = B.fresh(ft, 'f')
                if ft == '[I': B.newarr(u, '[I', c(s.rng.choice([1, 2, 3, 4])))
                else: B.newarr2(u, '[[I', c(2), c(s.rng.choice([1, 2, 3])))
                sc.add(ft, u)
            else:
                u = s.pick(sc, ft)
                if not u: return
            B.putf(o, cn, f, ld(u))
            if s.rng.random() < 0.4 and ft == '[I': B.astore(u, c(0), s.iexpr(sc))
        else:
            fc = cname(ft)
            if r < 0.6 or fc == cn:
                u = s.newobj(B, sc, fc)
            else:
                u = s.pick(sc, ft)
                if not u: return
            B.putf(o, cn, f, ld(u))
            if fc == BOX and s.rng.random() < 0.4: B.putf(u, BOX, 'x', c(9))
    def newobj(s, B, sc, cn):
        t = B.fresh(cdesc(cn), 'o'); B.new(t, cn)
        cid, ps = s.rng.choice(CTORS[cn]) if s.rng.random() < 0.5 else CTORS[cn][0]
        args = [ld(t)]
        for p in ps:
            if p == 'I': args.append(s.iexpr(sc))
            elif is_cls(p):
                a = s.pick(sc, p)
                if a is None: a = s.newobj(B, sc, cname(p))
                args.append(ld(a))
            else:
                a = s.pick(sc, p)
                if a is None: a = B.fresh(p, 'f'); B.newarr(a, p, c(2)); sc.add(p, a)
                args.append(ld(a))
        B.call(cid, args); sc.add(cdesc(cn), t); return t
    def s_new(s, B, sc): s.newobj(B, sc, s.rng.choice(OBJ))
    def s_call(s, B, sc, retwant=None):
        if not s.lib: return s.s_scalar(B, sc)
        r = s.rng
        cands = [l for l in s.lib]
        two = [l for l in cands if sum(1 for t in l[1] if t not in PRIMS_) >= 2]
        mid, ptypes, ret, inst = r.choice(two) if two and r.random() < 0.6 else r.choice(cands)
        args = []; used = []
        for k, t in enumerate(ptypes):
            if t in PRIMS_:
                args.append(s.iexpr(sc)); continue
            xs = sc.get(t)
            if not xs:
                return s.s_scalar(B, sc)
            if used and r.random() < 0.45:
                same = [u for (ut, u) in used if ut == t]
                a = r.choice(same) if same else r.choice(xs)
            else: a = r.choice(xs)
            used.append((t, a)); args.append(ld(a))
        disp = None
        if inst: disp = r.choice(['exact', 'exact', 'cha'])
        if ret == 'V': B.call(mid, args, dispatch=disp); return
        x = B.fresh('I' if ret in PRIMS_ else ret, 'k')
        B.call(mid, args, dispatch=disp, dst=x, ret='I' if ret in PRIMS_ else ret)
        sc.add('I' if ret in PRIMS_ else ret, x)
    def provide(s, B, sc, t, related=None, dup=None):
        """a local of type t: the same as dup, an interior of related (a field or a row), an existing one, or a new one"""
        r = s.rng
        if dup and B.type_of(dup) == t and r.random() < 0.5: return dup
        if related and r.random() < (0.95 if ALIAS else 0.7):
            rt = B.type_of(related); x = None
            if rt == tBox and t == '[I': x = B.fresh(t, 'g'); B.getf(x, related, BOX, 'w', t)
            elif rt == tCell and t == tBox: x = B.fresh(t, 'g'); B.getf(x, related, CELL, 'b', t)
            elif rt == tCell and t == '[[I': x = B.fresh(t, 'g'); B.getf(x, related, CELL, 'm', t)
            elif rt == '[[I' and t == '[I': x = B.fresh(t, 'r'); B.aload(x, related, c(r.choice([0, 0, 1])), t)
            elif rt == tWrap and t == tPt: x = B.fresh(t, 'g'); B.getf(x, related, WRAP, 'pt', t)
            if x: sc.add(t, x); return x
        xs = sc.get(t)
        if xs and r.random() < 0.75: return r.choice(xs)
        if t == '[I': x = B.fresh(t, 'f'); B.newarr(x, t, c(3))
        elif t == '[[I': x = B.fresh(t, 'f'); B.newarr2(x, t, c(2), c(2))
        elif t in (tBox, tCell, tWrap, tSq, tPt): x = s.newobj(B, sc, cname(t)); return x
        else: return None
        sc.add(t, x); return x
    def s_call_alias(s, B, sc):
        r = s.rng
        two = [l for l in s.lib if sum(1 for t in l[1] if t not in PRIMS_) >= 2 and all(t in PRIMS_ or t in ('[I', '[[I', tBox, tCell, tWrap, tSq, tPt) for t in l[1]) ]
        if not two: return s.s_call(B, sc)
        mid, ptypes, ret, inst = r.choice(two)
        args = []; prev = None; first = None
        for t in ptypes:
            if t in PRIMS_: args.append(s.iexpr(sc)); continue
            a = s.provide(B, sc, t, related=prev if r.random() < (0.9 if ALIAS else 0.6) else None, dup=first)
            if a is None: return s.s_scalar(B, sc)
            args.append(ld(a)); prev = a
            if first is None: first = a
        disp = 'exact' if inst else None
        if ret == 'V': B.call(mid, args, dispatch=disp)
        else:
            rt = 'I' if ret in PRIMS_ else ret
            x = B.fresh(rt, 'k'); B.call(mid, args, dispatch=disp, dst=x, ret=rt); sc.add(rt, x)
    def s_if(s, B, sc):
        r = s.rng
        refs = [(t, n) for t in ('[I', '[[I', tBox, tCell, tWrap) for n in sc.get(t)]
        if refs and r.random() < 0.3:
            t, n = r.choice(refs)
            cond = nullcmp(r.choice(['isnull', 'notnull']), n)
        else:
            cond = cmp_(r.choice(['icmplt', 'icmpge', 'icmpeq', 'icmpne']), s.iexpr(sc), s.iexpr(sc))
        def arm():
            s2 = sc.copy()
            for _ in range(r.choice([1, 2])): s.stmt(B, s2)
        B.if_(cond, arm, arm if r.random() < 0.6 else None)
    def s_join(s, B, sc):
        """t = c ? x : y, then a use of t"""
        r = s.rng
        t0 = r.choice(['[I', tBox])
        xs = sc.get(t0)
        if len(xs) < 1: return
        a = r.choice(xs); b2 = r.choice(xs) if r.random() < 0.7 else a
        t = B.fresh(t0, 'j')
        B.if_(cmp_('icmpgt', s.iexpr(sc), c(0)), lambda: B.assign(t, ld(a), t0), lambda: B.assign(t, ld(b2), t0))
        sc.add(t0, t)
        if t0 == '[I': B.astore(t, c(0), s.iexpr(sc))
        else: B.putf(t, BOX, 'x', s.iexpr(sc))
    def s_loop(s, B, sc):
        r = s.rng
        i = B.fresh('I', 'i'); B.assign(i, c(0), 'I')
        n = s.iexpr(sc)
        sc2 = sc.copy(); sc2.add('I', i)
        def body(lid):
            B.if_(cmp_('icmpge', ld(i), c(r.choice([1, 2, 3]))), lambda: B.brk(lid), None)
            s3 = sc2.copy()
            for _ in range(r.choice([1, 2])): s.stmt(B, s3)
            B.assign(i, bi('iadd', ld(i), c(1)), 'I')
            B.cont(lid)
        B.loop(body)
    def s_throw(s, B, sc):
        B.if_(cmp_('icmplt', s.iexpr(sc), c(-1)), lambda: B.throw('java.lang.IllegalArgumentException'), None)
    def s_nullguard(s, B, sc):
        """t = null; if (c) t = new int[2]; if (t != null) t[0] = 1  (null patterns)"""
        t = B.fresh('[I', 'n'); B.assign(t, null('[I'), '[I')
        B.if_(cmp_('icmpgt', s.iexpr(sc), c(0)), lambda: B.newarr(t, '[I', c(2)), None)
        B.if_(nullcmp('notnull', t), lambda: B.astore(t, c(0), c(1)), None)
    def s_maybenull(s, B, sc):
        """t = null or a fresh array, then a use of t that is not guarded"""
        r = s.rng
        t = B.fresh('[I', 'n'); B.assign(t, null('[I'), '[I')
        B.if_(cmp_('icmpgt', s.iexpr(sc), c(0)), lambda: B.newarr(t, '[I', c(2)), None)
        k = r.choice(['aread', 'putfield', 'rowstore', 'call'])
        if k == 'aread': x = B.fresh('I', 'v'); B.aload(x, t, c(0), 'I'); sc.add('I', x)
        elif k == 'putfield':
            o = s.pick(sc, tBox)
            if o: B.putf(o, BOX, 'w', ld(t))
        elif k == 'rowstore':
            m = s.pick(sc, '[[I')
            if m: B.nn(m); B.idx(m, c(0)); B.emit({'k': 'store', 'place': elem(m, c(0)), 'value': ld(t)})
        else:
            for mid, ptypes, ret, inst in s.lib:
                if ptypes and ptypes[0] == '[I' and not inst and all(x in PRIMS_ or x == '[I' for x in ptypes):
                    B.call(mid, [ld(t) if x == '[I' else c(1) for x in ptypes], dst=None if ret == 'V' else B.fresh('I', 'k'), ret=None if ret == 'V' else 'I'); break
    def s_reassign(s, B, sc):
        """an assignment to an existing reference local (also a parameter)"""
        r = s.rng
        t = r.choice(['[I', '[[I', tBox, tCell, tWrap]); xs = sc.get(t)
        if not xs: return
        x = r.choice(xs)
        if t == '[I' and r.random() < 0.6: B.newarr(x, '[I', c(r.choice([1, 2, 3])))
        elif t == '[[I' and r.random() < 0.6: B.newarr2(x, '[[I', c(2), c(2))
        else: B.assign(x, ld(r.choice(xs)), t)
    def s_stalepath(s, B, sc):
        """t = m[i]; i = i + 1 (or m[j] = fresh); a use of t"""
        r = s.rng
        m = s.pick(sc, '[[I'); ints = [n for n in sc.get('I') if n not in B.pnames_set()]
        if not m: return
        if ints and r.random() < 0.5:
            i = r.choice(ints); t = B.fresh('[I', 'r'); B.aload(t, m, ld(i), '[I'); B.assign(i, bi('iadd', ld(i), c(1)), 'I')
        else:
            t = B.fresh('[I', 'r'); B.aload(t, m, c(0), '[I'); u = B.fresh('[I', 'f'); B.newarr(u, '[I', c(2))
            B.nn(m); B.idx(m, c(r.choice([0, 1]))); B.emit({'k': 'store', 'place': elem(m, c(r.choice([0, 1]))), 'value': ld(u)}) if False else None
            j = c(r.choice([0, 1])); B.nn(m); B.idx(m, j); B.emit({'k': 'store', 'place': elem(m, j), 'value': ld(u)})
        B.astore(t, c(0), c(5))
    def s_lenpath(s, B, sc):
        """t = m[f.length & 1]; f = new int[k]; t[0] = 7"""
        r = s.rng
        m = s.pick(sc, '[[I'); f = B.fresh('[I', 'f'); B.newarr(f, '[I', c(r.choice([2, 3]))); sc.add('[I', f)
        if not m: return
        i = bi('iand', alen(f), c(1)); B.nn(f)
        t = B.fresh('[I', 'r'); B.aload(t, m, i, '[I')
        if r.random() < 0.8: B.newarr(f, '[I', c(r.choice([1, 2, 3])))
        B.astore(t, c(0), c(7))
    def s_lenchain(s, B, sc):
        """w fresh; u = m[w.length & 1]; y = n[u.length & 1]; w = new int[k]; y[0] = 1"""
        r = s.rng
        ms = sc.get('[[I')
        if not ms: return
        m = r.choice(ms); n = r.choice(ms)
        w = B.fresh('[I', 'f'); B.newarr(w, '[I', c(2)); B.nn(w)
        u = B.fresh('[I', 'r'); B.aload(u, m, bi('iand', alen(w), c(1)), '[I')
        y = B.fresh('[I', 'r'); B.nn(u); B.aload(y, n, bi('iand', alen(u), c(1)), '[I')
        B.newarr(w, '[I', c(3))
        B.astore(y, c(0), c(1))
    def s_callkill(s, B, sc):
        """t = m[0]; callee(m); t[0] = 1: a callee that replaces a row ends the path"""
        r = s.rng
        ms = sc.get('[[I')
        if not ms: return
        m = r.choice(ms)
        cands = [l for l in s.lib if not l[3] and l[1] and l[1][0] == '[[I' and all(x in PRIMS_ or x == '[[I' for x in l[1])]
        if not cands: return
        mid, ptypes, ret, inst = r.choice(cands)
        t = B.fresh('[I', 'r'); B.aload(t, m, c(0), '[I')
        args = [ld(m) if x == '[[I' else c(1) for x in ptypes]
        if ret == 'V': B.call(mid, args)
        else: x = B.fresh('I', 'k'); B.call(mid, args, dst=x, ret='I')
        B.astore(t, c(0), c(5))
    def s_callkill_field(s, B, sc):
        """t = b.w; callee(b); t[0] = 1: a callee that replaces the field ends the path"""
        r = s.rng
        bs = sc.get(tBox)
        if not bs: return
        b = r.choice(bs)
        cands = [l for l in s.lib if l[1] and l[1][0] == tBox and all(x in PRIMS_ or x == tBox for x in l[1]) and not l[3]]
        if not cands: return
        mid, ptypes, ret, inst = r.choice(cands)
        t = B.fresh('[I', 'g'); B.getf(t, b, BOX, 'w', '[I')
        args = [ld(b) if x == tBox else c(1) for x in ptypes]
        if ret == 'V': B.call(mid, args)
        else: x = B.fresh('I', 'k'); B.call(mid, args, dst=x, ret='I')
        B.astore(t, c(0), c(5))
    def s_xfer(s, B, sc):
        """read a scalar through one reference local, write it through another"""
        r = s.rng
        names = [(t, n) for t in ('[I', tBox) for n in sc.get(t)]
        if len(names) < 2: return s.s_awrite(B, sc)
        (t1, p), (t2, q) = r.sample(names, 2)
        v = B.fresh('I', 'v')
        if t1 == '[I': B.aload(v, p, c(r.choice([0, 1])), 'I')
        else: B.getf(v, p, BOX, 'x', 'I')
        val = bi('iadd', ld(v), c(r.choice([0, 1])))
        if t2 == '[I': B.astore(q, c(r.choice([0, 1])), val)
        else: B.putf(q, BOX, 'x', val)
        sc.add('I', v)
    def stmt(s, B, sc):
        r = s.rng; s.depth += 1
        weights = [(s.s_scalar, 3), (s.s_aread, 3), (s.s_awrite, 4), (s.s_rowread, 3), (s.s_rowstore, 3), (s.s_newarr, 1), (s.s_copyref, 2),
                   (s.s_getf, 5), (s.s_putf, 5), (s.s_new, 2), (s.s_call, 12), (s.s_join, 1), (s.s_nullguard, 1),
                   (s.s_maybenull, 1), (s.s_reassign, 2), (s.s_stalepath, 2), (s.s_call_alias, 36 if ALIAS else 9), (s.s_lenpath, 1), (s.s_lenchain, 1), (s.s_callkill, 2), (s.s_callkill_field, 2), (s.s_xfer, 2)]
        if s.depth < 3: weights += [(s.s_if, 3), (s.s_loop, 2), (s.s_throw, 1)]
        tot = sum(w for _, w in weights); x = r.random() * tot
        for f, w in weights:
            x -= w
            if x <= 0: f(B, sc); break
        s.depth -= 1
    # ---- one method
    PT_POOL = ['I', '[I', '[I', '[[I', tBox, tBox, tCell, tWrap, tPt, tSq]
    def method(s, idx, cls=None):
        r = s.rng
        inst = cls is not None
        np = r.choice([1, 2, 2, 3, 3, 4])
        ptypes = [r.choice(s.PT_POOL) for _ in range(np)]
        ret = r.choice(['V', 'V', 'I', 'I', '[I', tBox, tPt, tCell])
        name = 'm%d' % idx
        B = MB(cls or 'p.G', name, ptypes, ret, static=not inst, pnames=['a%d' % i for i in range(np)])
        sc = Scope(); s.B = B
        for n, t in B.params:
            sc.add('I' if t in PRIMS_ else t, n)
        for _ in range(r.choice([3, 4, 5, 6, 7, 8])): s.stmt(B, sc)
        # the return
        if ret == 'V': B.ret_()
        elif ret == 'I': B.ret_(s.iexpr(sc))
        else:
            fresh = r.random() < 0.75
            if ret == '[I':
                if fresh: u = B.fresh('[I', 'z'); B.newarr(u, '[I', c(r.choice([1, 2, 3]))); B.ret_(ld(u))
                else:
                    u = s.pick(sc, '[I')
                    if u: B.ret_(ld(u))
                    else: u = B.fresh('[I', 'z'); B.newarr(u, '[I', c(2)); B.ret_(ld(u))
            else:
                cn = cname(ret)
                if fresh or not sc.get(ret):
                    u = s.newobj(B, sc, cn); B.ret_(ld(u))
                else: B.ret_(ld(s.rng.choice(sc.get(ret))))
        m = B.done()
        full = [t for _, t in B.params]
        return m, (m['id'], full, ret, inst)
PRIMS_ = ('Z', 'B', 'S', 'C', 'I', 'J')

def gen_ctor(g, cn, taken):
    """a random constructor of class cn: some fields assigned, some not, a read or a leak of this, an early return, a chain"""
    r = g.rng
    ps = [r.choice(['I', 'I', '[I']) for _ in range(r.choice([0, 1, 2]))]
    desc = '(' + ''.join(ps) + ')V'
    mid = '%s#<init>%s' % (cn, desc)
    if mid in taken: return None
    B = MB(cn, '<init>', ps, 'V', static=False, pnames=['a%d' % i for i in range(len(ps))])
    sc = Scope(); g.B = B
    for n, t in B.params[1:]: sc.add('I' if t in PRIMS_ else t, n)
    sc.add(cdesc(cn), 'this')
    fields = list(FIELDS[cn]); r.shuffle(fields)
    chain = r.random() < 0.12
    if chain:
        cid, cps = CTORS[cn][0]
        B.call(cid, [ld('this')] + [g.iexpr(sc) for _ in cps])
    def early():
        B.if_(cmp_('icmpgt', g.iexpr(sc), c(2)), lambda: B.ret_(), None)
    for f, ft in fields:
        p = r.random()
        if p < 0.08: B.nn('this'); g.leak = None
        if r.random() < 0.10:       # a read of a reference field before it is assigned
            if ft not in PRIMS_ and ft != 'I':
                x = B.fresh(ft, 'g'); B.getf(x, 'this', cn, f, ft)
        if r.random() < 0.10 and not chain:    # a leak of this
            x = B.fresh('I', 'k'); B.call(PEEK[cn], [ld('this')], dispatch='exact', dst=x, ret='I')
        if r.random() < 0.08: early()
        if ft == 'I': B.putf('this', cn, f, g.iexpr(sc)); continue
        q = r.random()
        if r.random() < 0.10 and ft in ('[I', '[[I'):    # assigned in one arm only
            def arm():
                u2 = B.fresh(ft, 'f')
                if ft == '[I': B.newarr(u2, ft, c(2))
                else: B.newarr2(u2, ft, c(2), c(2))
                B.putf('this', cn, f, ld(u2))
            B.if_(cmp_('icmpgt', g.iexpr(sc), c(0)), arm, arm if r.random() < 0.5 else None); continue
        if q < 0.82:
            if ft == '[I': u = B.fresh(ft, 'f'); B.newarr(u, ft, c(r.choice([1, 2, 3])))
            elif ft == '[[I': u = B.fresh(ft, 'f'); B.newarr2(u, ft, c(2), c(2))
            else: u = g.newobj(B, sc, cname(ft))
            B.putf('this', cn, f, ld(u))
        elif q < 0.90:
            a = g.pick(sc, ft)
            if a and a != 'this': B.putf('this', cn, f, ld(a))
        elif q < 0.95: B.putf('this', cn, f, null(ft))
        # else: unassigned
    if r.random() < 0.12:
        x = B.fresh('I', 'k'); B.call(PEEK[cn], [ld('this')], dispatch='exact', dst=x, ret='I')
    B.ret_()
    return B.done(), (mid, ps)

def gen_pt_ctor(g, taken):
    """a random constructor of the value class Pt (final x and y) with a Wrap, a Pt and an int array among the parameters: it lets `this` out
    (a copy into a Wrap, a call that returns it or stores it, a call on it), at any point among the writes of the fields and more than once, may
    write a field twice or a field of another Pt (bytecode only: javac writes each final field once, in its own constructor and through `this`),
    and may chain `this(...)` and write after it"""
    r = g.rng
    ps = [r.choice(['I', tWrap, tWrap, tPt, '[I']) for _ in range(r.choice([1, 2, 3]))]
    if tWrap not in ps and r.random() < 0.7: ps.append(tWrap)
    desc = '(' + ''.join(ps) + ')V'
    mid = 'p.Pt#<init>%s' % desc
    if mid in taken or ps == ['I', 'I']: return None
    B = MB(PT, '<init>', ps, 'V', static=False, pnames=['a%d' % i for i in range(len(ps))])
    sc = Scope(); g.B = B
    for n, t in B.params[1:]: sc.add('I' if t in PRIMS_ else t, n)
    sc.add(tPt, 'this')
    def leak():
        w = g.pick(sc, tWrap)
        k = r.random()
        if w and k < 0.35: B.putf(w, WRAP, 'pt', ld('this'))
        elif w and k < 0.55: B.call('p.G#setPt(Lp/Wrap;Lp/Pt;)V', [ld(w), ld('this')])
        elif k < 0.8:
            q = B.fresh(tPt, 'q'); B.call('p.G#retPt(Lp/Pt;)Lp/Pt;', [ld('this')], dst=q, ret=tPt)
            if w and r.random() < 0.6: B.putf(w, WRAP, 'pt', ld(q))
        else: x = B.fresh('I', 'k'); B.call('p.Pt#peek()I', [ld('this')], dispatch='exact', dst=x, ret='I')
    def write(f):
        B.putf('this', PT, f, g.iexpr(sc))
    def other():
        o = g.pick(sc, tPt)
        if o and o != 'this': B.putf(o, PT, r.choice(['x', 'y']), g.iexpr(sc))
    events = [('w', 'x'), ('w', 'y')]
    if r.random() < 0.25: events.append(('w', r.choice(['x', 'y'])))       # a field written twice
    n_leaks = r.choice([0, 1, 1, 2])
    for _ in range(n_leaks): events.insert(r.randrange(len(events) + 1), ('l', None))
    if r.random() < 0.15: events.insert(r.randrange(len(events) + 1), ('o', None))
    if r.random() < 0.10: events.insert(r.randrange(len(events) + 1), ('c', None))     # this(...)
    r.shuffle(events) if r.random() < 0.3 else None
    for kind, f in events:
        if kind == 'w': write(f)
        elif kind == 'l': leak()
        elif kind == 'o': other()
        elif kind == 'c': B.call('p.Pt#<init>(II)V', [ld('this'), g.iexpr(sc), g.iexpr(sc)])
        if r.random() < 0.08: B.if_(cmp_('icmpgt', g.iexpr(sc), c(2)), lambda: B.ret_(), None)
    if r.random() < 0.25:         # a leak inside a loop, then a write at the top of the next pass
        def body(lid):
            write(r.choice(['x', 'y'])); leak()
            B.if_(cmp_('icmpgt', g.iexpr(sc), c(3)), lambda: B.brk(lid), None)
        B.loop(body)
    B.ret_()
    return B.done(), (mid, ps)

def gen_callee(g, idx):
    """a small method over two or three reference parameters: some writes, some reads (no calls)"""
    r = g.rng
    pool = ['[I', '[I', '[[I', tBox, tBox, tCell, tWrap, tSq]
    if r.random() < 0.15: ptypes = [tBox]
    elif r.random() < 0.3: ptypes = r.choice([[tBox, '[I'], ['[I', tBox], [tCell, '[[I'], [tCell, tBox], [tBox, tBox], ['[[I', '[I']])
    else: ptypes = [r.choice(pool) for _ in range(r.choice([1, 2, 2, 3]))]
    if r.random() < 0.5: ptypes.append('I')
    ret = r.choice(['V', 'V', 'I'])
    cls = r.choice([None, None, BOX, CELL, WRAP, SQ])
    B = MB(cls or 'p.G', 'c%d' % idx, ptypes, ret, static=cls is None, pnames=['a%d' % i for i in range(len(ptypes))])
    sc = Scope(); g.B = B
    for n, t in B.params: sc.add('I' if t in PRIMS_ else t, n)
    g.depth = 2
    pats = [g.s_awrite, g.s_aread, g.s_getf, g.s_putf, g.s_rowread, g.s_rowstore, g.s_scalar, g.s_copyref, g.s_xfer, g.s_xfer, g.s_xfer]
    for _ in range(r.choice([2, 3, 4])): r.choice(pats)(B, sc)
    g.depth = 0
    if ret == 'V': B.ret_()
    else: B.ret_(g.iexpr(sc))
    m = B.done()
    return m, (m['id'], [t for _, t in B.params], ret, cls is not None)

def gen_rec_pair(g, idx):
    """two static methods that call each other under a guard on n: the summaries of one strongly connected component"""
    r = g.rng
    pool = ['[I', '[I', '[[I', tBox, tBox]
    ptypes = [r.choice(pool) for _ in range(r.choice([1, 2, 2]))] + ['I']
    ms = []; sigs = []
    names = ['ra%d' % idx, 'rb%d' % idx]
    for k in (0, 1):
        B = MB('p.G', names[k], ptypes, 'V', static=True, pnames=['a%d' % i for i in range(len(ptypes))])
        sc = Scope(); g.B = B
        for n, t in B.params: sc.add('I' if t in PRIMS_ else t, n)
        n = B.params[-1][0]
        B.if_(cmp_('icmple', ld(n), c(0)), lambda: B.ret_(), None)
        g.depth = 2
        pats = [g.s_awrite, g.s_aread, g.s_getf, g.s_putf, g.s_xfer, g.s_xfer, g.s_rowread, g.s_rowstore]
        for _ in range(r.choice([1, 2, 3])): r.choice(pats)(B, sc)
        g.depth = 0
        other = names[1 - k]
        args = [ld(p) for p, _ in B.params[:-1]]
        if r.random() < 0.3 and len(args) == 2 and ptypes[0] == ptypes[1]: args = args[::-1]
        m1 = B.fresh('I', 'm'); B.assign(m1, bi('isub', ld(n), c(1)), 'I')
        B.call('p.G#%s(%s)V' % (other, ''.join(ptypes)), args + [ld(m1)])
        B.ret_()
        ms.append(B.done())
        sigs.append(('p.G#%s(%s)V' % (names[k], ''.join(ptypes)), list(ptypes), 'V', False))
    return ms, sigs

def leaf_variant(rng):
    """the leaf profile (GEN_PROFILE=leaf, or alias,leaf): some of the five object classes are declared `class` instead of `final`, so that they are leaf classes;
    one of them may get an analysed subclass (a record whose super it is), which makes it an open class"""
    names = [BOX, PT, CELL, WRAP, SQ]
    cl = [dict(c, fields=list(c['fields'])) for c in CLASSES]
    for c in cl:
        if c['name'] in names and rng.random() < 0.45: c['kind'] = 'class'
    ks = [c['name'] for c in cl if c['name'] in names and c['kind'] == 'class']
    if ks and rng.random() < 0.4:       # only a class that is not final can have a subclass
        x = rng.choice(ks)
        cl.append(klass(x + '$Sub', rng.choice(['final', 'class']), [('sx', 'I', False)], sup=x))
    return cl

def gen_doc(seed, nmeth=10, ncallee=6):
    classes = leaf_variant(random.Random(seed * 7919 + 13)) if 'leaf' in PROFILES else CLASSES
    rng = random.Random(seed)
    fixed = fixed_library()
    lib = []
    methods = list(fixed)
    # the constructors are callable from the generated methods by newobj; instance methods and static methods call the generated library
    g = Gen(rng, lib)
    taken = {m['id'] for m in methods}
    for cn in (BOX, CELL, WRAP, PT, SQ):
        for _ in range(rng.choice([0, 1, 2])):
            x = gen_ctor(g, cn, taken)
            if x:
                m, (mid, ps) = x; methods.append(m); taken.add(mid); CTORS[cn].append((mid, ps))
    for _ in range(rng.choice([0, 1, 2, 3])):
        x = gen_pt_ctor(g, taken)
        if x:
            m, (mid, ps) = x; methods.append(m); taken.add(mid); CTORS[PT].append((mid, ps))
    for i in range(ncallee):
        m, sig = gen_callee(g, i)
        if m['id'] in taken: continue
        methods.append(m); lib.append(sig); taken.add(m['id'])
    for i in range(rng.choice([0, 1, 2])):
        ms, sigs = gen_rec_pair(g, i)
        for m2, sg in zip(ms, sigs):
            if m2['id'] in taken: continue
            methods.append(m2); lib.append(sg); taken.add(m2['id'])
    for i in range(nmeth):
        cls = None if rng.random() < 0.55 else rng.choice([BOX, CELL, WRAP, SQ, PT])
        m, sig = g.method(i, cls)
        if m['id'] in taken: continue
        methods.append(m); lib.append(sig); taken.add(m['id'])
    # constructors are shared across documents through CTORS: reset
    for cn in CTORS: del CTORS[cn][1:]
    return doc(methods, classes)
if __name__ == '__main__':
    import json, sys
    d = gen_doc(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
    print(len(d['methods']), 'methods')
