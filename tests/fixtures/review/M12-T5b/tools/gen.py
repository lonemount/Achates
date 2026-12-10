#!/usr/bin/env python3
"""Writes Rv.ir.json: one IR document (achates-ir/0.1, assembler) of stage 2's constructs (loops, continue, labeled break,
outlines, static calls of lifted scalar methods, direct and mutual recursion, divergence), each shape twice, as `rv.Ctl#...`
(the control, whose theorem must close) and `rv.Plant#...` (the twin whose model the pinned plants of expected/plants.tsv
change; its callees are its own, `rv.Plant#...`), plus the `rv.Gap#...` methods, closing tests at the sizes real code reaches.
Usage: gen.py [--gate|--mutants] <out.ir.json>: --gate writes the gate part's subset (GATE), one package the set builds
within its CPU share; --mutants the document of the deep part's mutant step (every twin, no gap method); otherwise everything."""
import json
import sys


def ld(n): return {"k": "load", "place": {"k": "local", "name": n}}
def c(t, v): return {"k": "const", "type": t, "value": str(v)}
def un(op, e): return {"k": "unop", "op": op, "arg": e}
def cv(op, e): return {"k": "conv", "op": op, "arg": e}
def bi(op, a, b): return {"k": "binop", "op": op, "left": a, "right": b}
def asg(x, e): return {"k": "assign", "local": x, "value": e}
def ret(e): return {"k": "return", "value": e}
def retv(): return {"k": "return"}
def blk(i, b): return {"k": "block", "id": i, "body": b}
def loop(i, b): return {"k": "loop", "id": i, "body": b}
def brk(i): return {"k": "break", "target": i}
def cont(i): return {"k": "continue", "target": i}
def outl(n): return {"k": "outlined", "outline": n}
def chk(e): return {"k": "check.divisor", "divisor": e}
def cmp(op, a, b): return {"k": "cmp", "op": op, "left": a, "right": b}
def ite(op, a, b, t, e): return {"k": "if", "cond": cmp(op, a, b), "then": t, "else": e}
def sw(sel, cases, dflt): return {"k": "switch", "selector": sel, "cases": [{"keys": [str(k) for k in ks], "body": b} for ks, b in cases], "default": dflt}
def callx(target, *args): return {"k": "call", "target": target, "args": list(args)}  # a call node; `target` is `#name(sig)`, the twin's class is put in front
def asgc(x, target, *args): return asg(x, callx(target, *args))
def P(n, t): return {"name": n, "type": t, "nullable": False, "unsigned": False}
def R(t): return {"type": t, "nullable": False, "unsigned": False}
def inc(x): return asg(x, bi("iadd", ld(x), c("I", 1)))
def add(x, e): return asg(x, bi("iadd", ld(x), e))
def guard(i, bound, label): return ite("icmpge", ld(i), bound, [brk(label)], [])  # `if i >= bound break label`


def method(cls, name, sig, params, ret_ty, locals_, body, outlines=()):
    def fix(v):
        if isinstance(v, dict):
            return {k: (f"rv.{cls}{x}" if k == "target" and isinstance(x, str) and x.startswith("#") else fix(x)) for k, x in v.items()}
        if isinstance(v, list):
            return [fix(x) for x in v]
        return v
    m = {"id": f"rv.{cls}#{name}{sig}", "compiler": "assembler", "params": params, "ret": R(ret_ty),
         "locals": [{"name": n, "type": t} for n, t in locals_], "body": fix(body)}
    if outlines:
        m["outlines"] = [{"id": i, "body": fix(b)} for i, b in enumerate(outlines)]
    return m


I2 = [P("p0", "I"), P("p1", "I")]
I1 = [P("p0", "I")]
# (name, signature, params, return type, locals, body[, outlines]); every label id in pre-order over the body, then the
# outlines (V-LBL-1); every local assigned before it is read (V-USE-2); a check before each division (V-DIV-1).
SHAPES = [
    # a loop's join and back edge: both arms assign the state, the join repeats the loop (a join function of the loop's block)
    ("loopJoin", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), ite("icmpeq", bi("iand", ld("i"), c("I", 1)), c("I", 0), [add("s", ld("i"))], [asg("s", bi("isub", ld("s"), ld("p1")))]), inc("i")]),
      ret(ld("s"))]),
    # two joins in a row inside the loop, each leading into the cycle
    ("loopJoins2", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), ite("icmplt", ld("i"), ld("p1"), [add("s", ld("i"))], [asg("s", bi("isub", ld("s"), c("I", 1)))]),
               ite("icmpeq", bi("iand", ld("s"), c("I", 1)), c("I", 0), [asg("s", bi("imul", ld("s"), c("I", 3)))], [inc("s")]), inc("i")]),
      ret(ld("s"))]),
    # a state written on one path only inside the loop, read after it
    ("onePath", "(II)I", I2, "I", [("x", "I"), ("i", "I")],
     [asg("x", ld("p1")), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), ite("icmpeq", ld("i"), c("I", 3), [asg("x", ld("i"))], []), inc("i")]),
      ret(ld("x"))]),
    # a break out of two loops (the outer loop's label from the inner body)
    ("brk2", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("j", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), asg("j", c("I", 0)),
               loop(1, [guard("j", ld("p0"), 1), ite("icmpeq", bi("imul", ld("i"), ld("j")), ld("p1"), [brk(0)], []), add("s", ld("j")), inc("j")]),
               inc("i")]),
      ret(ld("s"))]),
    # continue inside a switch inside the loop (one case continues, the others fall to the code after the switch)
    ("contSw", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), inc("i"),
               sw(bi("iand", ld("i"), c("I", 3)), [([0], [cont(0)]), ([1, 2], [add("s", c("I", 1))])], [add("s", ld("p1"))]),
               add("s", c("I", 10))]),
      ret(ld("s"))]),
    # continue of the outer loop from the inner loop (the inner function's exit, then the outer repeat)
    ("contOuter", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("j", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), inc("i"), asg("j", c("I", 0)),
               loop(1, [guard("j", ld("p0"), 1), inc("j"), ite("icmpeq", bi("iand", bi("iadd", ld("i"), ld("j")), c("I", 3)), ld("p1"), [cont(0)], []), add("s", ld("j"))]),
               add("s", c("I", 1000))]),
      ret(ld("s"))]),
    # continue as the last statement of the body (the repeat itself)
    ("contEnd", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), inc("i"), add("s", bi("imul", ld("i"), ld("p1"))), cont(0)]),
      ret(ld("s"))]),
    # three nested loops, a continue to the middle one from the innermost
    ("nest3", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("j", "I"), ("k", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), inc("i"), asg("j", c("I", 0)),
               loop(1, [guard("j", ld("p0"), 1), inc("j"), asg("k", c("I", 0)),
                        loop(2, [guard("k", ld("p0"), 2), inc("k"), ite("icmpeq", ld("k"), ld("p1"), [cont(1)], []), add("s", ld("k"))]),
                        add("s", c("I", 100))]),
               add("s", c("I", 10000))]),
      ret(ld("s"))]),
    # mutual recursion
    ("evenP", "(I)I", I1, "I", [("x", "I")],
     [ite("icmpeq", ld("p0"), c("I", 0), [ret(c("I", 1))], []), asgc("x", "#oddP(I)I", bi("isub", ld("p0"), c("I", 1))), ret(ld("x"))]),
    ("oddP", "(I)I", I1, "I", [("x", "I")],
     [ite("icmpeq", ld("p0"), c("I", 0), [ret(c("I", 0))], []), asgc("x", "#evenP(I)I", bi("isub", ld("p0"), c("I", 1))), ret(ld("x"))]),
    # direct recursion with a check and asymmetric arguments (a swapped argument is visible)
    ("gcdR", "(II)I", I2, "I", [("m", "I"), ("r", "I")],
     [ite("icmpeq", ld("p1"), c("I", 0), [ret(ld("p0"))], []), chk(ld("p1")), asg("m", bi("irem", ld("p0"), ld("p1"))), asgc("r", "#gcdR(II)I", ld("p1"), ld("m")), ret(ld("r"))]),
    # a callee that diverges (an empty loop), called from a method that goes on after it
    ("spin", "()I", [], "I", [], [loop(0, [])]),
    ("callSpin", "(I)I", I1, "I", [("x", "I")], [asgc("x", "#spin()I"), ret(bi("iadd", ld("x"), ld("p0")))]),
    # a nullary recursion that diverges
    ("nullRec", "()I", [], "I", [("x", "I")], [asgc("x", "#nullRec()I"), ret(ld("x"))]),
    # a callee that throws on one path; called with the result used, and as a statement
    ("thrower", "(I)I", I1, "I", [], [ite("icmplt", ld("p0"), c("I", 0), [{"k": "throw", "class": "rv.Checked"}], []), ret(bi("imul", ld("p0"), c("I", 2)))]),
    ("callThrow", "(I)I", I1, "I", [("x", "I")], [asgc("x", "#thrower(I)I", ld("p0")), ret(bi("iadd", ld("x"), c("I", 1)))]),
    ("callThrowStmt", "(I)I", I1, "I", [], [callx("#thrower(I)I", ld("p0")), ret(ld("p0"))]),
    # a recursive method with a loop inside, and a loop that calls a recursive method
    ("loopInRec", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("d", "I"), ("r", "I")],
     [ite("icmple", ld("p0"), c("I", 0), [ret(ld("p1"))], []), asg("s", ld("p1")), asg("i", c("I", 0)),
      loop(0, [guard("i", c("I", 3), 0), add("s", ld("i")), inc("i")]),
      asg("d", bi("isub", ld("p0"), c("I", 1))), asgc("r", "#loopInRec(II)I", ld("d"), ld("s")), ret(ld("r"))]),
    ("recInLoop", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("x", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), asgc("x", "#gcdR(II)I", ld("i"), ld("p1")), add("s", ld("x")), inc("i")]),
      ret(ld("s"))]),
    # a nullary method with a loop (naming's dummy argument), a void method with a loop and a return inside it
    ("nullLoop", "()I", [], "I", [("i", "I")], [asg("i", c("I", 0)), loop(0, [guard("i", c("I", 5), 0), inc("i")]), ret(ld("i"))]),
    ("vloop", "(I)V", I1, "V", [("i", "I")], [asg("i", c("I", 0)), loop(0, [ite("icmpge", ld("i"), ld("p0"), [retv()], []), inc("i")])]),
    # a loop with a return inside and a break (two exits, a tag), and one whose only exit is the return
    ("retInLoop", "(II)I", I2, "I", [("i", "I")],
     [asg("i", c("I", 0)), loop(0, [guard("i", ld("p0"), 0), ite("icmpeq", ld("i"), ld("p1"), [ret(bi("imul", ld("i"), c("I", 2)))], []), inc("i")]), ret(c("I", -1))]),
    ("whileTrue", "(I)I", I1, "I", [("i", "I")], [asg("i", c("I", 0)), loop(0, [ite("icmpge", ld("i"), ld("p0"), [ret(ld("i"))], []), inc("i")])]),
    # two same-typed state components handed back
    ("tuple2", "(II)I", I2, "I", [("a", "I"), ("b", "I")],
     [asg("a", ld("p0")), asg("b", ld("p1")), loop(0, [guard("a", c("I", 10), 0), inc("a"), add("b", ld("a"))]), ret(bi("imul", ld("a"), ld("b")))]),
    # long state
    ("longLoop", "(JJ)J", [P("p0", "J"), P("p1", "J")], "J", [("s", "J"), ("i", "J")],
     [asg("s", c("J", 0)), asg("i", ld("p0")),
      loop(0, [ite("icmpge", bi("lcmp", ld("i"), ld("p1")), c("I", 0), [brk(0)], []), asg("s", bi("ladd", ld("s"), ld("i"))), asg("i", bi("ladd", ld("i"), c("J", 1)))]),
      ret(ld("s"))]),
    # a switch inside the loop whose case breaks the loop; a block inside a loop; a loop inside a block that breaks the block
    ("swBrk", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), inc("i"), sw(ld("i"), [([5], [brk(0)])], [add("s", bi("imul", ld("i"), ld("p1")))])]),
      ret(ld("s"))]),
    ("blkInLoop", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), blk(1, [ite("icmpeq", ld("i"), ld("p1"), [brk(1)], []), add("s", ld("i"))]), inc("i")]),
      ret(ld("s"))]),
    ("loopInBlk", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", ld("p1")), asg("i", c("I", 0)),
      blk(0, [loop(1, [ite("icmpge", ld("i"), ld("p0"), [brk(0)], []), add("s", ld("i")), inc("i")])]),
      ret(bi("iadd", ld("s"), ld("i")))]),
    # a join before the loop (the loop called from a join point), two loops in sequence
    ("joinBefore", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [ite("icmplt", ld("p0"), ld("p1"), [asg("s", c("I", 1))], [asg("s", c("I", 2))]), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), asg("s", bi("imul", ld("s"), c("I", 2))), inc("i")]),
      ret(bi("iadd", ld("s"), ld("i")))]),
    ("twoLoops", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("j", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), loop(0, [guard("i", ld("p0"), 0), add("s", ld("i")), inc("i")]),
      asg("j", c("I", 0)), loop(1, [guard("j", ld("p1"), 1), asg("s", bi("isub", ld("s"), ld("j"))), inc("j")]), ret(ld("s"))]),
    # a division inside the loop, checked each iteration
    ("divLoop", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", ld("p0")), asg("i", c("I", 0)), loop(0, [guard("i", c("I", 3), 0), chk(ld("p1")), asg("s", bi("idiv", ld("s"), ld("p1"))), inc("i")]), ret(ld("s"))]),
    # outlines: the loop's body outlined (the loop's break inside the outline); a labeled break of the outer loop from an
    # outline inside the inner loop; a continue of the outer loop from an outline; an outline inside an outline
    ("outlineLoop", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), loop(0, [outl(0)]), ret(ld("s"))],
     [[guard("i", ld("p0"), 0), add("s", ld("i")), inc("i")]]),
    ("outlineBrk", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("j", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), asg("j", c("I", 0)), loop(1, [outl(0)]), inc("i")]), ret(ld("s"))],
     [[guard("j", ld("p0"), 1), ite("icmpeq", bi("imul", ld("i"), ld("j")), ld("p1"), [brk(0)], []), add("s", ld("j")), inc("j")]]),
    ("outlineCont", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("j", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), inc("i"), asg("j", c("I", 0)), loop(1, [guard("j", ld("p0"), 1), inc("j"), outl(0)]), add("s", c("I", 1000))]),
      ret(ld("s"))],
     [[ite("icmpeq", bi("iand", bi("iadd", ld("i"), ld("j")), c("I", 3)), ld("p1"), [cont(0)], []), add("s", ld("j"))]]),
    ("nestedOutline", "(I)I", I1, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), loop(0, [outl(0)]), ret(ld("s"))],
     [[guard("i", ld("p0"), 0), outl(1)], [add("s", ld("i")), inc("i")]]),
    # calls: a callee with two arguments inside a loop (asymmetric), a dropped result, a statement call of a void callee,
    # narrow results widened in the caller (B and Z), a result assigned over an earlier value
    ("sub", "(II)I", I2, "I", [], [ret(bi("isub", ld("p0"), ld("p1")))]),
    ("callArgs", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), loop(0, [guard("i", ld("p0"), 0), asgc("s", "#sub(II)I", ld("s"), ld("i")), inc("i")]), ret(ld("s"))]),
    ("resLoop", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 1)), asg("i", c("I", 0)), loop(0, [guard("i", ld("p0"), 0), asgc("s", "#sub(II)I", ld("s"), ld("i")), inc("i")]), ret(ld("s"))]),
    ("ident", "(I)I", I1, "I", [], [ret(bi("iadd", ld("p0"), c("I", 1)))]),
    ("resDrop", "(I)I", I1, "I", [("x", "I")], [asg("x", ld("p0")), asgc("x", "#ident(I)I", ld("x")), ret(ld("x"))]),
    ("vret", "(I)V", I1, "V", [], [retv()]),
    ("callVoid", "(I)I", I1, "I", [], [callx("#vret(I)V", ld("p0")), ret(ld("p0"))]),
    ("toB", "(I)B", I1, "B", [], [ret(cv("toByte", cv("i2b", ld("p0"))))]),
    ("callByte", "(I)I", I1, "I", [("x", "I")], [asgc("x", "#toB(I)B", ld("p0")), ret(bi("iadd", ld("x"), c("I", 1)))]),
    ("isPos", "(I)Z", I1, "Z", [], [ite("icmpgt", ld("p0"), c("I", 0), [ret(cv("toBool", c("I", 1)))], [ret(cv("toBool", c("I", 0)))])]),
    ("callBool", "(I)I", I1, "I", [("x", "I")], [asgc("x", "#isPos(I)Z", ld("p0")), ret(bi("isub", ld("x"), c("I", 1)))]),
    # a recursive void method called as a statement; mutual recursion through loops
    ("recVoid", "(I)V", I1, "V", [], [ite("icmple", ld("p0"), c("I", 0), [retv()], []), callx("#recVoid(I)V", bi("isub", ld("p0"), c("I", 1))), retv()]),
    # round 1's second batch: a nested loop as the first statement of the outer body, an int and a long state component, a
    # switch with an empty default whose case continues, a continue from a block inside the loop, an outline with two labeled
    # exits, a return inside an outline, a throw inside a loop, a call and a recursive call inside an outline, a loop whose
    # body ends in an if with a break in one arm, an outer continue from a switch case of the inner loop
    ("loopFirst", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("j", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), asg("j", c("I", 0)),
      loop(0, [loop(1, [guard("j", ld("p1"), 1), add("s", ld("j")), inc("j")]), guard("i", ld("p0"), 0), inc("i"), asg("j", ld("i"))]),
      ret(ld("s"))]),
    ("mixedTuple", "(IJ)J", [P("p0", "I"), P("p1", "J")], "J", [("i", "I"), ("s", "J")],
     [asg("i", c("I", 0)), asg("s", ld("p1")), loop(0, [guard("i", ld("p0"), 0), asg("s", bi("ladd", ld("s"), cv("i2l", ld("i")))), inc("i")]),
      ret(bi("ladd", ld("s"), cv("i2l", ld("i"))))]),
    ("emptyDefault", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), inc("i"), sw(ld("i"), [([2, 4], [cont(0)]), ([6], [brk(0)])], []), add("s", bi("imul", ld("i"), ld("p1")))]),
      ret(ld("s"))]),
    ("contBlk", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), inc("i"), blk(1, [ite("icmpeq", ld("i"), ld("p1"), [cont(0)], []), ite("icmpgt", ld("i"), c("I", 7), [brk(1)], []), add("s", ld("i"))]), add("s", c("I", 100))]),
      ret(ld("s"))]),
    ("outlineExits", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("j", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      blk(0, [loop(1, [guard("i", ld("p0"), 1), inc("i"), asg("j", c("I", 0)), loop(2, [outl(0)]), add("s", c("I", 1000))])]),
      ret(ld("s"))],
     [[guard("j", ld("p0"), 2), inc("j"), ite("icmpeq", ld("j"), ld("p1"), [brk(0)], []), ite("icmpeq", bi("iadd", ld("i"), ld("j")), c("I", 9), [cont(1)], []), add("s", ld("j"))]]),
    ("retOutline", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), loop(0, [outl(0)]), ret(un("ineg", ld("s")))],
     [[guard("i", ld("p0"), 0), inc("i"), ite("icmpeq", ld("i"), ld("p1"), [ret(bi("iadd", ld("s"), ld("i")))], []), add("s", ld("i"))]]),
    ("throwInLoop", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), loop(0, [guard("i", ld("p0"), 0), ite("icmpeq", ld("i"), ld("p1"), [{"k": "throw", "class": "rv.Checked"}], []), add("s", ld("i")), inc("i")]), ret(ld("s"))]),
    ("callOutline", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("x", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), loop(0, [outl(0)]), ret(ld("s"))],
     [[guard("i", ld("p0"), 0), asgc("x", "#gcdR(II)I", ld("i"), ld("p1")), add("s", ld("x")), callx("#vret(I)V", ld("s")), inc("i")]]),
    ("recOutline", "(II)I", I2, "I", [("d", "I"), ("e", "I"), ("r", "I")],
     [ite("icmple", ld("p0"), c("I", 0), [ret(ld("p1"))], []), outl(0), ret(ld("r"))],
     [[asg("d", bi("isub", ld("p0"), c("I", 1))), asg("e", bi("iadd", ld("p1"), ld("p0"))), asgc("r", "#recOutline(II)I", ld("d"), ld("e"))]]),
    ("ifBrkEnd", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), loop(0, [add("s", ld("i")), inc("i"), ite("icmpge", ld("i"), ld("p0"), [brk(0)], [add("s", ld("p1"))])]), ret(ld("s"))]),
    # round 1's third batch (controls): a parameter reassigned in the loop, a local read in the loop but not written there,
    # a loop inside one arm of an if, a body ending in an if whose arms continue and break, two calls of one callee in
    # sequence, a nullary callee called inside a loop, a whole loop inside an outline, an int and a long across a call, a
    # B return from inside a loop
    ("paramLoop", "(II)I", I2, "I", [],
     [loop(0, [guard("p0", ld("p1"), 0), asg("p0", bi("iadd", ld("p0"), c("I", 3)))]), ret(ld("p0"))]),
    ("readOnly", "(II)I", I2, "I", [("t", "I"), ("s", "I"), ("i", "I")],
     [asg("t", bi("imul", ld("p1"), c("I", 2))), asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), add("s", ld("t")), inc("i")]), ret(ld("s"))]),
    ("ifLoop", "(II)I", I2, "I", [("i", "I"), ("s", "I")],
     [asg("i", c("I", 0)), ite("icmplt", ld("p0"), ld("p1"), [asg("s", c("I", 0)), loop(0, [guard("i", ld("p0"), 0), add("s", ld("i")), inc("i")])], [asg("s", c("I", 1))]),
      ret(bi("iadd", ld("s"), ld("i")))]),
    ("ifEnds", "(II)I", I2, "I", [("i", "I")],
     [asg("i", ld("p1")), loop(0, [inc("i"), ite("icmplt", ld("i"), ld("p0"), [cont(0)], [brk(0)])]), ret(ld("i"))]),
    ("twoCalls", "(II)I", I2, "I", [("x", "I"), ("y", "I")],
     [asgc("x", "#sub(II)I", ld("p0"), ld("p1")), asgc("y", "#sub(II)I", ld("p1"), ld("x")), ret(bi("iadd", ld("x"), ld("y")))]),
    ("nullInLoop", "(I)I", I1, "I", [("s", "I"), ("i", "I"), ("x", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), loop(0, [guard("i", ld("p0"), 0), asgc("x", "#nullLoop()I"), add("s", ld("x")), inc("i")]), ret(ld("s"))]),
    ("outlineWithLoop", "(I)I", I1, "I", [("s", "I"), ("i", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)), outl(0), ret(ld("s"))],
     [[loop(0, [guard("i", ld("p0"), 0), add("s", ld("i")), inc("i")])]]),
    ("mix", "(IJ)J", [P("p0", "I"), P("p1", "J")], "J", [], [ret(bi("ladd", cv("i2l", ld("p0")), ld("p1")))]),
    ("callMixed", "(IJ)J", [P("p0", "I"), P("p1", "J")], "J", [("i", "I"), ("s", "J")],
     [asg("i", c("I", 0)), asg("s", ld("p1")), loop(0, [guard("i", ld("p0"), 0), asgc("s", "#mix(IJ)J", ld("i"), ld("s")), inc("i")]), ret(ld("s"))]),
    ("retB", "(I)B", I1, "B", [("i", "I")],
     [asg("i", c("I", 0)), loop(0, [ite("icmpge", ld("i"), ld("p0"), [ret(cv("toByte", cv("i2b", ld("i"))))], []), inc("i")])]),
    ("swContOuter", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("j", "I")],
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("p0"), 0), inc("i"), asg("j", c("I", 0)),
               loop(1, [guard("j", ld("p0"), 1), inc("j"), sw(bi("iand", bi("iadd", ld("i"), ld("j")), c("I", 3)), [([0], [cont(0)]), ([1], [brk(1)])], [add("s", ld("j"))])]),
               add("s", c("I", 1000))]),
      ret(ld("s"))]),
    ("evenL", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("d", "I"), ("x", "I")],
     [ite("icmple", ld("p0"), c("I", 0), [ret(ld("p1"))], []), asg("s", ld("p1")), asg("i", c("I", 0)),
      loop(0, [guard("i", c("I", 2), 0), add("s", ld("i")), inc("i")]), asg("d", bi("isub", ld("p0"), c("I", 1))), asgc("x", "#oddL(II)I", ld("d"), ld("s")), ret(ld("x"))]),
    ("oddL", "(II)I", I2, "I", [("s", "I"), ("i", "I"), ("d", "I"), ("x", "I")],
     [ite("icmple", ld("p0"), c("I", 0), [ret(un("ineg", ld("p1")))], []), asg("s", ld("p1")), asg("i", c("I", 0)),
      loop(0, [guard("i", c("I", 2), 0), asg("s", bi("isub", ld("s"), ld("i"))), inc("i")]), asg("d", bi("isub", ld("p0"), c("I", 1))), asgc("x", "#evenL(II)I", ld("d"), ld("s")), ret(ld("x"))]),
]


def gap():
    """Closing tests at real sizes (the operator's rule of 2026-10-31: up to about 800 statements, 140 locals in a method)."""
    # a loop whose body is a line of 300 assignments over two live locals
    body300 = method("Gap", "body300", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
                     [asg("s", ld("p1")), asg("i", c("I", 0)),
                      loop(0, [guard("i", ld("p0"), 0)] + [asg("s", bi(["iadd", "imul", "ixor"][k % 3], ld("s"), ld("p1" if k % 3 != 1 else "i"))) for k in range(300)] + [inc("i")]),
                      ret(ld("s"))])
    # eight nested loops, each with its own counter, the innermost adding to the state
    names = [f"i{d}" for d in range(8)]

    def nest(d):
        if d == 8:
            return [add("s", ld("i7"))]
        return [asg(names[d], c("I", 0)), loop(d, [guard(names[d], c("I", 2), d)] + nest(d + 1) + [inc(names[d])])]
    nest8 = method("Gap", "nest8", "(I)I", I1, "I", [("s", "I")] + [(n, "I") for n in names], [asg("s", ld("p0"))] + nest(0) + [ret(ld("s"))])
    # a loop with twelve exits: eleven labeled breaks of enclosing blocks and its own
    exits12 = method("Gap", "exits12", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
                     [asg("s", c("I", 0)), asg("i", c("I", 0))]
                     + [nested_blocks(11, [loop(11, [guard("i", ld("p0"), 11)] + [ite("icmpeq", ld("i"), c("I", k + 1), [brk(k)], []) for k in range(11)] + [add("s", ld("i")), inc("i")])])]
                     + [ret(bi("iadd", ld("s"), ld("i")))])
    # a loop body with forty calls of a two-argument callee, and a loop with 120 live locals written in rotation
    calls40 = method("Gap", "calls40", "(II)I", I2, "I", [("s", "I"), ("i", "I")],
                     [asg("s", c("I", 0)), asg("i", c("I", 0)),
                      loop(0, [guard("i", ld("p0"), 0)] + [asgc("s", "#sub(II)I", ld("s"), ld("i" if k % 2 else "p1")) for k in range(40)] + [inc("i")]), ret(ld("s"))])
    live120 = method("Gap", "live120", "(II)I", I2, "I", [(f"l{k}", "I") for k in range(120)] + [("i", "I")],
                     [asg(f"l{k}", bi("iadd", ld("p1"), c("I", k))) for k in range(120)] + [asg("i", c("I", 0)),
                      loop(0, [guard("i", ld("p0"), 0)] + [asg(f"l{j % 120}", bi("iadd", ld(f"l{j % 120}"), ld(f"l{(j + 1) % 120}"))) for j in range(240)] + [inc("i")]),
                      ret(bi("iadd", ld("l0"), ld("l119")))])
    # a recursion of depth: a chain of 30 mutually calling methods closing a cycle (f0 → f1 → … → f29 → f0). Ten from
    # M12-S7's review (2026-11-16; docs/reviews/M12-S7.md, O3: at thirty the first theorem reached the default heartbeats)
    # until C2-T1n's (2026-11-27; task item 5): the cycle is one part of decision "C2-T1v", within the envelope's 32.
    chain = [method("Gap", f"f{k}", "(I)I", I1, "I", [("x", "I")],
                    [ite("icmple", ld("p0"), c("I", 0), [ret(c("I", k))], []), asgc("x", f"#f{(k + 1) % 30}(I)I", bi("isub", ld("p0"), c("I", 1))), ret(bi("iadd", ld("x"), c("I", 1)))])
             for k in range(30)]
    gsub = method("Gap", "sub", "(II)I", I2, "I", [], [ret(bi("isub", ld("p0"), ld("p1")))])
    return [body300, nest8, exits12, calls40, gsub, live120] + chain


def nested_blocks(n, inner):
    """blocks 0..n-1 nested, the innermost holding `inner`."""
    body = inner
    for k in reversed(range(n)):
        body = [blk(k, body)]
    return body[0]


GATE = {"Ctl": ["loopJoin", "brk2", "contSw", "outlineBrk", "gcdR", "spin", "callSpin"],
        "Plant": ["loopJoin", "contOuter", "brk2", "retInLoop", "gcdR", "resDrop", "ident", "contSw", "outlineCont"],
        "Gap": []}


def main():
    gate = sys.argv[1] == "--gate"
    mutants = sys.argv[1] == "--mutants"
    methods = [method(cls, *shape) for cls in ("Ctl", "Plant") for shape in SHAPES if not gate or shape[0] in GATE[cls]]
    if not gate and not mutants:
        methods += [m for m in gap()]
    methods.sort(key=lambda m: m["id"])
    doc = {"schema": "achates-ir/0.1", "methods": methods}
    if "rv.Checked" in json.dumps(methods):  # V-CLS-2: the class record only where a method throws it
        doc["classes"] = [{"name": "rv.Checked", "kind": "final", "super": "java.lang.Exception", "fields": []}]
    with open(sys.argv[-1], "w") as out:
        json.dump(doc, out, indent=1)
        out.write("\n")


main()
