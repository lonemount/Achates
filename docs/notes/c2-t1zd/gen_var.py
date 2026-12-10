#!/usr/bin/env python3
# gen_var.py <kind> <size> <dir>: C2-T1zd's probe shapes beside review/C2-T1w's qloop (gen_end.py, read only).
#   floop   qloop's method and loop, but each of the <size> steps is `x = y + i;` (no chain through x)
#   split   qloop's loop with <size>/2 steps `x = x + y;`, the if/else, then the other <size>/2 steps (the join's function holds them)
#   sloop   qloop's loop and <size> steps with `x += 1;` for the if/else: one function, no join (C2-T1n's linear-loop.py shape)
#   cloop   qloop's shape with each of the <size> steps `x = y;` (the fewest tokens a step)
#   csloop  cloop's steps in sloop's one function (no if/else, no join)
#   pchain  qloop's <size> steps `x = x + y;` and its if/else, with no loop (a method of no block)
import sys
kind, size, out = sys.argv[1], int(sys.argv[2]), sys.argv[3]
cls = "E_%s_%d" % (kind, size)
w = ["public class %s {" % cls, "    public static int run(int n, int y, int[] t) {", "        int x = 1;", "        long z = 2L;"]
if kind == "floop":
    w.append("        for (int i = 0; i < n; i++) {")
    w += ["            x = y + i;"] * size
    w.append("            if ((i & 1) == 0) x += 1; else x -= 1;")
    w.append("        }")
elif kind == "split":
    w.append("        for (int i = 0; i < n; i++) {")
    w += ["            x = x + y;"] * (size // 2)
    w.append("            if ((i & 1) == 0) x += 1; else x -= 1;")
    w += ["            x = x + y;"] * (size - size // 2)
    w.append("        }")
elif kind == "sloop":
    w.append("        for (int i = 0; i < n; i++) {")
    w += ["            x = x + y;"] * size
    w.append("            x += 1;")
    w.append("        }")
elif kind == "cloop":
    w.append("        for (int i = 0; i < n; i++) {")
    w += ["            x = y;"] * size
    w.append("            if ((i & 1) == 0) x += 1; else x -= 1;")
    w.append("        }")
elif kind == "csloop":
    w.append("        for (int i = 0; i < n; i++) {")
    w += ["            x = y;"] * size
    w.append("            x += 1;")
    w.append("        }")
elif kind == "pchain":
    w += ["        x = x + y;"] * size
    w.append("        if ((n & 1) == 0) x += 1; else x -= 1;")
else:
    sys.exit("gen_var: no kind " + kind)
w += ["        return x + (int) z;", "    }", "}"]
open("%s/%s.java" % (out, cls), "w").write("\n".join(w) + "\n")
print("%s#run(II[I)I" % cls)
