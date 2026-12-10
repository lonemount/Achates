"""A scratch checker for the M4 rules of docs/ownership.md: a literal reading, in Python, of the draft text.

Not product code. Input: an IR document (docs/ir-spec.md, M4 subset). Output: a verdict, reasons and manifest members for each method."""
import json, os, sys
from irdsl import *

PRIM = ('Z', 'B', 'S', 'C', 'I', 'J')
MUT = os.environ.get('OWN_MUT', '')       # planted faults: names below

# ---------------------------------------------------------------- paths
def step_i(expr):
    key = json.dumps(expr, sort_keys=True, separators=(',', ':'))
    cval = int(expr['value']) if expr['k'] == 'const' and expr['type'] == 'I' else None
    return ('i', key, frozenset(mentions(expr)), cval)
STAR = ('i', '*', frozenset(), None)
def step_f(name): return ('f', name)
def mentions(e):
    k = e['k']; out = set()
    if k == 'load':
        p = e['place']
        if p['k'] == 'local': out.add(p['name'])
        elif p['k'] == 'elem': out |= {p['array']['name']} | mentions(p['index'])
        elif p['k'] == 'field': out.add(p['base']['name'])
    elif k == 'alen': out.add(e['array']['name'])
    elif k in ('unop', 'conv'): out |= mentions(e['arg'])
    elif k == 'binop': out |= mentions(e['left']) | mentions(e['right'])
    elif k == 'call': 
        for a in e['args']: out |= mentions(a)
    return out
def alens(e):
    """the names whose alen occurs in e"""
    k = e['k']; out = []
    if k == 'alen': out.append(e['array']['name'])
    elif k in ('unop', 'conv'): out += alens(e['arg'])
    elif k == 'binop': out += alens(e['left']) + alens(e['right'])
    elif k == 'load' and e['place']['k'] == 'elem': out += alens(e['place']['index'])
    elif k == 'call':
        for a in e['args']: out += alens(a)
    elif k in ('newarray',): out += alens(e['length'])
    elif k == 'multianewarray':
        for a in e['lengths']: out += alens(a)
    return out
def may_equal(a, b):
    if a[0] != b[0]: return False
    if a[0] == 'f': return a[1] == b[1]
    return not (a[3] is not None and b[3] is not None and a[3] != b[3])
def covers(q, p):
    """the slot path q covers the path p: same root, p at least as long, each step of q may equal p's"""
    if MUT == 'coverexact':
        return q[0] == p[0] and len(p[1]) >= len(q[1]) and all((a == b) for a, b in zip(q[1], p[1]))
    return q[0] == p[0] and len(p[1]) >= len(q[1]) and all(may_equal(a, b) for a, b in zip(q[1], p[1]))
def overlap(u, v):
    if u[0] != v[0]: return False
    n = min(len(u[1]), len(v[1]))
    return all(may_equal(a, b) for a, b in zip(u[1][:n], v[1][:n]))
def shape_of(path):
    root, steps = path
    if root[0] != 'P': return None
    return (root[1], tuple(STAR if s[0] == 'i' else s for s in steps))

# ---------------------------------------------------------------- state
class St:
    __slots__ = ('B', 'DA', 'bot', 'L')
    def __init__(s, B=None, DA=None, bot=False, L=False): s.B = B if B is not None else {}; s.DA = DA; s.bot = bot; s.L = L
    def copy(s): return St(dict(s.B), s.DA, s.bot, s.L)
    def key(s): return (s.bot, tuple(sorted(s.B.items(), key=lambda kv: kv[0])), s.DA, s.L)
BOT = None
def bjoin(a, b):
    if a is None: return b
    if b is None: return a
    return (a[0] or b[0], a[1] | b[1], a[2] or b[2])
def join(s, t):
    if s is None or s.bot: return t
    if t is None or t.bot: return s
    B = dict(s.B)
    for k, v in t.B.items(): B[k] = bjoin(B.get(k), v)
    DA = None if s.DA is None else ((s.DA | t.DA) if MUT == 'daunion' else (s.DA & t.DA))
    return St(B, DA, False, s.L or t.L)
NULLB = (True, frozenset(), False)
def refb(path, stale=False): return (False, frozenset([path]), stale)

# ---------------------------------------------------------------- the document
class Doc:
    def __init__(s, doc):
        s.doc = doc
        s.methods = {m['id']: m for m in doc['methods']}
        s.cls = {c['name']: c for c in doc.get('classes', [])}
        s.kind = {}
        s.classify()
    def is_leaf(s, n):
        """a leaf class (docs/ownership.md section 3): kind `class`, super java.lang.Object, and no record of the document names it as its super.
        Planted faults: leafext (the last condition is dropped), leafsuper (the middle one is)"""
        c = s.cls[n]
        if c['kind'] != 'class': return False
        if c['super'] != 'java.lang.Object' and MUT != 'leafsuper': return False
        if MUT != 'leafext' and any(o['super'] == n for o in s.cls.values()): return False
        return True
    def classify(s):
        """value / owned / open, by the least fixed point of section 3"""
        s.kind = {}
        plain = {n for n, c in s.cls.items() if (c['kind'] == 'final' and c['super'] in ('java.lang.Object', 'java.lang.Record')) or s.is_leaf(n)}
        changed = True
        while changed:
            changed = False
            for n in plain:
                if n in s.kind: continue
                fs = s.cls[n]['fields']
                def ok_value(f): return f['final'] and (f['type'] in PRIM or (is_cls(f['type']) and s.kind.get(cname(f['type'])) == 'value'))
                def ok_owned(f): 
                    t = f['type']
                    if t in PRIM: return True
                    if is_arr(t): return t.lstrip('[') in PRIM
                    if is_cls(t): return s.kind.get(cname(t)) in ('value', 'owned')
                    return False
                if all(ok_value(f) for f in fs): s.kind[n] = 'value'; changed = True
                elif all(ok_owned(f) for f in fs): s.kind[n] = 'owned'; changed = True
    def ckind(s, t):
        """'value', 'owned' or 'open' for a class type descriptor"""
        return s.kind.get(cname(t), 'open')
    def tracked(s, t): return is_arr(t) or (is_cls(t) and s.ckind(t) == 'owned')
    def valuecls(s, t): return is_cls(t) and s.ckind(t) == 'value'
    def supported(s, t):
        if t in PRIM or t == 'V': return True
        if is_arr(t): return t.lstrip('[') in PRIM
        return is_cls(t) and s.ckind(t) != 'open'
    def ftype(s, cn, f):
        for x in s.cls[cn]['fields']:
            if x['name'] == f: return x['type']
        raise KeyError((cn, f))

def all_calls(body):
    """every call node of a method (statements and values), reachable or not: (target, dispatch, line)"""
    out = []
    def walk(b):
        for st in b:
            k = st['k']
            if k == 'call': out.append((st['target'], st.get('dispatch'), st.get('line')))
            elif k == 'assign' and st['value']['k'] == 'call':
                v = st['value']; out.append((v['target'], v.get('dispatch'), st.get('line')))
            elif k == 'if': walk(st['then']); walk(st['else'])
            elif k == 'loop': walk(st['body'])
    walk(body); return out

# ---------------------------------------------------------------- one method
class Analysis:
    def __init__(s, D, m, sigma):
        s.D, s.m, s.sigma = D, m, sigma
        s.types = {p['name']: p['type'] for p in m['params']}
        for l in m['locals']: s.types[l['name']] = l['type']
        s.is_ctor = m['id'].split('#')[1].startswith('<init>')
        s.reasons = set(); s.R = set(); s.W = set()
        s.reporting = True
        s.brk = {}; s.cont = {}
        s.cls_of_this = cname(m['params'][0]['type']) if s.is_ctor else None
        s.is_vctor = s.is_ctor and D.valuecls(m['params'][0]['type'])      # a constructor of a value class (section 4, "The receiver of a value class")
        s.reffields = [f['name'] for f in D.cls[s.cls_of_this]['fields'] if f['type'] not in PRIM] if s.is_ctor else []
    # -- reports
    def report(s, code, detail=None, line=None):
        if s.reporting: s.reasons.add((code, detail, line))
    def read(s, path):
        sh = shape_of(path)
        if sh and s.reporting: s.R.add(sh)
    def write(s, st, path):
        sh = shape_of(path)
        if sh and s.reporting: s.W.add(sh)
        for k, b in list(st.B.items()):
            if any(covers(path, p) for p in b[1]):
                if MUT != 'nokillmove': st.B[k] = (b[0], b[1], True)
    # -- uses
    def use(s, name, st, line):
        b = st.B.get(name)
        if b is None: return ('unassigned',)
        nullable, paths, stale = b
        bad = False
        if (stale or len(paths) >= 2) and MUT != 'nojoin':
            s.report('AMBIGUOUS_PATH', None, line); bad = True
        if nullable and paths and MUT != 'nomaybenull':
            s.report('NULL_ELEMENTS', None, line); bad = True
        if bad: return None
        if nullable and not paths: return ('null',)
        if not paths: return ('null',)
        return ('ref', next(iter(paths)))
    def scan(s, e, st, line):
        """the uses and reads of the alens of an expression"""
        for x in alens(e):
            u = s.use(x, st, line)
            if u and u[0] == 'ref': s.read(u[1])
    def idx_stale(s, e, st):
        """a path made with this index is stale from the start when it has an alen of a local that is not Ref((P(k)))"""
        if MUT == 'noindexok': return False
        for x in alens(e):
            b = st.B.get(x)
            if b is None or b[0] or len(b[1]) != 1 or b[2]: return True
            (r, steps), = b[1]
            if not (r[0] == 'P' and steps == ()): return True
        return False
    def after_assign(s, st, z):
        for k, b in list(st.B.items()):
            if any(any(sp[0] == 'i' and z in sp[2] for sp in p[1]) for p in b[1]):
                if MUT != 'nokillassign': st.B[k] = (b[0], b[1], True)
    def flow(s, expect, actual, line):
        """class types must be equal where a value flows into a place (section 3)"""
        if is_cls(expect) and is_cls(actual) and expect != actual:
            s.report('UNSUPPORTED_TYPE', expect, line)
    def site(s, stmt): return ('A', id(stmt))
    # -- block / statements
    def run(s, body, st):
        for stmt in body:
            if st.bot: break
            st = s.stmt(stmt, st)
        return st
    def stmt(s, stmt, st):
        k = stmt['k']; line = stmt.get('line')
        m = getattr(s, 'st_' + k.replace('.', '_'), None)
        if m is None: raise Exception('stmt ' + k)
        return m(stmt, st, line)
    def st_check_nonnull(s, stmt, st, line):
        u = s.use(stmt['place']['name'], st, line)
        if u and u[0] == 'null':
            return St(bot=True)
        return st
    def st_check_index(s, stmt, st, line):
        s.scan(stmt['index'], st, line)
        u = s.use(stmt['array']['name'], st, line)
        if u and u[0] == 'null': return St(bot=True)
        if u and u[0] == 'ref': s.read(u[1])
        return st
    def st_check_newsize(s, stmt, st, line):
        s.scan(stmt['length'], st, line); return st
    def st_check_divisor(s, stmt, st, line):
        s.scan(stmt['divisor'], st, line); return st
    def st_throw(s, stmt, st, line): return St(bot=True)
    def st_break(s, stmt, st, line):
        s.brk[stmt['target']] = join(s.brk.get(stmt['target']), st); return St(bot=True)
    def st_continue(s, stmt, st, line):
        s.cont[stmt['target']] = join(s.cont.get(stmt['target']), st); return St(bot=True)
    def st_if(s, stmt, st, line):
        c = stmt['cond']
        if c['k'] == 'cmp':
            s.scan(c['left'], st, line); s.scan(c['right'], st, line)
            a = s.run(stmt['then'], st.copy()); b = s.run(stmt['else'], st.copy())
            return join(a, b)
        x = c['arg']
        if x['k'] == 'const': u = ('null',)
        else: u = s.use(x['place']['name'], st, line)
        # the arm in which the argument is null runs as the state is; the other is dead when the argument is Null
        null_arm, nonnull_arm = (stmt['then'], stmt['else']) if c['op'] == 'isnull' else (stmt['else'], stmt['then'])
        sn = st.copy(); sx = st.copy()
        if u and u[0] == 'null': sx = St(bot=True)
        a = s.run(null_arm, sn); b = s.run(nonnull_arm, sx)
        return join(a, b) if c['op'] == 'isnull' else join(b, a)
    def st_loop(s, stmt, st, line):
        lid = stmt['id']
        saved_b, saved_c = dict(s.brk), dict(s.cont)
        outer = s.reporting
        h0 = st; h = st
        while True:
            s.brk, s.cont = dict(saved_b), dict(saved_c)
            s.reporting = False
            end = s.run(stmt['body'], h.copy())
            hn = join(join(h0, end), s.cont.get(lid))
            if hn.key() == h.key(): break
            h = hn
        s.brk, s.cont = dict(saved_b), dict(saved_c)
        s.reporting = outer
        end = s.run(stmt['body'], h.copy())
        out = s.brk.pop(lid, None)
        s.cont.pop(lid, None)
        return out if out is not None else St(bot=True)
    def st_return(s, stmt, st, line):
        rt = s.m['ret']['type']
        if 'value' in stmt:
            v = stmt['value']
            s.scan(v, st, line)
            if v['k'] == 'load' and v['place']['k'] == 'local' and (is_ref(rt)):
                name = v['place']['name']
                s.flow(rt, s.types[name], line)
                u = s.use(name, st, line)
                if u and u[0] == 'null': s.report('NULL_ELEMENTS', None, line)
                elif u and u[0] == 'ref':
                    path = u[1]
                    if s.D.tracked(rt):
                        if path[0][0] == 'P' and MUT != 'noaliasreturn': s.report('ALIAS_RETURN', None, line)
            elif v['k'] == 'const' and v['value'] == 'null':
                s.report('NULL_ELEMENTS', None, line)
        if s.is_ctor and st.DA is not None:
            if set(s.reffields) - set(st.DA) and MUT != 'noctorexit':
                s.report('NULLABLE_FIELD', None, line)
        return St(bot=True)
    # -- assign
    def st_assign(s, stmt, st, line):
        x = stmt['local']; v = stmt['value']; xt = s.types[x]
        k = v['k']
        nb = None   # the new binding of x, if x is a reference local
        if k == 'const':
            if v['value'] == 'null': nb = NULLB
        elif k == 'load':
            p = v['place']
            if p['k'] == 'local':
                if is_ref(xt):
                    s.flow(xt, s.types[p['name']], line)
                    nb = st.B.get(p['name'])
            elif p['k'] == 'elem':
                a = p['array']['name']; i = p['index']
                s.scan(i, st, line)
                u = s.use(a, st, line)
                et = s.types[a][1:]
                if u and u[0] == 'ref': s.read((u[1][0], u[1][1] + (step_i(i),)))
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
                    if u and u[0] == 'ref' and s.is_ctor and u[1] == (('P', 0), ()) and f not in (st.DA or ()) and MUT != 'noctorread':
                        s.report('NULLABLE_FIELD', None, line)
                    b = st.B.get(bn)
                    if b is not None:
                        nb = (False, frozenset((r, ss + (step_f(f),)) for r, ss in b[1]), b[2])
                    s.flow(xt, ft, line)
        elif k == 'new':
            s.flow(xt, cdesc(v['class']), line)
            nb = refb((s.site(stmt), ()))
        elif k in ('newarray', 'multianewarray'):
            for e in ([v['length']] if k == 'newarray' else v['lengths']): s.scan(e, st, line)
            nb = refb((s.site(stmt), ()))
        elif k == 'call':
            nb = s.do_call(stmt, v, x, st, line)
        else:
            s.scan(v, st, line)
        if nb is not None: st.B[x] = nb
        elif x in st.B and not is_ref(xt): del st.B[x]
        s.after_assign(st, x)
        return st
    def st_call(s, stmt, st, line):
        s.do_call(stmt, stmt, None, st, line); return st
    # -- store
    def st_store(s, stmt, st, line):
        place = stmt['place']; v = stmt['value']
        s.scan(v, st, line)
        if place['k'] == 'elem':
            a = place['array']['name']; i = place['index']
            s.scan(i, st, line)
            u = s.use(a, st, line)
            et = s.types[a][1:]
            if not is_ref(et):
                if u and u[0] == 'ref': s.write(st, (u[1][0], u[1][1] + (step_i(i),)))
                return st
            slot = None
            if u and u[0] == 'ref': slot = (u[1][0], u[1][1] + (step_i(i),))
            return s.store_ref(st, slot, v, et, line, 'NULL_ELEMENTS', i)[0]
        else:
            b = place['base']['name']; cn = place['class']; f = place['name']
            u = s.use(b, st, line)
            ft = s.D.ftype(cn, f)
            slot = None
            if u and u[0] == 'ref': slot = (u[1][0], u[1][1] + (step_f(f),))
            if u and u[0] == 'ref' and s.D.valuecls(cdesc(cn)):
                # a final field of a value class: written only by a constructor of its class, through its own receiver, and not after
                # the receiver has left (section 4, "The receiver of a value class")
                own_recv = s.is_vctor and cn == s.cls_of_this and u[1] == (('P', 0), ())
                if not own_recv and MUT != 'nobase': s.report('NULLABLE_FIELD', None, line)
                elif own_recv and st.L and MUT != 'noleft': s.report('NULLABLE_FIELD', None, line)
            if ft in PRIM:
                if slot: s.write(st, slot)
                return st
            st, good = s.store_ref(st, slot, v, ft, line, 'NULLABLE_FIELD', None)
            if good and slot and s.is_ctor and u[1] == (('P', 0), ()) and st.DA is not None:
                st.DA = st.DA | {f}
            return st
    def store_ref(s, st, slot, v, et, line, nullcode, idx):
        """a store of a reference into a slot of type et (a row of an array, or a field)"""
        if v['k'] == 'const':      # const null
            s.report(nullcode, None, line); return st, False
        t = v['place']['name']
        s.flow(et, s.types[t], line)
        b = st.B.get(t)
        u = None
        if b is not None:
            nullable, paths, stale = b
            if nullcode == 'NULLABLE_FIELD':
                # a field: a null or possibly-null value is NULLABLE_FIELD; the other faults as for every use
                if (stale or len(paths) >= 2): s.report('AMBIGUOUS_PATH', None, line)
                if nullable and MUT != 'nofieldnull': s.report('NULLABLE_FIELD', None, line)
                if not stale and len(paths) <= 1 and not nullable: u = ('ref', next(iter(paths)))
            else:
                u = s.use(t, st, line)
                if u and u[0] == 'null': s.report('NULL_ELEMENTS', None, line); u = None
        if u is None or slot is None: return st, u is not None
        path = u[1]
        if s.D.valuecls(et):
            s.write(st, slot)       # a copy of the tree
            if s.is_vctor and path == (('P', 0), ()):       # the receiver itself is the value: it leaves (section 4, "The receiver of a value class")
                if set(s.reffields) - set(st.DA or ()) and MUT != 'noleak': s.report('NULLABLE_FIELD', None, line)
                st.L = True
            return st, True
        if not (path[0][0] == 'A' and path[1] == ()):
            if MUT != 'noaliasstore': s.report('ALIAS_STORE', None, line)
            return st, True
        # the move
        site = path[0]
        s.write_move(st, slot, site)
        stale_len = False
        if idx is not None and s.idx_stale(idx, st): stale_len = True
        for kk, bb in list(st.B.items()):
            if MUT == 'norewrite': break
            newp = frozenset(((slot[0], slot[1] + ss) if r == site else (r, ss)) for r, ss in bb[1])
            st.B[kk] = (bb[0], newp, bb[2] or (stale_len and any(r == site for r, _ in bb[1])))
        return st, True
    def write_move(s, st, slot, site):
        sh = shape_of(slot)
        if sh and MUT != 'nomovewrite' and s.reporting: s.W.add(sh)
        for k, b in list(st.B.items()):
            if any(covers(slot, p) and p[0] != site for p in b[1]):
                if MUT != 'nokillmove': st.B[k] = (b[0], b[1], True)
    # -- calls
    def do_call(s, stmt, call, dst, st, line):
        target = call['target']; args = call['args']
        callee = s.D.methods[target]
        cparams = callee['params']
        cis_ctor = target.split('#')[1].startswith('<init>')
        sg = s.sigma.get(target, (frozenset(), frozenset()))
        R, W = sg
        paths = {}      # arg position -> path (usable references only)
        ok = True
        for i, a in enumerate(args):
            pt = cparams[i]['type']
            if is_ref(pt):
                if a['k'] == 'const':
                    s.report('NULL_ELEMENTS', None, line); ok = False; continue
                name = a['place']['name']
                s.flow(pt, s.types[name], line)
                u = s.use(name, st, line)
                if u is None: ok = False
                elif u[0] == 'null' and not (cis_ctor and i == 0):
                    s.report('NULL_ELEMENTS', None, line); ok = False
                elif u[0] == 'ref': paths[i] = u[1]
            else:
                s.scan(a, st, line)
        # leak of a constructor's `this` before every reference field is assigned
        if s.is_ctor and MUT != 'noleak':
            if any(p == (('P', 0), ()) and not (cis_ctor and i == 0) for i, p in paths.items()) and set(s.reffields) - set(st.DA or ()):
                s.report('NULLABLE_FIELD', None, line)
        if s.is_vctor and MUT != 'noleft' and any(p == (('P', 0), ()) for p in paths.values()):
            # the receiver is an argument: the callee may keep it, and `this(...)` may have. A `this(...)` writes the receiver's fields,
            # which after a leak no write may (section 4, "The receiver of a value class")
            if cis_ctor and paths.get(0) == (('P', 0), ()) and st.L: s.report('NULLABLE_FIELD', None, line)
            st.L = True
        # independence of the arguments of tracked type
        tr = {i: p for i, p in paths.items() if s.D.tracked(cparams[i]['type'])}
        def mapped(i, shapes, withW=True):
            out = []
            for (k, steps) in shapes:
                if k == i: out.append((tr[i][0], tr[i][1] + steps))
            return out
        if MUT != 'noaliasargs':
            for i in tr:
                Wi = mapped(i, W)
                if not Wi: continue
                for j in tr:
                    if i == j: continue
                    Rj = mapped(j, R | W)
                    if any(overlap(a, b) for a in Wi for b in Rj):
                        s.report('ALIAS_ARGS', None, line)
            written = [i for i in tr if any(k == i for k, _ in W)] if MUT != 'nowrittenclause' else []
            for a_i in range(len(written)):
                for a_j in range(a_i + 1, len(written)):
                    if overlap(tr[written[a_i]], tr[written[a_j]]): s.report('ALIAS_ARGS', None, line)
        # effects
        for i, p in paths.items():
            for (k, steps) in W:
                if k == i:
                    if MUT == 'nocallwrite': continue
                    if MUT == 'nocallkill':
                        sh = shape_of((p[0], p[1] + steps))
                        if sh and s.reporting: s.W.add(sh)
                        continue
                    s.write(st, (p[0], p[1] + steps))
            for (k, steps) in R:
                if k == i: s.read((p[0], p[1] + steps))
            # an argument of an array or owned class type read through at all is a read of its root
        # a constructor chained on this: every reference field is assigned
        if cis_ctor and s.is_ctor and 0 in paths and paths[0] == (('P', 0), ()) and st.DA is not None:
            st.DA = frozenset(s.reffields)
        # result
        if dst is None: return None
        rt = callee['ret']['type']
        if is_ref(rt):
            s.flow(s.types[dst], rt, line)
            return refb((s.site(stmt), ()))
        return None

# ---------------------------------------------------------------- the document
def type_reasons(D, m):
    out = set()
    types = [p['type'] for p in m['params']] + [m['ret']['type']] + [l['type'] for l in m['locals']]
    def consts(b):
        for st in b:
            def ev(e):
                if isinstance(e, dict):
                    if e.get('k') == 'const' and is_ref(e['type']): types.append(e['type'])
                    for v in e.values(): ev(v)
                elif isinstance(e, list):
                    for v in e: ev(v)
            ev(st)
    consts(m['body'])
    for t in types:
        if t == 'V': continue
        if is_ref(t) and not D.supported(t): out.add(('UNSUPPORTED_TYPE', t, None))
        if is_cls(t) and cname(t) not in D.cls: out.add(('UNSUPPORTED_TYPE', t, None))
    return out

def tarjan(nodes, edges):
    idx = {}; low = {}; onst = set(); st = []; out = []; c = [0]
    def sc(v):
        idx[v] = low[v] = c[0]; c[0] += 1; st.append(v); onst.add(v)
        for w in edges.get(v, ()):
            if w not in idx: sc(w); low[v] = min(low[v], low[w])
            elif w in onst: low[v] = min(low[v], idx[w])
        if low[v] == idx[v]:
            comp = []
            while True:
                w = st.pop(); onst.discard(w); comp.append(w)
                if w == v: break
            out.append(comp)
    for v in nodes:
        if v not in idx: sc(v)
    return out      # reverse topological: callees first

class Result:
    pass

def check(docj):
    D = Doc(docj)
    lifted = [m for m in docj['methods'] if 'refused' not in m]
    edges = {m['id']: sorted({t for t, _, _ in all_calls(m['body']) if t in D.methods and 'refused' not in D.methods[t]}) for m in lifted}
    sigma = {}
    own = {}
    for comp in tarjan([m['id'] for m in lifted], edges):
        for mid in comp: sigma[mid] = (frozenset(), frozenset())
        while True:
            changed = False
            if MUT == 'nosccfix' and len(comp) > 1 and all(sigma[x] != (frozenset(), frozenset()) or False for x in comp) and False: pass
            for mid in comp:
                m = D.methods[mid]
                a = Analysis(D, m, sigma)
                init = St(DA=frozenset() if a.is_ctor else None)
                for p in m['params']:
                    if is_ref(p['type']):
                        pass
                for k, p in enumerate(m['params']):
                    if is_ref(p['type']): init.B[p['name']] = refb((('P', k), ()))
                a.run(m['body'], init)
                a.reasons |= type_reasons(D, m)
                new = (sigma[mid][0] | frozenset(a.R), sigma[mid][1] | frozenset(a.W))
                if new != sigma[mid]: sigma[mid] = new; changed = True
                own[mid] = a
            if not changed or (MUT == 'nosccfix' and len(comp) > 1): break
    res = {}
    S = {mid for mid, a in own.items() if not a.reasons}
    for m in docj['methods']:
        if 'refused' in m: continue
    # callee closure
    Sstar = set(S)
    while True:
        drop = {mid for mid in Sstar if any((t not in Sstar) for t, _, _ in all_calls(D.methods[mid]['body']))}
        if not drop: break
        Sstar -= drop
    for m in docj['methods']:
        r = Result(); r.id = m['id']
        if 'refused' in m:
            r.status = 'REJECTED'; r.reasons = {(x['code'], x.get('detail'), x.get('line')) for x in m['refused']}
        else:
            a = own[m['id']]
            reasons = set(a.reasons)
            if m['id'] in S and m['id'] not in Sstar:
                for t, d, line in all_calls(m['body']):
                    if t not in Sstar: reasons.add(('UNKNOWN_EXTERNAL', t, line))
            r.reasons = reasons
            r.status = 'ACCEPTED' if not reasons else 'REJECTED'
            R, W = sigma[m['id']]
            r.R, r.W = R, W
            names = [p['name'] for p in m['params']]
            ctor = a.is_ctor
            def pnames(sh): return sorted({k for k, _ in sh if not (ctor and k == 0)})
            r.reads = [names[k] for k in pnames(R | W)] if False else [names[k] for k in pnames(R)]
            r.writes = [names[k] for k in pnames(W)]
            rt = m['ret']['type']
            r.kind = 'void' if rt == 'V' and not ctor else ('fresh' if ctor or D.tracked(rt) else 'value')
            r.callees = sorted({t for t, _, _ in all_calls(m['body'])})
            r.is_ctor = ctor
        res[m['id']] = r
    # closed_world: a cha call in the closure of the callees, or a leaf class that the activation names (docs/promise/assumptions.md section 4)
    cw = {}
    def closure(mid):
        """the methods of the activation: mid and every method that it calls, directly or not, reachable or not (those that have an IR body)"""
        if MUT == 'nocwcallee': return [mid]
        seen = []; todo = [mid]
        while todo:
            x = todo.pop()
            if x in seen or 'refused' in D.methods[x]: continue
            seen.append(x)
            if MUT == 'nocwdeep' and x != mid: continue       # the direct callees only
            todo += [t for t, _, _ in all_calls(D.methods[x]['body']) if t in D.methods]
        return seen
    def has_cha(mid):
        return any(d == 'cha' for x in closure(mid) for _, d, _ in all_calls(D.methods[x]['body']))
    def names_leaf(mid):
        return any(D.is_leaf(c) for c in named_classes(D, [D.methods[x] for x in closure(mid)]))
    for mid, r in res.items():
        if hasattr(r, 'callees'):
            r.has_cha = has_cha(mid); r.names_leaf = names_leaf(mid)
            r.closed_world = r.has_cha or r.names_leaf
    return D, res, sigma

def new_classes(body):
    out = []
    def walk(b):
        for st in b:
            k = st['k']
            if k == 'assign' and st['value']['k'] == 'new': out.append(st['value']['class'])
            elif k == 'if': walk(st['then']); walk(st['else'])
            elif k == 'loop': walk(st['body'])
    walk(body); return out

def named_classes(D, ms):
    """the classes that the activation names: of each parameter (this included), the result and each local that has a class type, of each `new`,
    the method's own class when it is an instance method or a constructor; and the class of each field of a class type of each class in the set.
    Planted faults: nocwctor (the receiver of a constructor is no parameter), nocwlocal, nocwfield"""
    out = set()
    for m in ms:
        is_ctor = m['id'].split('#')[1].startswith('<init>')
        for k, p in enumerate(m['params']):
            if MUT == 'nocwctor' and is_ctor and k == 0: continue
            if is_cls(p['type']): out.add(cname(p['type']))
        if is_cls(m['ret']['type']): out.add(cname(m['ret']['type']))
        if MUT != 'nocwlocal':
            for l in m['locals']:
                if is_cls(l['type']): out.add(cname(l['type']))
        out |= set(new_classes(m['body']))
        if m['params'] and m['params'][0]['name'] == 'this' and not (MUT == 'nocwctor' and is_ctor): out.add(m['id'].split('#')[0])
    if MUT == 'nocwfield': return {c for c in out if c in D.cls}
    todo = list(out)
    while todo:
        c = todo.pop()
        if c not in D.cls: continue
        for f in D.cls[c]['fields']:
            if is_cls(f['type']) and cname(f['type']) not in out: out.add(cname(f['type'])); todo.append(cname(f['type']))
    return {c for c in out if c in D.cls}

def fmt(r):
    rs = ', '.join('%s%s%s' % (c, ':' + d if d else '', '@%s' % l if l else '') for c, d, l in sorted(r.reasons, key=lambda x: (x[2] or 0, x[0], x[1] or '')))
    if r.status == 'REJECTED': return 'REJECT [%s]' % rs
    return 'ACCEPT reads=%s writes=%s ret=%s%s callees=%s' % (r.reads, r.writes, r.kind, ' cw' if r.closed_world else '', r.callees)


def assumes(D, m, r, res):
    """the words of docs/ownership.md section 8, in order"""
    names = [p['name'] for p in m['params']]
    ctor = m['id'].split('#')[1].startswith('<init>')
    refs = [(k, p['name']) for k, p in enumerate(m['params']) if is_ref(p['type']) and not (ctor and k == 0)]
    out = ['nonnull(%s)' % n for _, n in refs] + ['unshared(%s)' % n for _, n in refs]
    out += ['disjoint(%s, %s)' % (a[1], b[1]) for i, a in enumerate(refs) for b in refs[i + 1:]]
    out += ['in_range(%s)' % p['name'] for p in m['params'] if p['type'] in ('Z', 'B', 'S', 'C')]
    out.append('clinit_ok')
    if r.closed_world: out.append('closed_world')
    out += ['no_stack_overflow', 'no_oom']
    return out

def manifest(docj):
    D, res, sigma = check(docj)
    out = []
    for m in docj['methods']:
        r = res[m['id']]
        if r.status == 'REJECTED':
            out.append({'id': m['id'], 'status': 'REJECTED', 'reasons': [{'code': c, **({'detail': d} if d else {}), **({'line': l} if l else {})} for c, d, l in sorted(r.reasons, key=lambda x: (x[2] or 0, x[0], x[1] or ''))]})
        else:
            out.append({'id': m['id'], 'status': 'ACCEPTED', 'reads': r.reads, 'writes': r.writes, 'returns': {'kind': r.kind, 'updated': r.writes},
                        'assumes': assumes(D, m, r, res), 'callees': r.callees})
    return out
