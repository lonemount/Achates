#!/usr/bin/env python3
# gen_refuse.py <dir>: Refuse.java and Blk.kt, the programs of the refusal's rule (docs/ownership.md section 7,
# "Mutual-block bound"): a block inside one method past the bound, its callers, a method with a block on each side of
# the bound, a call cycle past the bound with a caller outside, a small cycle that calls a refused method, neighbours
# that nothing touches, a lone recursive definition (outside the rule), and in Kotlin the methods of default arguments
# (the checker's marker methods) around a refused method. expected/refuse.txt and expected/blk.txt hold what the rule
# gives each method.
# Every block past the bound here is a shape within the size envelope of decision "C2-T1zb" (the person, 2026-11-21:
# test inputs stay near real code): finding F3's loop over 100 int locals with 12 if/else statements (13 functions;
# the face of that loop is 7 statements, expected/ends.tsv's live100), and 170 array loads in one function (510
# checked statements; a loop's face is 136 loads, expected/ends.tsv's aloop). Before, they were a loop of 100 if/else
# statements (101 functions), a lone definition of 230 divisions and a call cycle of 130 methods.
import sys
out = sys.argv[1]
L, K, LOADS = 100, 12, 170

def live(w, ind, i="i"):
    """The body of F3's loop: one statement reads the L locals, each is updated, then K if/else statements (K joins)."""
    w.append("%sacc += %s;" % (ind, " ^ ".join("v%d" % j for j in range(L))))
    for j in range(L):
        w.append("%sv%d += 1;" % (ind, j))
    for q in range(K):
        a, b = q % L, (q + 1) % L
        w.append("%sif ((%s & %d) == 0) v%d += v%d; else v%d ^= %d;" % (ind, i, 1 << (q % 20), a, b, a, q + 3))

def locals_(w):
    for j in range(L):
        w.append("        int v%d = %d;" % (j, j))
    w.append("        int acc = 0;")

def result(w):
    w.append("        int s = acc;")
    for j in range(L):
        w.append("        s += v%d;" % j)
    w.append("        return s;")

w = ["public class Refuse {"]
# a block inside one method, past the bound: 13 functions over 100 locals
w.append("    public static int big(int n) {")
locals_(w)
w.append("        for (int i = 0; i < n; i++) {")
live(w, "            ")
w.append("        }")
result(w)
w.append("    }")
w.append("    public static int caller(int n) { return big(n) + 1; }")
w.append("    public static int callerOfCaller(int n) { return caller(n) + small(n); }")
# neighbours within the bound
w.append("    public static int small(int n) {")
w.append("        int s = 0;")
w.append("        for (int i = 0; i < n; i++) { if ((i & 1) == 0) s += i; s ^= 3; }")
w.append("        return s;")
w.append("    }")
w.append("    public static int usesSmall(int n) { return small(n) * 2; }")
# one method, two blocks: the first within the bound, the second past it
w.append("    public static int twoLoops(int n) {")
locals_(w)
w.append("        for (int i = 0; i < n; i++) { if ((i & 1) == 0) v0 += i; v0 ^= 3; }")
w.append("        for (int k = 0; k < n; k++) {")
live(w, "            ", i="k")
w.append("        }")
result(w)
w.append("    }")
# a small cycle, within the bound taken alone, one of whose members calls the refused method
w.append("    public static int ping(int n) { if (n <= 0) return 0; return pong(n - 1) + 1; }")
w.append("    public static int pong(int n) { if (n <= 0) return big(n); return ping(n - 1) + 2; }")
# a small cycle that nothing touches
w.append("    public static int tick(int n) { if (n <= 0) return 0; return tock(n - 1) + 1; }")
w.append("    public static int tock(int n) { if (n <= 0) return 1; return tick(n - 1) + 2; }")
# a lone recursive definition of 170 array loads: no block, so the rule does not judge it (as a loop it is past the
# bound: aloop's end is 136 loads)
w.append("    public static int self(int n, int[] t) {")
w.append("        if (n <= 0) return 0;")
w.append("        int x = n;")
for k in range(LOADS):
    w.append("        x = t[n];")
w.append("        return self(n - 1, t) + x;")
w.append("    }")
# a call cycle past the bound (4 methods, the first with the 170 array loads), with a caller outside
w.append("    public static int c0(int p, int[] t) {")
w.append("        if (p <= 0) return 0;")
w.append("        int x = p;")
for k in range(LOADS):
    w.append("        x = t[p];")
w.append("        return c1(p - 1, t) + x;")
w.append("    }")
for i in range(1, 4):
    w.append("    public static int c%d(int p, int[] t) { if (p <= 0) return 0; return c%d(p - 1, t) + 1; }" % (i, (i + 1) % 4))
w.append("    public static int intoCycle(int n, int[] t) { return c0(n, t) + 1; }")
w.append("}")
open(out + "/Refuse.java", "w").write("\n".join(w) + "\n")

k = []
def klive(ind):
    """F3's loop in Kotlin (tools/gen_live_kt.py's shape): L locals, K if/else statements; `s` holds the result."""
    for j in range(L): k.append("%svar v%d = %d" % (ind, j, j))
    k.append("%svar acc = 0" % ind)
    k.append("%svar i = 0" % ind)
    k.append("%swhile (i < n) {" % ind)
    k.append("%s    acc += %s" % (ind, " xor ".join("v%d" % j for j in range(L))))
    for j in range(L): k.append("%s    v%d += 1" % (ind, j))
    for q in range(K):
        a, b = q % L, (q + 1) % L
        k.append("%s    if ((i and %d) == 0) v%d += v%d else v%d = v%d xor %d" % (ind, 1 << (q % 20), a, b, a, a, q + 3))
    k.append("%s    i++" % ind)
    k.append("%s}" % ind)
    k.append("%svar s = acc" % ind)
    for j in range(L): k.append("%ss += v%d" % (ind, j))
k.append("fun big(n: Int, k: Int = 3): Int {")
klive("    ")
k.append("    return k + s")
k.append("}")
k.append("")
k += [
    "fun small(n: Int, k: Int = 2): Int { var s = 0; var i = 0; while (i < n) { if ((i and 1) == 0) s += k; s = s xor 3; i++ }; return s }", "",
    "fun caller(n: Int): Int = big(n, 1) + 1", "",
    "fun callerOfCaller(n: Int): Int = caller(n) + small(n)", "",
    "fun viaDefault(n: Int): Int = big(n)", "",
    "fun viaSmallDefault(n: Int): Int = small(n)", "",
    "fun amb(a: IntArray, c: Boolean, b: IntArray): Int { val x = if (c) a else b; x[0] = 1; return a[0] + b[0] }", "",
    "fun aliasAmb(a: IntArray, n: Int, b: IntArray = a): Int = amb(a, n > 0, b)", "",
    "fun aliasBig(a: IntArray, n: Int, b: IntArray = a): Int { a[0] = big(n, 1); b[0] = 2; return a[0] }", "",
    "fun aliasSmall(a: IntArray, n: Int, b: IntArray = a): Int { a[0] = small(n, 1); b[0] = 2; return a[0] }", "",
]
# a marker method that itself holds a block past the bound: the loop is in the default argument's expression
k.append("fun heavy(n: Int, k: Int = run {")
klive("    ")
k.append("    s")
k.append("}): Int = n + k")
k += ["", "fun useHeavy(n: Int): Int = heavy(n)", "", "fun useHeavyDirect(n: Int): Int = heavy(n, 1)", ""]
open(out + "/Blk.kt", "w").write("\n".join(k))
