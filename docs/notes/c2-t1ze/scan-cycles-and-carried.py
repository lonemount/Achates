#!/usr/bin/env python3
# scan-cycles-and-carried.py <jar>...: C2-T1ze's upper-bound reading of the shapes of C2-T1n's open family kinds over
# class-file bytecode (the method of docs/notes/m12-t5ca/scan-borrowed-stores.py and docs/notes/c2-t1zd/scan-block-bodies.py,
# whose class parser it extends). Each jar is read as one run's class set (a cycle does not cross jars: the four
# libraries depend one way).
#
# Call cycles. A method with code is a node. An edge is each invoke whose single target the lifter's rule (docs/ir-spec.md,
# L19, L33, L34) gives among the jar's classes: invokestatic and invokespecial, the method that resolution finds from the
# named owner up its superclasses and then its superinterfaces; invokevirtual and invokeinterface, that method when it is
# private or final or its owner class is final ("exact"), else the one method that selection gives over every concrete
# class of the jar that is the owner or below it ("cha"), and no edge where selection gives none, more than one, or a
# method outside the jar. Every other refusal is ignored (externals, instructions the IR does not take, the checker's
# rules), so a component is an upper reading of what a block of the checker's accepted methods can be. A call cycle is a
# strongly connected component of two or more methods, or one method with an edge to itself. Per cycle:
#   m      its members;  calls  its call sites among its members;  J = m x calls (decision "C2-T1y"'s J, by call sites);
#   p_f    a member's parameters (its descriptor's, and the receiver for an instance method);  w_f = 1, or 0 for void;
#   ins    every instruction of a member (a proxy of N: about one token an instruction, as C2-T1zd's `ins`);
#   N~     sum of 1.5 ins_f + 2 p_f (C2-T1zd's 1.5 tokens an instruction, the signature's binder and type a parameter);
#   A      sum of p_f x max(p_f, w_f) (decision "C2-T1za"'s A);  Q~ sum of st_f^2;  P~ sum of b_f x N~_f, b_f the
#          instructions that can make a bind or a check (C2-T1zd's BIND and the invokes);
#   score~ (512 J + 4,096 N~ + Q~ + 8 P~ + 64 A) / 8,388,608, the validation's bound at N_TV 2,048 (decision "C2-T1zd").
# Carried locals. A loop region is a backward branch's range [T, S] (C2-T1zd's); per region:
#   loc    the distinct local slots that a load, store, iinc or ret in it names (an upper reading of the locals one of the
#          loop's functions carries: a function carries what the loop reads or changes; C2-T1za's Live138: 141 slots and
#          142 parameters, so a_f ~ loc + 1);
#   fn     the instructions of the region with two or more predecessors (the loop's head and each join: its functions;
#          Live138x28: 28 if/else and the head, 29 functions);
#   A~     fn x (loc + 1)^2 (every function carrying every slot: an upper reading of A);
#   and, in the rows only, the region's instructions, its instructions that can make a statement (C2-T1zd's `st`) and
#   those that can make a bind or a check (as for a cycle's b_f).
# It prints the distributions, the counts at thresholds and the largest of each reading; with --rows=<file> first, it
# also writes every cycle and every loop region to <file>, one a line.
import sys, struct, zipfile, collections
L = [1] * 256
for o in [16, 18, 188]: L[o] = 2
for o in [17, 19, 20, 132, 178, 179, 180, 181, 182, 183, 184, 187, 189, 192, 193] + list(range(153, 169)) + [198, 199]: L[o] = 3
for o in list(range(21, 26)) + list(range(54, 59)) + [169]: L[o] = 2
L[197] = 4
for o in [185, 186, 200, 201]: L[o] = 5
ST = set(range(54, 87)) | {132, 179, 181, 182, 183, 184, 185, 186, 191, 194, 195} | set(range(172, 178))
BIND = set(range(46, 54)) | set(range(108, 116)) | {178, 180, 187, 188, 189, 190, 192, 197}
END = {167, 200, 169, 170, 171, 191} | set(range(172, 178))
INV = {182, 183, 184, 185}
def s16(b, p): return struct.unpack('>h', b[p:p + 2])[0]
def s32(b, p): return struct.unpack('>i', b[p:p + 4])[0]
def u16(b, p): return struct.unpack('>H', b[p:p + 2])[0]
def decode(code):
    """[(offset, opcode, [targets], cp index or None, local slot or None)]"""
    i = 0; n = len(code); out = []
    while i < n:
        o = code[i]; tg = []; cp = None; sl = None
        if o == 170:
            p = (i + 4) & ~3; d = s32(code, p); lo, hi = struct.unpack('>ii', code[p + 4:p + 12])
            tg = [i + d] + [i + s32(code, p + 12 + 4 * k) for k in range(hi - lo + 1)]; nx = p + 12 + 4 * (hi - lo + 1)
        elif o == 171:
            p = (i + 4) & ~3; d = s32(code, p); k = s32(code, p + 4)
            tg = [i + d] + [i + s32(code, p + 8 + 8 * j + 4) for j in range(k)]; nx = p + 8 + 8 * k
        elif o == 196:
            nx = i + (6 if code[i + 1] == 132 else 4); o = code[i + 1]; sl = u16(code, i + 2)
        else:
            nx = i + L[o]
            if 153 <= o <= 168 or o in (198, 199): tg = [i + s16(code, i + 1)]
            elif o in (200, 201): tg = [i + s32(code, i + 1)]
            elif o in INV: cp = u16(code, i + 1)
            elif 21 <= o <= 25 or 54 <= o <= 58 or o in (132, 169): sl = code[i + 1]
            elif 26 <= o <= 45: sl = (o - 26) % 4
            elif 59 <= o <= 78: sl = (o - 59) % 4
        out.append((i, o, tg, cp, sl)); i = nx
    return out
def nparams(desc):
    d = desc[1:desc.index(')')]; k = 0; i = 0
    while i < len(d):
        while d[i] == '[': i += 1
        if d[i] == 'L': i = d.index(';', i)
        i += 1; k += 1
    return k
class C: pass
def parse(b):
    p = 8; cnt = u16(b, p); p += 2; k = 1; u = {}; ref = {}
    while k < cnt:
        t = b[p]
        if t == 1:
            l = u16(b, p + 1); u[k] = b[p + 3:p + 3 + l].decode('utf-8', 'replace'); p += 3 + l
        elif t in (7, 8, 16, 19, 20): ref[k] = (t, u16(b, p + 1)); p += 3
        elif t == 15: p += 4
        elif t in (9, 10, 11, 12): ref[k] = (t,) + struct.unpack('>HH', b[p + 1:p + 5]); p += 5
        elif t in (3, 4, 17, 18): p += 5
        elif t in (5, 6): p += 9; k += 1
        else: return None
        k += 1
    def cname(i):
        e = ref.get(i); return u.get(e[1]) if e else None
    def mref(i):
        e = ref.get(i)
        if not e or e[0] not in (10, 11): return None
        nt = ref.get(e[2])
        if not nt: return None
        return (cname(e[1]), u.get(nt[1]), u.get(nt[2]), e[0] == 11)
    c = C(); c.flags = u16(b, p); c.name = cname(u16(b, p + 2)); sp = u16(b, p + 4); c.sup = cname(sp) if sp else None
    ni = u16(b, p + 6); c.ifaces = [cname(u16(b, p + 8 + 2 * j)) for j in range(ni)]; p += 8 + 2 * ni
    def attrs(p):
        n = u16(b, p); p += 2; out = []
        for _ in range(n):
            nm, l = struct.unpack('>HI', b[p:p + 6]); out.append((u.get(nm), p + 6, l)); p += 6 + l
        return p, out
    nf = u16(b, p); p += 2
    for _ in range(nf): p, _a = attrs(p + 6)
    nm = u16(b, p); p += 2; c.methods = {}
    for _ in range(nm):
        fl = u16(b, p); name = u.get(u16(b, p + 2), '?'); desc = u.get(u16(b, p + 4), '?')
        p, a = attrs(p + 6); code = None
        for an, s, l in a:
            if an == 'Code':
                ml = u16(b, s + 2); cl = struct.unpack('>I', b[s + 4:s + 8])[0]; ins = decode(b[s + 8:s + 8 + cl])
                q = s + 8 + cl; ne = u16(b, q)
                handlers = [u16(b, q + 2 + 8 * h + 6) for h in range(ne)]
                code = (ml, ins, handlers, [(o, mref(cp)) for _, o, _, cp, _ in ins if cp is not None])
        c.methods[(name, desc)] = (fl, code)
    return c
STATIC, PRIVATE, FINAL, IFACE, ABSTRACT = 0x8, 0x2, 0x10, 0x200, 0x400
def scan_jar(path, cyc, loops, stats):
    z = zipfile.ZipFile(path); classes = {}
    for e in z.namelist():
        if not e.endswith('.class') or e.startswith('META-INF/'): continue
        c = parse(z.read(e))
        if c and c.name and c.name not in classes: classes[c.name] = c
    kids = collections.defaultdict(list)
    for c in classes.values():
        for s in [c.sup] + c.ifaces:
            if s in classes: kids[s].append(c.name)
    def resolve(owner, name, desc):
        k = owner; seen = set()
        while k in classes and k not in seen:
            seen.add(k)
            if (name, desc) in classes[k].methods: return (k, name, desc)
            k = classes[k].sup
        todo = [owner]; seen = set()
        while todo:
            k = todo.pop()
            if k in seen or k not in classes: continue
            seen.add(k); c = classes[k]
            if k != owner and (name, desc) in c.methods and not c.methods[(name, desc)][0] & (ABSTRACT | STATIC | PRIVATE):
                return (k, name, desc)
            todo += c.ifaces + ([c.sup] if c.sup else [])
        return None
    selmemo = {}
    def select(cl, name, desc):
        key = (cl, name, desc)
        if key in selmemo: return selmemo[key]
        k = cl; r = None; seen = set()
        while k in classes and k not in seen:
            seen.add(k); m = classes[k].methods.get((name, desc))
            if m and not m[0] & (ABSTRACT | STATIC): r = (k, name, desc); break
            k = classes[k].sup
        if r is None:  # no class of the chain within the jar declares it: a default method of a superinterface, or outside
            d = resolve(cl, name, desc)
            r = d if d and classes[d[0]].flags & IFACE and classes[d[0]].methods[(name, desc)][1] else 'outside'
        selmemo[key] = r; return r
    concmemo = {}
    def concrete(owner):
        if owner in concmemo: return concmemo[owner]
        out = []; todo = [owner]; seen = set()
        while todo:
            k = todo.pop()
            if k in seen: continue
            seen.add(k)
            if k in classes and not classes[k].flags & (IFACE | ABSTRACT): out.append(k)
            todo += kids.get(k, [])
        concmemo[owner] = out; return out
    tmemo = {}
    def target(o, ref):
        if ref is None or ref[0] not in classes: return None
        key = (o,) + ref[:3]
        if key in tmemo: return tmemo[key]
        owner, name, desc, _ = ref; t = None; m = resolve(owner, name, desc)
        if o in (183, 184):
            t = m
        elif m and (classes[m[0]].methods[(name, desc)][0] & (PRIVATE | FINAL) or classes[owner].flags & FINAL):
            t = m
        else:
            sel = set()
            for k in concrete(owner):
                sel.add(select(k, name, desc))
                if len(sel) > 1: break
            t = sel.pop() if len(sel) == 1 else None
            if t == 'outside': t = None
        if t is not None and not classes[t[0]].methods[(t[1], t[2])][1]: t = None
        tmemo[key] = t; return t
    nodes = {}; edges = {}
    for cn, c in classes.items():
        for (name, desc), (fl, code) in c.methods.items():
            if not code: continue
            v = (cn, name, desc); nodes[v] = (fl, code); stats['methods'] += 1
            es = []
            for o, ref in code[3]:
                t = target(o, ref)
                if t is not None: es.append(t)
            edges[v] = es
    # Tarjan, iterative
    index = {}; low = {}; onst = set(); st = []; comps = []; n = [0]
    for root in nodes:
        if root in index: continue
        work = [(root, 0)]
        while work:
            v, i = work.pop()
            if i == 0:
                index[v] = low[v] = n[0]; n[0] += 1; st.append(v); onst.add(v)
            es = edges[v]; recurse = False
            while i < len(es):
                w = es[i]; i += 1
                if w not in index:
                    work.append((v, i)); work.append((w, 0)); recurse = True; break
                elif w in onst: low[v] = min(low[v], index[w])
            if recurse: continue
            if low[v] == index[v]:
                comp = []
                while True:
                    w = st.pop(); onst.discard(w); comp.append(w)
                    if w == v: break
                comps.append(comp)
            if work:
                u_ = work[-1][0]; low[u_] = min(low[u_], low[v])
    for comp in comps:
        cs = set(comp); calls = sum(1 for v in comp for w in edges[v] if w in cs)
        if len(comp) < 2 and calls == 0: continue
        ps = []; Nt = 0; A = 0; Q = 0; P = 0; ins = 0
        for v in comp:
            fl, code = nodes[v]; pf = nparams(v[2]) + (0 if fl & STATIC else 1); wf = 0 if v[2].endswith(')V') else 1
            k = len(code[1]); st_ = sum(1 for x in code[1] if x[1] in ST); bf = sum(1 for x in code[1] if x[1] in BIND or x[1] in INV)
            nf = 1.5 * k + 2 * pf; ps.append(pf); Nt += nf; A += pf * max(pf, wf); Q += st_ * st_; P += bf * nf; ins += k
        J = len(comp) * calls; sc = (512 * J + 4096 * Nt + Q + 8 * P + 64 * A) / 8388608
        cyc.append((len(comp), calls, max(ps), sum(ps), ins, int(Nt), A, sc, path.split('/')[-1], min(comp)[0] + '.' + min(comp)[1]))
    for v, (fl, code) in nodes.items():
        ins = code[1]; idx = {x[0]: k for k, x in enumerate(ins)}; preds = collections.Counter()
        for k, (off, o, tg, _, _) in enumerate(ins):
            succ = list(tg)
            if o not in END and k + 1 < len(ins): succ.append(ins[k + 1][0])
            for t in succ: preds[t] += 1
        for k, (off, o, tg, _, _) in enumerate(ins):
            for t in tg:
                if t <= off and t in idx:
                    region = ins[idx[t]:k + 1]
                    loc = len({x[4] for x in region if x[4] is not None})
                    fn = sum(1 for x in region if preds[x[0]] >= 2)
                    st_ = sum(1 for x in region if x[1] in ST); bf = sum(1 for x in region if x[1] in BIND or x[1] in INV)
                    loops.append((loc, fn, fn * (loc + 1) ** 2, code[0], path.split('/')[-1], v[0] + '.' + v[1] + v[2][:60],
                                  len(region), st_, bf))
def q(v, f): return v[min(len(v) - 1, int(f * len(v)))] if v else 0
cyc = []; loops = []; stats = collections.Counter(); args = sys.argv[1:]; rows = None
if args and args[0].startswith('--rows='): rows = args.pop(0)[7:]
for j in args: scan_jar(j, cyc, loops, stats)
if rows:  # every cycle and every loop region, one a line, for the note's readings (tab-separated)
    with open(rows, 'w') as f:
        for c in sorted(cyc): f.write('cycle\t' + '\t'.join(str(x) for x in c) + '\n')
        for r in sorted(loops): f.write('loop\t' + '\t'.join(str(x) for x in r) + '\n')
print('methods with code', stats['methods'], '| call cycles', len(cyc), '(one method calling itself',
      sum(1 for c in cyc if c[0] == 1), '; two or more methods', sum(1 for c in cyc if c[0] >= 2), ') | loop regions', len(loops))
multi = [c for c in cyc if c[0] >= 2]
print('cycles of two or more methods by members:', sorted(collections.Counter(
    '2' if c[0] == 2 else '3-4' if c[0] <= 4 else '5-8' if c[0] <= 8 else '9-16' if c[0] <= 16 else '17-32' if c[0] <= 32 else '>32'
    for c in multi).items()))
for label, rows in (('every cycle', cyc), ('cycles of two or more methods', multi)):
    for name, col in (('members', 0), ('largest p_f', 2), ('sum p_f', 3), ('ins', 4), ('N~', 5), ('A', 6), ('score~', 7)):
        v = sorted(r[col] for r in rows)
        print(' %s, %s: max %s p99 %s p99.9 %s p99.99 %s' % (label, name, v[-1] if v else 0, q(v, .99), q(v, .999), q(v, .9999)))
print('cycles of two or more methods: largest p_f >=', [(t, sum(1 for c in multi if c[2] >= t)) for t in (8, 12, 16, 24, 31, 48)],
      '| sum p_f >=', [(t, sum(1 for c in multi if c[3] >= t)) for t in (32, 64, 128, 256, 496)],
      '| N~ >=', [(t, sum(1 for c in multi if c[5] >= t)) for t in (512, 1024, 1536, 2048)],
      '| score~ >=', [(t, sum(1 for c in multi if c[7] >= t)) for t in (0.25, 0.5, 0.75, 1.0)])
print('one method calling itself: p_f >=', [(t, sum(1 for c in cyc if c[0] == 1 and c[2] >= t)) for t in (8, 12, 16, 24, 31, 48)],
      '| N~ >=', [(t, sum(1 for c in cyc if c[0] == 1 and c[5] >= t)) for t in (512, 1024, 1536, 2048)])
print('(columns: members, calls, largest p_f, sum p_f, ins, N~, A, score~, jar, a member)')
for title, key in (('members', lambda c: (c[0], c[5])), ('sum p_f', lambda c: (c[3], c[5])), ('largest p_f', lambda c: (c[2], c[3])),
                   ('N~', lambda c: c[5]), ('score~', lambda c: c[7])):
    print('cycles of two or more methods, the 10 largest by', title)
    for r in sorted(multi, key=key, reverse=True)[:10]: print('  ', r[:7], round(r[7], 3), r[8], r[9][:110])
print('one method calling itself, the 5 largest by p_f')
for r in sorted((c for c in cyc if c[0] == 1), key=lambda c: (c[2], c[5]), reverse=True)[:5]: print('  ', r[:7], round(r[7], 3), r[8], r[9][:110])
for name, col in (('loc', 0), ('fn', 1), ('A~', 2), ('max_locals of the method', 3)):
    v = sorted(r[col] for r in loops)
    print('loop regions, %s: max %s p99 %s p99.9 %s p99.99 %s' % (name, v[-1] if v else 0, q(v, .99), q(v, .999), q(v, .9999)))
print('loop regions: loc >=', [(t, sum(1 for r in loops if r[0] >= t)) for t in (16, 24, 32, 48, 64, 100, 138)],
      '| A~ >=', [(t, sum(1 for r in loops if r[2] >= t)) for t in (8192, 16384, 32768, 65536, 131072)])
print('loop regions: loc >= 32 by fn:', [(t, sum(1 for r in loops if r[0] >= 32 and r[1] >= t)) for t in (2, 4, 8, 16, 29)],
      '| loc >= 64 by fn:', [(t, sum(1 for r in loops if r[0] >= 64 and r[1] >= t)) for t in (2, 4, 8, 16)])
print('(columns: loc, fn, A~, max_locals, jar, method)')
for title, key in (('loc', lambda r: (r[0], r[1])), ('A~', lambda r: r[2])):
    print('loop regions, the 10 largest by', title)
    for r in sorted(set(loops), key=key, reverse=True)[:10]: print('  ', r[:4], r[4], r[5][:110])
