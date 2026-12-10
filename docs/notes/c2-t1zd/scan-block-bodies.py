#!/usr/bin/env python3
# scan-block-bodies.py <jar>...: C2-T1zd's upper-bound reading of the failing shape, the size of one function of a `mutual`
# block, over class-file bytecode (the method of docs/notes/m12-t5ca/scan-borrowed-stores.py, whose class parser it extends).
# A block's function is a loop's body (to its joins) or a recursive method's body. For each method it reads:
#   loops     each backward branch (a branch, goto or switch at S to T <= S) gives the region [T, S]; the region holds every
#             function of that loop's block (and any inner loop), so its counts bound each function's from above;
#   recursion a method that names itself (owner, name and descriptor of an invoke equal its own) is a member of a call
#             cycle; its whole code bounds its function from above (cycles through other methods are not followed).
# Counts in a region (instructions, not IR statements; no dataflow):
#   st    stores to locals, iinc, array and field stores, invokes, returns, athrow, monitorenter/exit: every instruction
#         that can make an IR statement;
#   nest  st plus every branch and switch and every instruction that can make a bind or a check (array loads, divisions and
#         remainders, getfield, getstatic, arraylength, checkcast, new, newarray, anewarray, multianewarray).
#   ins   every instruction (a proxy of N, a block's tokens: a load, a constant, an operation or a store is about one token).
# seg   the longest run of nest instructions on one path that passes no merge: a run starts at the method's entry, an
#       exception handler, an instruction with two or more predecessors or the target of a backward branch, and goes on
#       through each instruction whose one predecessor is the one before it on the path (a function of the block ends at a
#       join, so this reads one function's depth if every merge is a join; it assumes that, and is no bound where not).
# It prints the counts of methods, loops and recursive methods, the loops and recursive methods at or above each threshold,
# and the 15 largest of each by nest.
import sys, struct, zipfile, collections
L = [1] * 256
for o in [16, 18, 188]: L[o] = 2
for o in [17, 19, 20, 132, 178, 179, 180, 181, 182, 183, 184, 187, 189, 192, 193] + list(range(153, 169)) + [198, 199]: L[o] = 3
for o in list(range(21, 26)) + list(range(54, 59)) + [169]: L[o] = 2
L[197] = 4
for o in [185, 186, 200, 201]: L[o] = 5
ST = set(range(54, 87)) | {132, 179, 181, 182, 183, 184, 185, 186, 191, 194, 195} | set(range(172, 178))
BIND = set(range(46, 54)) | set(range(108, 116)) | {178, 180, 187, 188, 189, 190, 192, 197}
BR = set(range(153, 169)) | {170, 171, 198, 199, 200, 201}
def s16(b, p): return struct.unpack('>h', b[p:p + 2])[0]
def s32(b, p): return struct.unpack('>i', b[p:p + 4])[0]
def decode(code):
    """[(offset, opcode, [targets], cp index or None)]"""
    i = 0; n = len(code); out = []
    while i < n:
        o = code[i]; tg = []; cp = None
        if o == 170:
            p = (i + 4) & ~3; d = s32(code, p); lo, hi = struct.unpack('>ii', code[p + 4:p + 12])
            tg = [i + d] + [i + s32(code, p + 12 + 4 * k) for k in range(hi - lo + 1)]; nx = p + 12 + 4 * (hi - lo + 1)
        elif o == 171:
            p = (i + 4) & ~3; d = s32(code, p); k = s32(code, p + 4)
            tg = [i + d] + [i + s32(code, p + 8 + 8 * j + 4) for j in range(k)]; nx = p + 8 + 8 * k
        elif o == 196:
            nx = i + (6 if code[i + 1] == 132 else 4); o = code[i + 1]  # wide: count the widened instruction
        else:
            nx = i + L[o]
            if 153 <= o <= 168 or o in (198, 199): tg = [i + s16(code, i + 1)]
            elif o in (200, 201): tg = [i + s32(code, i + 1)]
            elif 182 <= o <= 185: cp = struct.unpack('>H', code[i + 1:i + 3])[0]
        out.append((i, o, tg, cp)); i = nx
    return out
def cls(b):
    p = 8; cnt = struct.unpack('>H', b[p:p + 2])[0]; p += 2; k = 1; u = {}; ref = {}
    while k < cnt:
        t = b[p]
        if t == 1:
            l = struct.unpack('>H', b[p + 1:p + 3])[0]; u[k] = b[p + 3:p + 3 + l]; p += 3 + l
        elif t in (7, 8, 16, 19, 20): ref[k] = (t, struct.unpack('>H', b[p + 1:p + 3])[0]); p += 3
        elif t == 15: p += 4
        elif t in (9, 10, 11, 12): ref[k] = (t,) + struct.unpack('>HH', b[p + 1:p + 5]); p += 5
        elif t in (3, 4, 17, 18): p += 5
        elif t in (5, 6): p += 9; k += 1
        else: return
        k += 1
    def mref(i):
        e = ref.get(i)
        if not e or e[0] not in (10, 11): return None
        c = ref.get(e[1]); nt = ref.get(e[2])
        if not c or not nt: return None
        return (u.get(c[1]), u.get(nt[1]), u.get(nt[2]))
    p += 2; this = ref.get(struct.unpack('>H', b[p:p + 2])[0]); this = u.get(this[1]) if this else None
    p += 4; ni = struct.unpack('>H', b[p:p + 2])[0]; p += 2 + 2 * ni
    def attrs(p):
        n = struct.unpack('>H', b[p:p + 2])[0]; p += 2; out = []
        for _ in range(n):
            nm, l = struct.unpack('>HI', b[p:p + 6]); out.append((u.get(nm), p + 6, l)); p += 6 + l
        return p, out
    nf = struct.unpack('>H', b[p:p + 2])[0]; p += 2
    for _ in range(nf): p, _a = attrs(p + 6)
    nm = struct.unpack('>H', b[p:p + 2])[0]; p += 2
    for _ in range(nm):
        name = u.get(struct.unpack('>H', b[p + 2:p + 4])[0], b'?'); desc = u.get(struct.unpack('>H', b[p + 4:p + 6])[0], b'?')
        p, a = attrs(p + 6)
        for an, s, l in a:
            if an == b'Code':
                cl = struct.unpack('>I', b[s + 4:s + 8])[0]
                ins = decode(b[s + 8:s + 8 + cl])
                q = s + 8 + cl; ne = struct.unpack('>H', b[q:q + 2])[0]
                handlers = [struct.unpack('>H', b[q + 2 + 8 * h + 4:q + 2 + 8 * h + 6])[0] for h in range(ne)]
                selfcall = any(cp is not None and mref(cp) == (this, name, desc) for _, _, _, cp in ins)
                yield name.decode('latin1') + desc.decode('latin1'), ins, selfcall, handlers
END = {167, 200, 169, 170, 171, 191} | set(range(172, 178))
def segments(ins, handlers):
    """seg depth of each instruction (index-aligned with ins)"""
    idx = {off: k for k, (off, _, _, _) in enumerate(ins)}
    preds = collections.Counter(); single = {}; entry = set(handlers) | {0}
    for k, (off, o, tg, _) in enumerate(ins):
        succ = list(tg)
        if o not in END and k + 1 < len(ins): succ.append(ins[k + 1][0])
        for t in succ:
            preds[t] += 1; single[t] = k
            if t <= off: entry.add(t)
    dep = [0] * len(ins)
    for k, (off, o, tg, _) in enumerate(ins):
        w = 1 if (o in ST or o in BIND or o in BR) else 0
        if off in entry or preds[off] != 1: dep[k] = w
        else:
            pk = single[off]
            dep[k] = w + (dep[pk] if pk < k else 0)
    return dep
def counts(ins):
    st = sum(1 for _, o, _, _ in ins if o in ST)
    return st, st + sum(1 for _, o, _, _ in ins if o in BIND or o in BR)
T = [50, 100, 200, 300, 400, 494, 600, 737]
methods = 0; nloops = 0; lmeth = 0; loops = []; recs = []; segs = []; rsegs = []; lins = []; rins = []
for j in sys.argv[1:]:
    z = zipfile.ZipFile(j)
    for e in z.namelist():
        if not e.endswith('.class'): continue
        for m, ins, selfcall, handlers in cls(z.read(e)) or []:
            methods += 1; ident = e[:-6] + '.' + m[:90]
            idx = {off: k for k, (off, _, _, _) in enumerate(ins)}
            best = None; dep = segments(ins, handlers); inloop = [False] * len(ins); bigins = 0
            for k, (off, o, tg, _) in enumerate(ins):
                for t in tg:
                    if t <= off and t in idx:
                        nloops += 1; region = ins[idx[t]:k + 1]; st, ne = counts(region)
                        bigins = max(bigins, len(region))
                        for r in range(idx[t], k + 1): inloop[r] = True
                        if best is None or ne > best[1]: best = (st, ne, off - t)
            if best:
                lmeth += 1; loops.append((best[1], best[0], best[2], ident))
                segs.append((max(d for d, f in zip(dep, inloop) if f), ident)); lins.append((bigins, ident))
            if selfcall:
                st, ne = counts(ins); recs.append((ne, st, ident)); rsegs.append((max(dep), ident)); rins.append((len(ins), ident))
print('methods', methods, 'backward branches', nloops, 'methods with a loop', lmeth, 'directly recursive methods', len(recs))
for label, rows in (('loop region (largest a method)', loops), ('recursive method', recs)):
    ne = sorted(r[0] for r in rows); stv = sorted(r[1] for r in rows)
    q = lambda v, f: v[min(len(v) - 1, int(f * len(v)))] if v else 0
    print(label, 'nest max', ne[-1] if ne else 0, 'p99', q(ne, .99), 'p99.9', q(ne, .999), 'p99.99', q(ne, .9999),
          '| st max', stv[-1] if stv else 0, 'p99', q(stv, .99), 'p99.9', q(stv, .999), 'p99.99', q(stv, .9999))
    print(' nest>=', [(t, sum(1 for v in ne if v >= t)) for t in T])
    print(' st>=  ', [(t, sum(1 for v in stv if v >= t)) for t in T])
    for r in sorted(rows, reverse=True)[:15]: print(' ', r)
for label, rows in (('seg in a loop region (largest a method)', segs), ('seg in a recursive method', rsegs)):
    v = sorted(r[0] for r in rows)
    q = lambda f: v[min(len(v) - 1, int(f * len(v)))] if v else 0
    print(label, 'max', v[-1] if v else 0, 'p99', q(.99), 'p99.9', q(.999), 'p99.99', q(.9999))
    print(' seg>=', [(t, sum(1 for x in v if x >= t)) for t in T])
    for r in sorted(rows, reverse=True)[:10]: print(' ', r)
for label, rows in (('ins in a loop region (largest a method)', lins), ('ins in a recursive method', rins)):
    v = sorted(r[0] for r in rows)
    q = lambda f: v[min(len(v) - 1, int(f * len(v)))] if v else 0
    print(label, 'max', v[-1] if v else 0, 'p99', q(.99), 'p99.9', q(.999), 'p99.99', q(.9999))
    print(' ins>=', [(t, sum(1 for x in v if x >= t)) for t in (512, 1024, 2048, 4096, 8192)])
    for r in sorted(rows, reverse=True)[:5]: print(' ', r)
