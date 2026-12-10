#!/usr/bin/env python3
"""gen_tree.py <out.java> <mids> <leaves>: class Tree with `top`, which calls <mids> methods mid<j>, each of which calls
<leaves> leaf methods of its own (forty calls in a body is the size scope's real size). With 8 and 40 `top` reaches 329
methods, more than one part of 256, and the document has more than 256 theorems. Prints the ids."""
import sys
out, mids, leaves = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
w = ["public class Tree {"]
ids = []
for j in range(mids):
    for i in range(leaves):
        w.append(f"    static int l{j}_{i}(int x) {{ return x + {i}; }}")
        ids.append(f"Tree#l{j}_{i}(I)I")
    w.append(f"    static int mid{j}(int x) {{\n        int s = 0;")
    for i in range(leaves):
        w.append(f"        s += l{j}_{i}(x);")
    w.append("        return s;\n    }")
    ids.append(f"Tree#mid{j}(I)I")
w.append("    static int top(int x) {\n        int s = 0;")
for j in range(mids):
    w.append(f"        s += mid{j}(x);")
w.append("        return s;\n    }\n}")
ids.append("Tree#top(I)I")
open(out, "w").write("\n".join(w) + "\n")
print("\n".join(ids))
