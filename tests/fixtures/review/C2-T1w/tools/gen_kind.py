#!/usr/bin/env python3
# gen_kind.py <kind> <size> <dir>: one program, class E_<kind>_<size>, whose one block is made of a construct kind
# that tools/gen_end.py does not hold (review round 2); it prints the ids of the program's methods. A Kotlin kind
# writes E_<kind>_<size>.kt (@file:JvmName, so the class has the same name) and prints nothing: tools/ids.py lists it.
# Every kind lies within the size envelope of decision "C2-T1zb" at its face. Six kinds whose face alone lay above it
# (more than 64 divisions, more than 32 functions) reach the face here from a base of array loads (`x = t[i];`, the
# statement of tools/gen_end.py's aloop, whose own face is 136): the construct's count is judged at the bound as
# before, at a size real code has.
# A loop of <size> statements of one kind, then one if/else (two functions, P or Q decides):
#   fldw    writes of the 30 int fields of an object        fldr    reads of them
#   mload   loads from an int[][]                            mstore  stores into it
#   newarr  new int[3] and its length                        fill    Arrays.fill(int[], int)
#   copyof  Arrays.copyOf(int[], 3) and its length           acopy   System.arraycopy
#   kdata   (Kotlin) writes of the 30 @JvmField fields of an object
#   lrem    long remainders, after 120 array loads           jdivu   Integer.divideUnsigned, after 126 array loads
# A loop of 120 array loads and <size> statements that each make a join (J and N beside P):
#   sw      switches of four arms                            tern    conditional expressions
#   kwhen   (Kotlin) `when` expressions of four arms
# A loop of <size> statements that each make a join (many functions; J, N and A decide):
#   harr    if/else statements whose arms store into one of 40 int[] parameters (the joins carry the arrays written)
#   hobj    the same with fields of 20 objects of 30 fields
#   nest    if statements nested <size> deep over 40 int locals, each with a statement after it
#   mixj    if/else statements whose arms hold a division, an array store, a field write and a long remainder,
#           over 30 int locals
#   deep    if/else statements whose arms store into parameters of int[][][], long[], long, int[][], short[],
#           byte[][], char[] and long[][] (40 parameters)
#   swj     switches of 20 cases
# A call cycle whose parameters all vary:
#   vrot    32 methods of <size> int parameters, passed on rotated
#   varr    <size> methods of 30 int[] parameters, rotated, each method writes one
import sys
kind, size, out = sys.argv[1], int(sys.argv[2]), sys.argv[3]
cls = "E_%s_%d" % (kind, size)
def m(q): return 1 << (q % 20)
BASE = {"lrem": 120, "jdivu": 126, "sw": 120, "tern": 120, "kwhen": 120}   # array loads before the construct
if kind in ("kdata", "kwhen"):
    w = ['@file:JvmName("%s")' % cls]
    if kind == "kdata":
        w.append("class O%s { %s }" % (cls, "; ".join("@JvmField var f%d: Int = 0" % j for j in range(30))))
        w.append("fun run_%s(n: Int, y: Int, o: O%s): Int {" % (cls, cls))
    else:
        w.append("fun run_%s(n: Int, y: Int, t: IntArray): Int {" % cls)
    w += ["    var x = 1", "    var i = 0", "    while (i < n) {"]
    for k in range(BASE.get(kind, 0)): w.append("        x = t[i]")
    for k in range(size):
        if kind == "kdata": w.append("        o.f%d = o.f%d + i" % (k % 30, (k + 1) % 30))
        else: w.append("        x = when (x and 3) { 0 -> x + 1; 1 -> x xor y; 2 -> x shl 1; else -> x - 2 }")
    w += ["        if ((i and 1) == 0) x += 1 else x -= 1", "        i++", "    }", "    return x", "}"]
    open("%s/%s.kt" % (out, cls), "w").write("\n".join(w) + "\n")
    sys.exit(0)
pre, w, ids = [], ["public class %s {" % cls], None
O = "O" + cls
obj = "final class %s { %s }" % (O, " ".join("int f%d;" % j for j in range(30)))
one = {"fldw": "o.f%d = o.f%d + i;", "fldr": "x = o.f%d;", "mload": "x = g[i][0];", "mstore": "g[i][0] = x;",
       "newarr": "u = new int[3]; x += u.length;", "lrem": "z = z % zz;", "jdivu": "x = Integer.divideUnsigned(x, y);",
       "fill": "java.util.Arrays.fill(t, x);", "copyof": "u = java.util.Arrays.copyOf(t, 3); x += u.length;",
       "acopy": "System.arraycopy(t, 0, t, 1, 1);", "tern": "x = (y > i) ? x + 1 : x - 1;",
       "sw": "switch (x & 3) { case 0: x += 1; break; case 1: x ^= y; break; case 2: x <<= 1; break; default: x -= 2; }"}
if kind in one:
    params, sig, ret = "int n, int y, int[] t", "run(II[I)I", "return x + (int) z;"
    if kind in ("fldw", "fldr"): pre.append(obj); params, sig = "int n, int y, %s o" % O, "run(IIL%s;)I" % O
    if kind == "fldw": ret = "return x + o.f0;"
    if kind == "lrem": params, sig = "int n, int y, long zz, int[] t", "run(IIJ[I)I"
    if kind in ("mload", "mstore"): params, sig = "int n, int y, int[][] g", "run(II[[I)I"
    w += ["    public static int run(%s) {" % params, "        int x = 1;", "        long z = 2L;"]
    if kind in ("newarr", "copyof"): w.append("        int[] u = t;")
    w.append("        for (int i = 0; i < n; i++) {")
    for k in range(BASE.get(kind, 0)): w.append("            x = t[i];")
    for k in range(size):
        s = one[kind]
        w.append("            " + (s % (k % 30, (k + 1) % 30) if kind == "fldw" else s % (k % 30) if kind == "fldr" else s))
    w += ["            if ((i & 1) == 0) x += 1; else x -= 1;", "        }", "        " + ret]
elif kind in ("vrot", "varr"):
    a = 30
    if kind == "vrot": a, size = size, 32
    ty = "int[]" if kind == "varr" else "int"
    ps = ", ".join("%s a%d" % (ty, j) for j in range(a))
    args = ", ".join("a%d" % ((j + 1) % a) for j in range(a))
    for i in range(size):
        body = "if (p <= 0) return a0; return m%d(p - 1, %s) + 1;" % ((i + 1) % size, args) if kind == "vrot" else \
               "if (p <= 0) return a0[0]; a%d[0] = p; return m%d(p - 1, %s) + 1;" % (i % a, (i + 1) % size, args)
        w.append("    public static int m%d(int p, %s) { %s }" % (i, ps, body))
    ids = ["m%d(I%s)I" % (i, ("[I" if kind == "varr" else "I") * a) for i in range(size)]
elif kind == "harr":
    L = 40
    w += ["    public static int run(int n, %s) {" % ", ".join("int[] a%d" % j for j in range(L)), "        int x = 1;",
          "        for (int i = 0; i < n; i++) {"]
    for q in range(size): w.append("            if ((i & %d) == 0) a%d[i] = x; else a%d[i] ^= x;" % (m(q), q % L, (q + 1) % L))
    w += ["            x += a0[i];", "        }", "        return x;"]
    sig = "run(I%s)I" % ("[I" * L)
elif kind == "hobj":
    L = 20; pre.append(obj)
    w += ["    public static int run(int n, %s) {" % ", ".join("%s o%d" % (O, j) for j in range(L)), "        int x = 1;",
          "        for (int i = 0; i < n; i++) {"]
    for q in range(size):
        w.append("            if ((i & %d) == 0) o%d.f%d = x; else o%d.f%d += i;" % (m(q), q % L, q % 30, (q + 1) % L, (q + 3) % 30))
    w += ["            x += o0.f0;", "        }", "        return x;"]
    sig = "run(I%s)I" % (("L%s;" % O) * L)
elif kind == "nest":
    L = 40
    w += ["    public static int run(int n) {", "        int " + ", ".join("v%d = %d" % (j, j) for j in range(L)) + ";",
          "        for (int i = 0; i < n; i++) {"]
    for d in range(size): w.append("            " + "  " * d + "if ((i & %d) == 0) { v%d += v%d;" % (m(d), d % L, (d + 1) % L))
    for d in reversed(range(size)): w.append("            " + "  " * d + "} v%d ^= %d;" % ((d + 2) % L, d + 3))
    for j in range(1, L): w.append("            v%d += v%d;" % (j, j - 1))
    w += ["        }", "        return " + " + ".join("v%d" % j for j in range(L)) + ";"]
    sig = "run(I)I"
elif kind == "mixj":
    L = 30; pre.append(obj)
    w += ["    public static int run(int n, int y, int[] t, long zz, %s o) {" % O, "        int x = 1; long z = 2L;",
          "        int " + ", ".join("v%d = %d" % (j, j) for j in range(L)) + ";", "        for (int i = 0; i < n; i++) {"]
    for q in range(size):
        w.append("            if ((i & %d) == 0) { x = x / y; t[i] = x; v%d += x; } else { o.f%d = x; z = z %% zz; v%d ^= (int) z; }"
                 % (m(q), q % L, q % 30, (q + 1) % L))
    for j in range(1, L): w.append("            v%d += v%d;" % (j, j - 1))
    w += ["        }", "        return x + (int) z + " + " + ".join("v%d" % j for j in range(L)) + ";"]
    sig = "run(II[IJL%s;)I" % O
elif kind == "deep":
    L = 40
    tys = ["int[][][]", "long[]", "long", "int[][]", "short[]", "byte[][]", "char[]", "long[][]"]
    ds = ["[[[I", "[J", "J", "[[I", "[S", "[[B", "[C", "[[J"]
    ops = ["p%d[i][0][0] = x;", "p%d[i] += x;", "p%d += x;", "p%d[i][0] ^= x;", "p%d[i] = (short) x;", "p%d[i][0] = (byte) x;",
           "p%d[i] = (char) x;", "p%d[i][0] = x;"]
    w += ["    public static int run(int n, %s) {" % ", ".join("%s p%d" % (tys[j % 8], j) for j in range(L)), "        int x = 1;",
          "        for (int i = 0; i < n; i++) {"]
    for q in range(size):
        a, b = q % L, (q + 1) % L
        w.append("            if ((i & %d) == 0) { %s } else { %s }" % (m(q), ops[a % 8] % a, ops[b % 8] % b))
    w += ["            x += i;", "        }", "        return x;"]
    sig = "run(I%s)I" % "".join(ds[j % 8] for j in range(L))
elif kind == "swj":
    w += ["    public static int run(int n, int y) {", "        int x = 1;", "        for (int i = 0; i < n; i++) {"]
    for q in range(size):
        w.append("            switch (x & 63) { " + " ".join("case %d: x += %d; break;" % (c, c + q) for c in range(20)) + " default: x -= 2; }")
    w += ["        }", "        return x;"]
    sig = "run(II)I"
else: sys.exit("gen_kind: no kind " + kind)
w += ["}"] if ids is not None else ["    }", "}"]
open("%s/%s.java" % (out, cls), "w").write("\n".join(pre + w) + "\n")
for i in (ids if ids is not None else [sig]): print("%s#%s" % (cls, i))
