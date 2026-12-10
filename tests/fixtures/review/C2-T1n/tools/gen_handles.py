#!/usr/bin/env python3
"""gen_handles.py <out.ir.json> <class of the second t> [<k>]: a document of four methods (finding F1 of round 1). A marker
helper rv.M#h$default (a kotlinc default-argument helper, `kind: "marker"`) calls rv.M#t(I)I (`return x + <k>`, k 1 unless
given); rv.M#use(I)I calls the helper; and a second method t(I)I (`return x + 2`) is in the class named by the argument.
With the class `callee:rv.M` (a class name of docs/ir-spec.md 2.2: the rule excludes `. ; [ / # ( ) < > " \\`, not `:`) the id
of the second t is `callee:rv.M#t(I)I`, the string `TvEmitter` writes after `active:` for the callee scope of rv.M#t(I)I. With
`calleeXrv.M` it is the plain twin. A tool of run.sh, not a fixture."""
import json, sys
out, other = sys.argv[1], sys.argv[2]
k = int(sys.argv[3]) if len(sys.argv) > 3 else 1
def ld(n): return {"k": "load", "place": {"k": "local", "name": n}}
def c(t, v): return {"k": "const", "type": t, "value": str(v)}
def bi(op, a, b): return {"k": "binop", "op": op, "left": a, "right": b}
def asg(x, e): return {"k": "assign", "local": x, "value": e}
def ret(e): return {"k": "return", "value": e}
def call(target, *args): return {"k": "call", "target": target, "args": list(args)}
def P(n, t): return {"name": n, "type": t, "nullable": False, "unsigned": False}
def MARK(): return {"name": "marker", "type": "Ljava/lang/Object;", "nullable": False, "unsigned": False, "kind": "marker"}
def R(t): return {"type": t, "nullable": False, "unsigned": False}
def m(cls, name, params, rt, body, locs):
    return {"id": f"{cls}#{name}", "compiler": "kotlinc", "params": params, "ret": R(rt),
            "locals": [{"name": n, "type": t} for n, t in locs], "body": body}
T, H = "rv.M#t(I)I", "rv.M#h$default(ILjava/lang/Object;)I"
ms = [m("rv.M", "t(I)I", [P("x", "I")], "I", [ret(bi("iadd", ld("x"), c("I", k)))], []),
      m("rv.M", "h$default(ILjava/lang/Object;)I", [P("x", "I"), MARK()], "I",
        [asg("r", call(T, ld("x"))), ret(bi("iadd", ld("r"), c("I", 1)))], [("r", "I")]),
      m("rv.M", "use(I)I", [P("x", "I")], "I", [asg("r", call(H, ld("x"))), ret(ld("r"))], [("r", "I")]),
      m(other, "t(I)I", [P("x", "I")], "I", [ret(bi("iadd", ld("x"), c("I", 2)))], [])]
ms.sort(key=lambda x: x["id"].encode())
open(out, "w").write(json.dumps({"schema": "achates-ir/0.1", "methods": ms}, indent=1) + "\n")
