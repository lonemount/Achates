#!/usr/bin/env python3
# gen_end.py <kind> <size> <dir>: one program, class E_<kind>_<size>, whose one block grows with <size>; it prints the
# ids of the program's methods.
# Sizes (C2-T1zc, decision "C2-T1zb": every generated test input within the sizes real code reaches, a method of at
# most about 800 statements, 140 locals, 64 divisions and 8,000 tokens, a block of at most 32 functions). The kinds
# of expected/ends.tsv reach the face of the bound within that envelope:
#   aloop    a loop whose body is <size> array loads (null check, index check, load), then one if/else, so that the
#            block has two functions (P)
#   mix      the same with <size> statements in turn: addition, division, array load, shifts, array store, long arithmetic
#   live138, live100, live64   finding F3's loop (tools/gen_live.py, mode rw): a loop over 138, 100 or 64 int locals,
#            each read and updated in it, then <size> if/else statements; every join's function takes the locals and
#            gives them back (A, with N)
#   pcycle   a call cycle of 8 methods of <size> int parameters each, all passed on (A by a_f^2, with N: the call
#            cycle that its parameters bring to the face)
#   jloop    a loop of <size> array loads, then 31 if/else statements: a block inside one method of 32 functions
#            (J = nR carries a share of the bound, with P)
# The kinds below grow along one measure and reach the face only above the envelope (their last ends are in
# README.md, "Sizes"). They are not in expected/ends.tsv and run.sh builds none of them; the generator keeps them for
# sizes within the envelope (C2-T1n's family at the validation's face reads qloop and ncycle). Do not generate them
# at a size above it:
#   jcycle  a call cycle of <size> methods, one call each (J)
#   ncycle  a call cycle of 16 methods, each returning the next member's result plus a chain of <size> additions (N)
#   qloop   a loop whose body is <size> pure steps, then one if/else, so that the block has two functions (Q, with N)
#   ploop   the same with <size> int divisions (binds: P)
#   bigexpr the same with <size> divisions whose dividend is a chain of twelve operations (binds among large expressions)
#   jedge   a call cycle of 60 methods, each with <size> divisions before its call (the J-P line; 60 functions, so no
#           size of it is within the envelope)
#   acycle  a call cycle of 2 methods of <size> int parameters each, all but the first passed on (A, decision "C2-T1za":
#           a_f = <size>, w_f = 1, so A = 2 <size>^2)
#   wloop   a loop over 40 locals that eight if/else statements update, and then <size> more locals that are written
#           after the last of them and read after the loop: each join's function takes the 40 and gives back the 40 and
#           the <size>, a result wider than its parameters (A by a_f w_f)
import sys
kind, size, out = sys.argv[1], int(sys.argv[2]), sys.argv[3]
cls = "E_%s_%d" % (kind, size)
w = ["public class %s {" % cls]
if kind == "jcycle":
    for i in range(size):
        w.append("    public static int m%d(int p) { if (p <= 0) return 0; return m%d(p - 1) + 1; }" % (i, (i + 1) % size))
elif kind == "ncycle":
    chain = " + ".join((["a", "b"] * size)[: size + 1])
    for i in range(16):
        w.append("    public static int m%d(int p, int a, int b) { if (p <= 0) return 0; return m%d(p - 1, a, b) + (%s); }" % (i, (i + 1) % 16, chain))
elif kind == "jedge":
    for i in range(60):
        w.append("    public static int m%d(int p, int y) { if (p <= 0) return 0; int x = p;%s return m%d(p - 1, y) + x; }"
                 % (i, " x = x / y;" * size, (i + 1) % 60))
elif kind == "acycle":
    ps = ", ".join("int a%d" % j for j in range(size - 1))
    args = ", ".join("a%d" % j for j in range(size - 1))
    for i in range(2):
        w.append("    public static int m%d(int p, %s) { if (p <= 0) return a0; return m%d(p - 1, %s) + 1; }" % (i, ps, (i + 1) % 2, args))
elif kind == "pcycle":
    ps = ", ".join("int a%d" % j for j in range(size - 1))
    args = ", ".join("a%d" % j for j in range(size - 1))
    for i in range(8):
        w.append("    public static int m%d(int p, %s) { if (p <= 0) return a0; return m%d(p - 1, %s) + 1; }" % (i, ps, (i + 1) % 8, args))
elif kind in ("live138", "live100", "live64"):
    L = int(kind[4:])
    w.append("    public static int run(int n) {")
    for j in range(L):
        w.append("        int v%d = %d;" % (j, j))
    w.append("        int acc = 0;")
    w.append("        for (int i = 0; i < n; i++) {")
    w.append("            acc += " + " ^ ".join("v%d" % j for j in range(L)) + ";")
    for j in range(L):
        w.append("            v%d += 1;" % j)
    for k in range(size):
        a, b = k % L, (k + 1) % L
        w.append("            if ((i & %d) == 0) v%d += v%d; else v%d ^= %d;" % (1 << (k % 20), a, b, a, k + 3))
    w.append("        }")
    w.append("        int s = acc;")
    for j in range(L):
        w.append("        s += v%d;" % j)
    w.append("        return s;")
    w.append("    }")
elif kind == "wloop":
    w.append("    public static int run(int n) {")
    w.append("        int " + ", ".join("v%d = %d" % (j, j) for j in range(40)) + ";")
    w.append("        int " + ", ".join("u%d = %d" % (j, j) for j in range(size)) + ";")
    w.append("        for (int i = 0; i < n; i++) {")
    for q in range(8):
        w.append("            if ((i & %d) == 0) v%d += v%d; else v%d ^= %d;" % (1 << q, q, q + 1, q, q + 3))
    for j in range(1, 40):
        w.append("            v%d += v%d;" % (j, j - 1))
    for j in range(size):
        w.append("            u%d = v%d + %d;" % (j, j % 40, j))
    w.append("        }")
    w.append("        return " + " + ".join(["v%d" % j for j in range(40)] + ["u%d" % j for j in range(size)]) + ";")
    w.append("    }")
else:
    w.append("    public static int run(int n, int y, int[] t) {")
    w.append("        int x = 1;")
    w.append("        long z = 2L;")
    w.append("        for (int i = 0; i < n; i++) {")
    for k in range(size):
        if kind == "qloop": w.append("            x = x + y;")
        elif kind == "ploop": w.append("            x = x / y;")
        elif kind in ("aloop", "jloop"): w.append("            x = t[i];")
        elif kind == "bigexpr": w.append("            x = (x + y - i + x * y - (x ^ y) + (x & i) - (y | i) + x + y - i) / y;")
        elif kind == "mix":
            w.append(["            x = x + y;", "            x = x / y;", "            x = t[i];", "            x = (x << 3) ^ (y >>> 2);",
                      "            t[i] = x;", "            z = z * (long) x + (long) y; x = (int) (z >> 7);"][k % 6])
        else: sys.exit("gen_end: no kind " + kind)
    if kind == "jloop":
        for q in range(31):
            w.append("            if ((i & %d) == 0) x += %d; else x -= %d;" % (1 << (q % 20), q + 1, q + 2))
    else:
        w.append("            if ((i & 1) == 0) x += 1; else x -= 1;")
    w.append("        }")
    w.append("        return x + (int) z;")
    w.append("    }")
w.append("}")
open("%s/%s.java" % (out, cls), "w").write("\n".join(w) + "\n")
# the ids of its methods, one a line
if kind == "jcycle": ids = ["m%d(I)I" % i for i in range(size)]
elif kind == "ncycle": ids = ["m%d(III)I" % i for i in range(16)]
elif kind == "jedge": ids = ["m%d(II)I" % i for i in range(60)]
elif kind == "acycle": ids = ["m%d(%s)I" % (i, "I" * size) for i in range(2)]
elif kind == "pcycle": ids = ["m%d(%s)I" % (i, "I" * size) for i in range(8)]
elif kind == "wloop" or kind.startswith("live"): ids = ["run(I)I"]
else: ids = ["run(II[I)I"]
for i in ids: print("%s#%s" % (cls, i))
