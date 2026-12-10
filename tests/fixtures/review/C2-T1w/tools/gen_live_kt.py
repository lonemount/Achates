#!/usr/bin/env python3
# gen_live_kt.py <File> <L> <K> <out.kt>: gen_live.py's rw shape in Kotlin (top-level fun run in <File>Kt).
import sys
L, K, out = int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
w = ["fun run(n: Int): Int {"]
for j in range(L): w.append("    var v%d = %d" % (j, j))
w.append("    var acc = 0")
w.append("    var i = 0")
w.append("    while (i < n) {")
w.append("        acc += " + " xor ".join("v%d" % j for j in range(L)))
for j in range(L): w.append("        v%d += 1" % j)
for k in range(K):
    a, b = k % L, (k + 1) % L
    w.append("        if ((i and %d) == 0) v%d += v%d else v%d = v%d xor %d" % (1 << (k % 20), a, b, a, a, k + 3))
w.append("        i++")
w.append("    }")
w.append("    var s = acc")
for j in range(L): w.append("    s += v%d" % j)
w.append("    return s")
w.append("}")
open(out, "w").write("\n".join(w) + "\n")
