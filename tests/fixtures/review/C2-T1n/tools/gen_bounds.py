#!/usr/bin/env python3
"""gen_bounds.py <out.ir.json> methods <n> | classes <n>: a document at one of the validation's document bounds, at its
cheapest shape. `methods <n>`: n methods rv.B#m<i>(I)I, each `return x + 1` (n theorems). `classes <n>`: the method
rv.B#one(I)I and n final classes rv.K<i>, each with one int field and the superclass java.lang.Object, each read by a method
rv.B#r<j>(...)I of eight such parameters (n class records and java.lang.Object: n + 1 class-side names)."""
import json, sys
out, what, n = sys.argv[1], sys.argv[2], int(sys.argv[3])
def ld(x): return {"k": "load", "place": {"k": "local", "name": x}}
def c(t, v): return {"k": "const", "type": t, "value": str(v)}
def bi(op, a, b): return {"k": "binop", "op": op, "left": a, "right": b}
def ret(e): return {"k": "return", "value": e}
def P(x, t): return {"name": x, "type": t, "nullable": False, "unsigned": False}
def R(t): return {"type": t, "nullable": False, "unsigned": False}
def m(name, params, body): return {"id": f"rv.B#{name}", "compiler": "javac", "params": params, "ret": R("I"), "locals": [], "body": body}
doc = {"schema": "achates-ir/0.1"}
if what == "methods":
    ms = [m(f"m{i}(I)I", [P("x", "I")], [ret(bi("iadd", ld("x"), c("I", 1)))]) for i in range(n)]
else:
    ms = [m("one(I)I", [P("x", "I")], [ret(bi("iadd", ld("x"), c("I", 1)))])]
    names = [f"rv.K{i}" for i in range(n)]
    for j in range(0, n, 8):
        group = names[j:j + 8]
        d = "".join("L" + g.replace(".", "/") + ";" for g in group)
        ms.append(m(f"r{j // 8}({d})I", [P(f"p{k}", "L" + g.replace(".", "/") + ";") for k, g in enumerate(group)], [ret(c("I", 0))]))
    doc["classes"] = sorted(({"name": g, "kind": "final", "super": "java.lang.Object",
                              "fields": [{"name": "v", "type": "I", "final": True, "nullable": False, "unsigned": False}]} for g in names),
                            key=lambda x: x["name"].encode())
ms.sort(key=lambda x: x["id"].encode())
doc["methods"] = ms
open(out, "w").write(json.dumps(doc) + "\n")
