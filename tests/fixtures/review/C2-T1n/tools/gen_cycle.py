#!/usr/bin/env python3
"""gen_cycle.py <Class> <members> <params> <body> <size> <out.java>: a call cycle at the validation's bound, the shapes of
decision "C2-T1ze"'s family (the builder's generator of them is a file of its note; this is the set's own, so that the set
reads nothing outside the tree's code). Members m0 .. m<members-1>, each `static int m<i>(int p0, ..., int p<params-1>)`,
returning 0 when p0 <= 0, else calling the next member with p0 - 1 and the other parameters passed on, and a method
`caller` of the same signature that calls m0. The body:
  stmts  <size> statements `x = x + p<j>;` before the call, the result the call plus x (real code's form);
  chain  the result the call plus one expression of <size> additions over the parameters in turn;
  ring   the result the call plus 1, <size> unused.
Prints the methods' ids, one a line. A tool of run.sh, not a fixture."""
import sys
cls, m, a, body, size, out = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4], int(sys.argv[5]), sys.argv[6]
assert a >= 2 and body in ("stmts", "chain", "ring")
sig = ", ".join("int p%d" % j for j in range(a))
rest = ", ".join("p%d" % j for j in range(1, a))
w = ["public class %s {" % cls]
for i in range(m):
    nxt = "m%d(p0 - 1, %s)" % ((i + 1) % m, rest)
    w.append("    public static int m%d(%s) {" % (i, sig))
    w.append("        if (p0 <= 0) return 0;")
    if body == "stmts":
        w.append("        int x = p1;")
        for k in range(size):
            w.append("        x = x + p%d;" % (1 + k % (a - 1)))
        w.append("        return %s + x;" % nxt)
    elif body == "ring":
        w.append("        return %s + 1;" % nxt)
    else:
        w.append("        return %s + (%s);" % (nxt, " + ".join("p%d" % (1 + k % (a - 1)) for k in range(size + 1))))
    w.append("    }")
w.append("    public static int caller(%s) { return m0(%s); }" % (sig, ", ".join("p%d" % j for j in range(a))))
w.append("}")
open(out, "w").write("\n".join(w) + "\n")
d = "(" + "I" * a + ")I"
for i in range(m):
    print("%s#m%d%s" % (cls, i, d))
print("%s#caller%s" % (cls, d))
