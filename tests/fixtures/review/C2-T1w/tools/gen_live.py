#!/usr/bin/env python3
# gen_live.py <Class> <L> <K> <out.java> [r|w|rw][n] (r: one statement reads all; w: each written; n: none read after the loop; x: three statements an arm): a loop over L live int locals with K if/else statements (each makes a join).
import sys
cls, L, K, out = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
w = []
w.append("public class %s {" % cls)
w.append("    public static int run(int n) {")
for j in range(L):
    w.append("        int v%d = %d;" % (j, j))
mode = sys.argv[5] if len(sys.argv) > 5 else ""
w.append("        int acc = 0;")
w.append("        for (int i = 0; i < n; i++) {")
if "r" in mode:
    w.append("            acc += " + " ^ ".join("v%d" % j for j in range(L)) + ";")
if "w" in mode:
    for j in range(L):
        w.append("            v%d += 1;" % j)
for k in range(K):
    a, b = k % L, (k + 1) % L
    if "x" in mode:
        c = (k + 2) % L
        w.append("            if ((i & %d) == 0) { v%d += v%d; v%d -= v%d; v%d ^= v%d; } else { v%d ^= %d; v%d += v%d; v%d -= %d; }"
                 % (1 << (k % 20), a, b, b, c, c, a, a, k + 3, b, a, c, k + 1))
    else:
        w.append("            if ((i & %d) == 0) v%d += v%d; else v%d ^= %d;" % (1 << (k % 20), a, b, a, k + 3))
w.append("        }")
w.append("        int s = acc;")
for j in range(L if "n" not in mode else 0):
    w.append("        s += v%d;" % j)
w.append("        return s;")
w.append("    }")
w.append("}")
open(out, "w").write("\n".join(w) + "\n")
