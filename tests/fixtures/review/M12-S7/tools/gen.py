#!/usr/bin/env python3
"""Writes Rv.ir.json: one IR document (achates-ir/0.1, assembler) aimed at what M12-S7 changed in the proof walks
(lean/AchatesProof/Tv/Walk.lean and ReferenceWalk.lean): after eight local updates the walk generalizes the environment under
its `Sim` witness, and goes on with locals it no longer sees as a list. Each shape puts a construct on the far side of that
step, or the step itself at an edge, as `rv.Ctl#...` (the control: its theorem must close) and `rv.Plant#...` (the same
method; ../run.sh changes the constant 777 of its model to 778, behind the step, and its theorem must fail).
Usage: gen.py [--gate] <out.ir.json>: --gate writes the subset GATE."""
import json
import sys


def ld(n): return {"k": "load", "place": {"k": "local", "name": n}}
def c(t, v): return {"k": "const", "type": t, "value": str(v)}
def bi(op, a, b): return {"k": "binop", "op": op, "left": a, "right": b}
def asg(x, e): return {"k": "assign", "local": x, "value": e}
def ret(e): return {"k": "return", "value": e}
def loop(i, b): return {"k": "loop", "id": i, "body": b}
def blk(i, b): return {"k": "block", "id": i, "body": b}
def brk(i): return {"k": "break", "target": i}
def cont(i): return {"k": "continue", "target": i}
def outl(n): return {"k": "outlined", "outline": n}
def cmp(op, a, b): return {"k": "cmp", "op": op, "left": a, "right": b}
def ite(op, a, b, t, e): return {"k": "if", "cond": cmp(op, a, b), "then": t, "else": e}
def sw(sel, cases, dflt): return {"k": "switch", "selector": sel, "cases": [{"keys": [str(k) for k in ks], "body": b} for ks, b in cases], "default": dflt}
def throw(cls="java.lang.IllegalArgumentException"): return {"k": "throw", "class": cls}
def elem(a, i): return {"k": "elem", "array": {"k": "local", "name": a}, "index": i}
def ldp(p): return {"k": "load", "place": p}
def store(p, v): return {"k": "store", "place": p, "value": v}
def newarr(t, n): return {"k": "newarray", "type": t, "length": n}
def field(b, cls, n): return {"k": "field", "base": {"k": "local", "name": b}, "class": cls, "name": n}
def nn(a): return {"k": "check.nonnull", "place": {"k": "local", "name": a}}
def ci(a, i): return {"k": "check.index", "array": {"k": "local", "name": a}, "index": i}
def cns(n): return {"k": "check.newsize", "length": n}
def cdiv(e): return {"k": "check.divisor", "divisor": e}
def asgc(x, target, *args): return asg(x, {"k": "call", "target": target, "args": list(args)})
def P(n, t): return {"name": n, "type": t, "nullable": False, "unsigned": False}
def R(t): return {"type": t, "nullable": False, "unsigned": False}
def inc(x): return asg(x, bi("iadd", ld(x), c("I", 1)))
def guard(i, bound, label): return ite("icmpge", ld(i), bound, [brk(label)], [])


def fresh(n, first="p0", t="I"):
    """n assignments, each of a new local x1..xn: x_i = x_(i-1) * 31 + p1 (x_0 is `first`); the last adds the constant 777."""
    mul, add = ("imul", "iadd") if t == "I" else ("lmul", "ladd")
    out = []
    for i in range(1, n + 1):
        prev = ld(first if i == 1 else f"x{i - 1}")
        out.append(asg(f"x{i}", bi(add, bi(mul, prev, c(t, 31)), c(t, 777) if i == n else ld("p1"))))
    return out


def xs(n, t="I"): return [(f"x{i}", t) for i in range(1, n + 1)]


def again(n):
    """n assignments over two locals that are bound already: a = a * 31 + b; b = b ^ a; ... the last adds 777."""
    out = []
    for i in range(n):
        if i == n - 1: out.append(asg("a", bi("iadd", ld("a"), c("I", 777))))
        elif i % 2 == 0: out.append(asg("a", bi("iadd", bi("imul", ld("a"), c("I", 31)), ld("b"))))
        else: out.append(asg("b", bi("ixor", ld("b"), ld("a"))))
    return out


I2 = [P("p0", "I"), P("p1", "I")]
J2 = [P("p0", "J"), P("p1", "J")]
A2 = [P("a", "[I"), P("p0", "I"), P("p1", "I")]
SHAPES = []
# the step's own edges: 7, 8, 9 and 10 new locals, and its second turn (17 to 19); every local is read at the end
for n in (7, 8, 9, 10, 17, 18, 19):
    SHAPES.append((f"fresh{n}", "(II)I", I2, "I", xs(n),
                   fresh(n) + [ret(bi("iadd", bi("ixor", ld("x1"), ld(f"x{n // 2}")), ld(f"x{n}")))]))
# the same over two locals assigned again and again (the walk's replaced-name path)
for n in (8, 9, 10, 18):
    SHAPES.append((f"again{n}", "(II)I", I2, "I", [("a", "I"), ("b", "I")],
                   [asg("a", ld("p0")), asg("b", ld("p1"))] + again(n) + [ret(bi("iadd", ld("a"), ld("b")))]))
SHAPES += [
    # long values through the step
    ("freshJ", "(JJ)J", J2, "J", xs(10, "J"), fresh(10, t="J") + [ret(bi("ladd", ld("x10"), ld("x3")))]),
    # behind the step: a switch whose arms assign, read after it
    ("thenSwitch", "(II)I", I2, "I", xs(10) + [("s", "I")],
     fresh(10) + [sw(bi("iand", ld("x10"), c("I", 3)), [([0], [asg("s", ld("x1"))]), ([1, 2], [asg("s", ld("x9"))])], [asg("s", ld("p1"))]),
                  ret(bi("iadd", ld("s"), ld("x10")))]),
    # behind the step: a checked division by a parameter and by a local of the far side
    ("thenDiv", "(II)I", I2, "I", xs(10) + [("q", "I")],
     fresh(10) + [cdiv(ld("p1")), asg("q", bi("idiv", ld("x10"), ld("p1"))), cdiv(ld("x2")), ret(bi("irem", ld("q"), ld("x2")))]),
    # behind the step: a throw on one arm
    ("thenThrow", "(II)I", I2, "I", xs(10),
     fresh(10) + [ite("icmplt", ld("x10"), ld("x1"), [throw()], []), ret(ld("x10"))]),
    # behind the step: a loop that reads locals of the far side in every pass and assigns two of its own
    ("thenLoop", "(II)I", I2, "I", xs(10) + [("s", "I"), ("i", "I")],
     fresh(10) + [asg("s", c("I", 0)), asg("i", c("I", 0)),
                  loop(0, [guard("i", bi("iand", ld("p1"), c("I", 15)), 0), asg("s", bi("iadd", bi("imul", ld("s"), ld("x3")), ld("x10"))), inc("i")]),
                  ret(bi("iadd", ld("s"), ld("x7")))]),
    # the step inside a loop's body: ten assignments per pass, a continue and a break behind them
    ("loopBody", "(II)I", I2, "I", [("s", "I"), ("i", "I")] + xs(10),
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", bi("iand", ld("p1"), c("I", 15)), 0), inc("i")] + fresh(10, first="i")
           + [ite("icmpeq", bi("iand", ld("x10"), c("I", 1)), c("I", 0), [cont(0)], []),
              asg("s", bi("iadd", ld("s"), ld("x10"))), ite("icmpgt", ld("s"), ld("p0"), [brk(0)], [])]),
      ret(ld("s"))]),
    # two loops with the step between them and a break of the outer block from the inner loop
    ("nestedStep", "(II)I", I2, "I", [("s", "I"), ("i", "I")] + xs(10) + [("j", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      blk(0, [loop(1, [guard("i", bi("iand", ld("p0"), c("I", 7)), 1), inc("i")] + fresh(10, first="i") + [
          asg("j", c("I", 0)),
          loop(2, [guard("j", ld("i"), 2), ite("icmpgt", ld("s"), ld("p1"), [brk(0)], []),
                   asg("s", bi("iadd", ld("s"), ld("x10"))), inc("j")])])]),
      ret(ld("s"))]),
    # one arm takes the step, the other assigns once; the join reads both arms' local
    ("joinOneArm", "(II)I", I2, "I", xs(10) + [("y", "I")],
     [ite("icmpgt", ld("p0"), c("I", 0), fresh(10) + [asg("y", ld("x10"))], [asg("y", ld("p1"))]),
      ret(bi("iadd", ld("y"), ld("p0")))]),
    # both arms take the step, with different locals behind it
    ("joinBoth", "(II)I", I2, "I", xs(10) + [("y", "I")],
     [ite("icmpgt", ld("p0"), c("I", 0), fresh(10) + [asg("y", ld("x10"))], fresh(9, first="p1") + [asg("y", bi("iadd", ld("x9"), c("I", 777)))]),
      ret(bi("iadd", ld("y"), ld("p0")))]),
    # an outline that takes the step, run from a loop's body, its last local read behind it
    ("outlineStep", "(II)I", I2, "I", [("s", "I"), ("i", "I")] + xs(10),
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", bi("iand", ld("p1"), c("I", 7)), 0), outl(0), asg("s", bi("iadd", ld("s"), ld("x10"))), inc("i")]),
      ret(ld("s"))],
     [fresh(10, first="i")]),
    # a callee, and the step made of calls: ten results bound one after another, then one more behind the step
    ("callee", "(I)I", [P("p0", "I")], "I", [], [ret(bi("iadd", bi("imul", ld("p0"), c("I", 31)), c("I", 777)))]),
    ("calls", "(II)I", I2, "I", xs(11),
     [asgc("x1", "#callee(I)I", ld("p0"))] + [asgc(f"x{i}", "#callee(I)I", bi("iadd", ld(f"x{i - 1}"), ld("p1"))) for i in range(2, 12)]
     + [ret(bi("iadd", ld("x11"), ld("x5")))]),
    # assignments, then a call, then assignments, then a call: the call's result is bound on the far side each time
    ("callBehind", "(II)I", I2, "I", xs(10) + [("r", "I"), ("t", "I")],
     fresh(10) + [asgc("r", "#callee(I)I", ld("x10")), asg("t", bi("iadd", ld("r"), ld("x4"))), asgc("r", "#callee(I)I", ld("t")),
                  ret(bi("iadd", ld("r"), ld("x10")))]),
    # behind the step: a store into an array parameter, a read of another element, and the array's elements kept
    ("arrBehind", "([III)I", A2, "I", xs(10) + [("v", "I")],
     fresh(10) + [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), ld("x10")), nn("a"), ci("a", c("I", 1)),
                  asg("v", ldp(elem("a", c("I", 1)))), ret(bi("iadd", ld("v"), ld("x10")))]),
    # a read before the step and a store behind it, the read value still the entry's
    ("arrAcross", "([III)I", A2, "I", [("v", "I")] + xs(10) + [("w", "I")],
     [nn("a"), ci("a", c("I", 0)), asg("v", ldp(elem("a", c("I", 0))))] + fresh(10, first="v")
     + [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), ld("x10")), nn("a"), ci("a", c("I", 0)), asg("w", ldp(elem("a", c("I", 0)))),
        ret(bi("iadd", ld("w"), ld("v")))]),
    # a row of a two-dimensional parameter taken before the step and written behind it
    ("rowAcross", "([[III)I", [P("a", "[[I"), P("p0", "I"), P("p1", "I")], "I", [("r", "[I")] + xs(10) + [("v", "I")],
     [nn("a"), ci("a", c("I", 0)), asg("r", ldp(elem("a", c("I", 0))))] + fresh(10)
     + [nn("r"), ci("r", c("I", 0)), store(elem("r", c("I", 0)), ld("x10")), nn("r"), ci("r", c("I", 0)), asg("v", ldp(elem("r", c("I", 0)))),
        ret(ld("v"))]),
    # a new array behind the step, filled by a loop that reads the far side
    ("newBehind", "(II)I", I2, "I", xs(10) + [("b", "[I"), ("i", "I"), ("v", "I")],
     fresh(10) + [cns(c("I", 4)), asg("b", newarr("[I", c("I", 4))), asg("i", c("I", 0)),
                  loop(0, [guard("i", c("I", 4), 0), nn("b"), ci("b", ld("i")), store(elem("b", ld("i")), bi("iadd", ld("x10"), ld("i"))), inc("i")]),
                  nn("b"), ci("b", c("I", 3)), asg("v", ldp(elem("b", c("I", 3)))), ret(ld("v"))]),
    # a loop with the step and a store in every pass
    ("loopStore", "([III)I", A2, "I", [("i", "I")] + xs(10),
     [asg("i", c("I", 0)),
      loop(0, [guard("i", bi("iand", ld("p1"), c("I", 3)), 0)] + fresh(10, first="i")
           + [nn("a"), ci("a", ld("i")), store(elem("a", ld("i")), ld("x10")), inc("i")]),
      ret(ld("i"))]),
    # a callee that writes its array parameter, called behind the step; the caller reads the written element behind the call
    ("fill", "([II)I", [P("a", "[I"), P("p0", "I")], "I", [], [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), bi("iadd", ld("p0"), c("I", 777))), ret(ld("p0"))]),
    ("writeBehind", "([III)I", A2, "I", xs(10) + [("r", "I"), ("v", "I")],
     fresh(10) + [asgc("r", "#fill([II)I", ld("a"), ld("x10")), nn("a"), ci("a", c("I", 0)), asg("v", ldp(elem("a", c("I", 0)))),
                  ret(bi("iadd", ld("v"), ld("r")))]),
    # a field read before the step and another field of the same object written behind it and read again
    ("fieldAcross", "(Lrv/Box;II)I", [P("b", "Lrv/Box;"), P("p0", "I"), P("p1", "I")], "I", [("v", "I")] + xs(10) + [("w", "I")],
     [nn("b"), asg("v", ldp(field("b", "rv.Box", "x")))] + fresh(10, first="v")
     + [nn("b"), store(field("b", "rv.Box", "y"), ld("x10")), nn("b"), asg("w", ldp(field("b", "rv.Box", "y"))), ret(bi("iadd", ld("w"), ld("v")))]),
]
GATE = {"fresh8", "fresh9", "again9", "thenLoop", "joinOneArm", "callee", "calls", "arrAcross"}


def method(cls, name, sig, params, ret_ty, locals_, body, outlines=()):
    def own(x): return x.replace("rv.Box", f"rv.{cls}Box").replace("Lrv/Box;", f"Lrv/{cls}Box;")   # each twin has its class
    def fix(v):
        if isinstance(v, dict):
            return {k: (f"rv.{cls}{x}" if k == "target" and isinstance(x, str) and x.startswith("#")
                        else own(x) if k in ("class", "type") and isinstance(x, str) else fix(x)) for k, x in v.items()}
        if isinstance(v, list):
            return [fix(x) for x in v]
        return v
    m = {"id": f"rv.{cls}#{name}{own(sig)}", "compiler": "assembler", "params": fix(params), "ret": R(ret_ty),
         "locals": [{"name": n, "type": t} for n, t in locals_], "body": fix(body)}
    if outlines:
        m["outlines"] = [{"id": i, "body": fix(b)} for i, b in enumerate(outlines)]
    return m


def main():
    gate = sys.argv[1] == "--gate"
    methods = [method(cls, *shape) for cls in ("Ctl", "Plant") for shape in SHAPES if not gate or shape[0] in GATE]
    methods.sort(key=lambda m: m["id"])
    doc = {"schema": "achates-ir/0.1", "methods": methods}
    if '"field"' in json.dumps(methods):
        doc["classes"] = [{"name": f"rv.{cls}Box", "kind": "final", "super": "java.lang.Object",
                           "fields": [{"name": n, "type": "I", "final": False, "nullable": False, "unsigned": False} for n in ("x", "y")]}
                          for cls in ("Ctl", "Plant")]
    with open(sys.argv[-1], "w") as out:
        json.dump(doc, out, indent=1)
        out.write("\n")


main()
