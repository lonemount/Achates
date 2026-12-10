#!/usr/bin/env python3
"""Writes the hand-written IR documents of this review (ir/*.json): shapes that javac does not produce. They are read
by Spec2 (validated), emitted by the trusted emitter, built and run against Spec2's interpreter (tools/Emit.java, mode ir)."""
import json, sys, os

def const(v, t="I"): return {"k": "const", "type": t, "value": str(v)}
def load(n): return {"k": "load", "place": {"k": "local", "name": n}}
def bin(op, l, r): return {"k": "binop", "op": op, "left": l, "right": r}
def cmp(op, l, r): return {"k": "cmp", "op": op, "left": l, "right": r}
def assign(n, v): return {"k": "assign", "local": n, "value": v}
def check(d): return {"k": "check.divisor", "divisor": d}
def ret(v): return {"k": "return", "value": v}
def call(target, *args): return {"k": "call", "target": target, "args": list(args)}
def callv(target, *args): return {"k": "call", "target": target, "args": list(args)}
def iff(c, t, e=None): return {"k": "if", "cond": c, "then": t, "else": e or []}
def sw(sel, cases, dflt): return {"k": "switch", "selector": sel, "cases": [{"keys": [str(k) for k in ks], "body": b} for ks, b in cases], "default": dflt}
def loop(i, body): return {"k": "loop", "id": i, "body": body}
def block(i, body): return {"k": "block", "id": i, "body": body}
def brk(t): return {"k": "break", "target": t}
def cont(t): return {"k": "continue", "target": t}
def outlined(n): return {"k": "outlined", "outline": n}
def param(n, t="I"): return {"name": n, "type": t, "nullable": False, "unsigned": False}
def local(n, t="I"): return {"name": n, "type": t}
def method(id, params, ret, locals, body, outlines=None):
    m = {"id": id, "compiler": "javac", "params": params, "ret": {"type": ret, "nullable": False, "unsigned": False}, "locals": locals, "body": body}
    if outlines:
        m["outlines"] = [{"id": i, "body": b} for i, b in enumerate(outlines)]
    return m
def doc(*methods):
    return {"schema": "achates-ir/0.1", "methods": sorted(methods, key=lambda m: m["id"].encode())}

out = sys.argv[1]
os.makedirs(out, exist_ok=True)
def write(name, d):
    with open(os.path.join(out, name + ".json"), "w") as f:
        json.dump(d, f, indent=1)
    print("wrote", name)

# 1. Loops that nothing leaves: an empty body, a body that only continues; given the return as their one exit.
write("Spin", doc(
    method("q.S#spin(I)I", [param("n")], "I", [],
        [iff(cmp("icmpeq", load("n"), const(0)), [ret(const(1))]), loop(0, [])]),
    method("q.S#spinCont(I)I", [param("n")], "I", [local("i")],
        [assign("i", const(0)), iff(cmp("icmplt", load("n"), const(0)), [ret(load("i"))]),
         loop(0, [assign("i", bin("iadd", load("i"), const(1))), iff(cmp("icmpgt", load("i"), load("n")), [ret(load("i"))]), cont(0)])]),
    # an outline that ends in a loop nothing leaves (the mutant f-completes-loop): only the return leaves the outline
    method("q.S#outSpin(I)I", [param("n")], "I", [local("i")],
        [assign("i", load("n")), outlined(0)],
        outlines=[[iff(cmp("icmpgt", load("i"), const(3)), [ret(bin("imul", load("i"), const(2)))]),
                   loop(0, [assign("i", bin("iadd", load("i"), const(1))), iff(cmp("icmpgt", load("i"), const(3)), [ret(load("i"))])])]]),
    # a zero-parameter method with a loop that ends, next to one with a loop that does not: both take (), the package starts
    method("q.S#ten()I", [], "I", [local("i"), local("s")],
        [assign("i", const(0)), assign("s", const(0)),
         loop(0, [iff(cmp("icmpge", load("i"), const(10)), [brk(0)]), assign("s", bin("iadd", load("s"), load("i"))), assign("i", bin("iadd", load("i"), const(1)))]),
         ret(load("s"))]),
    method("q.S#forever()I", [], "I", [], [loop(0, [])]),
    # a zero-parameter method with an outlined block only: takes ()
    method("q.S#viaOutline()I", [], "I", [local("x")], [assign("x", const(5)), outlined(0)],
        outlines=[[check(load("x")), ret(bin("idiv", const(100), load("x")))]]),
))

# 2. Outlines inside loops inside outlines, with continue and break of outer loops and a return, from every depth.
inner = [  # outline 1: inside loop 1 (inside outline 0, inside loop 0)
    assign("w", bin("iadd", load("w"), load("j"))),
    check(const(7)),
    iff(cmp("icmpeq", bin("irem", load("w"), const(7)), const(0)), [cont(0)]),
    check(const(5)),
    iff(cmp("icmpeq", bin("irem", load("w"), const(5)), const(0)), [brk(0)]),
    check(const(3)),
    iff(cmp("icmpeq", bin("irem", load("w"), const(3)), const(0)), [cont(1)]),
    iff(cmp("icmpgt", load("w"), const(60)), [ret(bin("iadd", load("w"), const(1000)))]),
    assign("u", bin("iadd", load("u"), const(1))),
]
outer_outline = [  # outline 0: inside loop 0
    assign("j", const(0)),
    loop(1, [
        iff(cmp("icmpge", load("j"), load("m")), [brk(1)]),
        outlined(1),
        assign("j", bin("iadd", load("j"), const(1))),
    ]),
    assign("w", bin("iadd", load("w"), const(100))),
]
write("Outlines", doc(
    method("q.O#nest(II)I", [param("n"), param("m")], "I", [local("w"), local("u"), local("i"), local("j")],
        [assign("w", const(0)), assign("u", const(0)), assign("i", const(0)),
         loop(0, [iff(cmp("icmpge", load("i"), load("n")), [brk(0)]), outlined(0), assign("i", bin("iadd", load("i"), load("u")))]),
         ret(bin("iadd", bin("imul", load("w"), const(10)), load("u")))],
        outlines=[outer_outline, inner]),
    # a block whose break is inside an outline inside a loop inside the block
    method("q.O#blockBreak(I)I", [param("n")], "I", [local("r"), local("i")],
        [assign("r", const(0)), assign("i", const(0)),
         block(0, [loop(1, [iff(cmp("icmpge", load("i"), load("n")), [brk(1)]), outlined(0), assign("i", bin("iadd", load("i"), const(1)))]),
                   assign("r", bin("iadd", load("r"), const(1)))]),
         ret(bin("iadd", bin("imul", load("r"), const(100)), load("i")))],
        outlines=[[assign("r", bin("iadd", load("r"), load("i"))), iff(cmp("icmpgt", load("r"), const(10)), [brk(0)])]]),
))

# 3. Tuples with long and boolean parts: dummies of each type, a boolean return inside a loop, a long written at one exit.
write("Tuples", doc(
    method("q.T#mix(JI)Z", [param("a", "J"), param("n")], "Z", [local("acc", "J"), local("i"), local("flag")],
        [assign("acc", load("a")), assign("i", const(0)), assign("flag", const(0)),
         loop(0, [
             iff(cmp("icmpge", load("i"), load("n")), [brk(0)]),
             assign("acc", bin("ladd", bin("lmul", load("acc"), const(3, "J")), {"k": "conv", "op": "i2l", "arg": load("i")})),
             iff(cmp("icmpgt", bin("lcmp", load("acc"), const(1000, "J")), const(0)), [ret({"k": "conv", "op": "toBool", "arg": const(1)})]),
             iff(cmp("icmplt", bin("lcmp", load("acc"), const(-1000, "J")), const(0)), [assign("flag", const(1)), brk(0)]),
             assign("i", bin("iadd", load("i"), const(1)))]),
         check(const(2, "J")),
         ret({"k": "conv", "op": "toBool", "arg": bin("iand", bin("ixor", {"k": "conv", "op": "l2i", "arg": bin("lrem", load("acc"), const(2, "J"))}, load("flag")), const(1))})]),
    # the loop writes x on the path to exit 1 only and y on the path to exit 2 only; both are read after both exits
    method("q.T#which(II)I", [param("n"), param("m")], "I", [local("i"), local("x"), local("y")],
        [assign("i", const(0)), assign("x", const(1)), assign("y", const(2)),
         block(0, [loop(1, [
             iff(cmp("icmpge", load("i"), load("n")), [brk(1)]),
             iff(cmp("icmpeq", load("i"), load("m")), [assign("x", bin("imul", load("i"), const(10))), brk(0)]),
             iff(cmp("icmpeq", load("i"), bin("iadd", load("m"), const(1))), [assign("y", bin("imul", load("i"), const(100))), brk(1)]),
             assign("i", bin("iadd", load("i"), const(1)))]),
           assign("x", bin("iadd", load("x"), const(5)))]),
         ret(bin("iadd", load("x"), load("y")))]),
))

# 4. A continue of an outer loop from an outlined block inside an inner loop, where the variable only the outer head reads is written in the outline.
write("ContOuter", doc(
    method("q.C#f(II)I", [param("n"), param("m")], "I", [local("s"), local("k"), local("i"), local("j")],
        [assign("s", const(0)), assign("k", const(1)), assign("i", const(0)),
         loop(0, [
             iff(cmp("icmpge", load("i"), load("n")), [brk(0)]),
             assign("k", const(1)), assign("j", const(0)),
             loop(1, [
                 iff(cmp("icmpge", load("j"), load("m")), [brk(1)]),
                 outlined(0),
                 assign("s", bin("iadd", load("s"), load("j"))),
                 assign("j", bin("iadd", load("j"), const(1)))]),
             assign("s", bin("iadd", load("s"), const(100))),
             assign("i", bin("iadd", load("i"), load("k")))]),
         ret(load("s"))],
        outlines=[[assign("k", bin("iadd", load("k"), const(1))), check(const(3)),
                   iff(cmp("icmpeq", bin("irem", bin("iadd", load("i"), load("j")), const(3)), const(0)), [cont(0)])]]),
))

# 5. Odd but valid shapes: empty arms and bodies, a switch with only a default and one with many keys on one case, a loop
# whose first statement is its own break, a continue as the last statement of a body, a return through a block in a loop,
# two levels of blocks broken from the inner one, a zero-parameter method in a cycle that is never taken.
write("Odd", doc(
    method("q.D#empties(II)I", [param("a"), param("b")], "I", [local("r")],
        [assign("r", const(0)),
         check(load("b")),
         iff(cmp("icmpgt", bin("idiv", load("a"), load("b")), const(2)), [], []),
         block(0, []),
         sw(load("a"), [], [assign("r", bin("iadd", load("r"), const(1)))]),
         check(const(7)),
         sw(bin("irem", load("a"), const(7)), [([-6, -5, -4, 0, 1, 2, 3], [assign("r", bin("iadd", load("r"), const(10)))]), ([4, 5, 6], [])], []),
         loop(1, [brk(1)]),
         loop(2, [assign("r", bin("iadd", load("r"), const(3))), iff(cmp("icmpgt", load("r"), load("b")), [brk(2)]), cont(2)]),
         block(3, [block(4, [iff(cmp("icmplt", load("a"), const(0)), [brk(3)]), iff(cmp("icmpgt", load("a"), const(5)), [brk(4)]), assign("r", bin("iadd", load("r"), const(100)))]),
                   assign("r", bin("iadd", load("r"), const(1000)))]),
         ret(load("r"))]),
    method("q.D#retInBlock(I)I", [param("n")], "I", [local("i"), local("s")],
        [assign("i", const(0)), assign("s", const(0)),
         loop(0, [iff(cmp("icmpge", load("i"), load("n")), [brk(0)]),
                  block(1, [iff(cmp("icmpeq", load("i"), const(3)), [ret(bin("iadd", load("s"), const(7)))]),
                            iff(cmp("icmpeq", load("i"), const(5)), [brk(1)]),
                            assign("s", bin("iadd", load("s"), load("i")))]),
                  assign("i", bin("iadd", load("i"), const(1)))]),
         ret(load("s"))]),
    # a loop that takes nothing and a join inside it that takes nothing: both functions of the cycle take ()
    method("q.D#unitJoin(I)I", [param("n")], "I", [local("t")],
        [iff(cmp("icmplt", load("n"), const(0)), [ret(const(-1))]),
         loop(0, [assign("t", {"k": "call", "target": "q.D#zc0(I)I", "args": [const(3)]}),
                  iff(cmp("icmpgt", load("t"), const(5)), [call("q.D#zc0(I)I", const(1))], [call("q.D#zc0(I)I", const(2))]),
                  assign("t", {"k": "call", "target": "q.D#zc0(I)I", "args": [const(60)]}),
                  iff(cmp("icmpgt", load("t"), const(100)), [ret(load("t"))])])]),
    method("q.D#zc()I", [], "I", [local("t")], [assign("t", {"k": "call", "target": "q.D#zc0(I)I", "args": [const(2)]}), ret(load("t"))]),
    method("q.D#zc0(I)I", [param("n")], "I", [local("t")],
        [iff(cmp("icmpgt", load("n"), const(100)), [assign("t", {"k": "call", "target": "q.D#zc()I", "args": []}), ret(load("t"))]),
         ret(bin("imul", load("n"), const(2)))]),
))
