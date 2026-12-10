# gen.py <out-dir> <methods> [<statements>]: four classes p.A0..p.A3 of small static methods, <methods> in all,
# each `return x + k` (or <statements> assignments `x = x * a + b;` then `return x`), and entries.args naming
# each one (picocli's @file, quoted for the '#'; no <init>), for a document of exactly <methods> records.
import os, sys
out, n = sys.argv[1], int(sys.argv[2])
stmts = int(sys.argv[3]) if len(sys.argv) > 3 else 0
os.makedirs(os.path.join(out, "src", "p"), exist_ok=True)
per = [n // 4 + (1 if i < n % 4 else 0) for i in range(4)]
entries = []
for c, k in enumerate(per):
    body = []
    for m in range(k):
        if stmts:
            lines = "".join(f" x = x * {3 + j} + {m + j};" for j in range(stmts))
            body.append(f"    static int m{m}(int x) {{{lines} return x; }}")
        else:
            body.append(f"    static int m{m}(int x) {{ return x + {m}; }}")
        entries.append(f"\"--entry=p.A{c}#m{m}(I)I\"")
    with open(os.path.join(out, "src", "p", f"A{c}.java"), "w") as f:
        f.write(f"package p;\n\nfinal class A{c} {{\n" + "\n".join(body) + "\n}\n")
with open(os.path.join(out, "entries.args"), "w") as f:
    f.write("\n".join(entries) + "\n")
print(per, len(entries))
