#!/usr/bin/env python3
"""Writes Rv.ir.json: one IR document (achates-ir/0.1) with the stage's covered constructs, each method twice, as
`rv.Ctl#...` (the control, whose theorem must close) and `rv.Plant#...` (the twin whose model the pinned plants of
expected/plants.tsv change), plus the `rv.Gap#...` methods whose theorems must close once written: the three of round 1 (a binary chain, an if
chain, a switch of four cases), round 2's cases of three and seven keys and its line of 400 assignments, and round 3's 400 fresh
locals, 400 divisions, 150 live locals across 150 reassignments, a 250-statement inline body and a 64-deep expression. With
--mutants, the document of the deep part's mutant step: every twin and the round 1 and 2 gap methods, whose changed lines are
pinned; round 3's length pins are a closing test only (their hundreds of distinct lines are not pinned). Usage: gen.py [--gate] <out.ir.json>: with --gate, the gate part's subset (GATE), one package the set builds within its CPU share; without, every method (the deep part)."""
import json
import sys


def ld(n): return {"k": "load", "place": {"k": "local", "name": n}}
def c(t, v): return {"k": "const", "type": t, "value": str(v)}
def un(op, e): return {"k": "unop", "op": op, "arg": e}
def cv(op, e): return {"k": "conv", "op": op, "arg": e}
def bi(op, a, b): return {"k": "binop", "op": op, "left": a, "right": b}
def asg(x, e): return {"k": "assign", "local": x, "value": e}
def ret(e): return {"k": "return", "value": e}
def blk(i, b): return {"k": "block", "id": i, "body": b}
def brk(i): return {"k": "break", "target": i}
def chk(e): return {"k": "check.divisor", "divisor": e}
def ite(op, a, b, t, e): return {"k": "if", "cond": {"k": "cmp", "op": op, "left": a, "right": b}, "then": t, "else": e}
def sw(sel, cases, dflt): return {"k": "switch", "selector": sel, "cases": [{"keys": [str(k) for k in ks], "body": b} for ks, b in cases], "default": dflt}
def P(n, t): return {"name": n, "type": t, "nullable": False, "unsigned": False}
def R(t): return {"type": t, "nullable": False, "unsigned": False}


def method(cls, name, sig, params, ret_ty, locals_, body):
    return {"id": f"rv.{cls}#{name}{sig}", "compiler": "assembler", "params": params, "ret": R(ret_ty),
            "locals": [{"name": n, "type": t} for n, t in locals_], "body": body}


# (name, signature, params, return type, locals, body): the stage's constructs over int and long, their edges,
# a divisor check, a throw of a user class, an in_range parameter, blocks and unlabeled breaks; round 2: every binop
# operator at the int and long edges (binI, binJ: MIN, MAX, -1, shift counts past the width, MIN / -1 and MIN % -1 with a
# constant divisor), an if inside an if (ifs2, the outer condition immune to patch 8), an if inside a switch case (swIf), a
# binop inside a case body (swArm), keys of both signs (swKeys).
MIN, MAX, MINL, MAXL = -2147483648, 2147483647, -9223372036854775808, 9223372036854775807
SHAPES = [
    ("b128", "()I", [], "I", [("b", "I")], [asg("b", cv("i2b", c("I", 128))), ret(ld("b"))]),
    ("binI", "(II)I", [P("p0", "I"), P("p1", "I")], "I", [("x", "I")],
     [asg("x", bi("isub", ld("p0"), ld("p1"))), asg("x", bi("imul", bi("iadd", ld("x"), c("I", MIN)), c("I", MAX))),
      asg("x", bi("ior", bi("iand", ld("x"), ld("p1")), bi("ixor", ld("x"), c("I", -1)))),
      asg("x", bi("isub", bi("iadd", bi("ishl", ld("x"), c("I", 33)), bi("ishr", ld("x"), ld("p1"))), bi("iushr", ld("x"), c("I", -1)))),
      chk(c("I", -1)), asg("x", bi("iadd", bi("idiv", ld("x"), c("I", -1)), bi("irem", c("I", MIN), c("I", -1)))),
      chk(ld("p1")), ret(bi("iadd", bi("idiv", ld("x"), ld("p1")), bi("irem", ld("x"), ld("p1"))))]),
    ("binJ", "(JJI)I", [P("p0", "J"), P("p1", "J"), P("p2", "I")], "I", [("y", "J"), ("r", "I")],
     [asg("y", bi("lsub", ld("p0"), ld("p1"))), asg("y", bi("lmul", bi("ladd", ld("y"), c("J", MINL)), c("J", MAXL))),
      asg("y", bi("lor", bi("land", ld("y"), ld("p1")), bi("lxor", ld("y"), c("J", -1)))),
      asg("y", bi("lsub", bi("ladd", bi("lshl", ld("y"), c("I", 65)), bi("lshr", ld("y"), ld("p2"))), bi("lushr", ld("y"), c("I", -1)))),
      chk(c("J", -1)), asg("y", bi("ladd", bi("ldiv", ld("y"), c("J", -1)), bi("lrem", c("J", MINL), c("J", -1)))),
      chk(ld("p1")), asg("y", bi("ladd", bi("ldiv", ld("y"), ld("p1")), bi("lrem", ld("y"), ld("p1")))),
      asg("r", bi("lcmp", ld("y"), ld("p0"))), ret(bi("iadd", ld("r"), cv("l2i", ld("y"))))]),
    ("blkInner", "(I)I", [P("p0", "I")], "I", [("x", "I")],
     [blk(0, [blk(1, [asg("x", un("ineg", ld("p0"))), brk(1)]), asg("x", un("ineg", ld("x")))]), ret(ld("x"))]),
    ("blkNested", "(I)I", [P("p0", "I")], "I", [("x", "I")],
     [blk(0, [blk(1, [asg("x", un("ineg", ld("p0"))), brk(0)])]), ret(ld("x"))]),
    ("blkOne", "(I)I", [P("p0", "I")], "I", [("x", "I")], [blk(0, [asg("x", un("ineg", ld("p0"))), brk(0)]), ret(ld("x"))]),
    ("bool", "(Z)Z", [P("p0", "Z")], "Z", [("y", "I")], [asg("y", cv("ofBool", ld("p0"))), ret(cv("toBool", ld("y")))]),
    ("cneg", "()I", [], "I", [("ch", "I")], [asg("ch", cv("i2c", c("I", -1))), ret(ld("ch"))]),
    ("divc", "(I)I", [P("p0", "I")], "I", [], [chk(c("I", 0)), ret(ld("p0"))]),
    ("divp", "(JJ)J", [P("p0", "J"), P("p1", "J")], "J", [], [chk(ld("p1")), ret(ld("p0"))]),
    ("edges", "(J)I", [P("p0", "J")], "I", [("l", "J"), ("m", "I")],
     [asg("l", un("lneg", c("J", -9223372036854775808))), asg("m", un("ineg", c("I", -2147483648))),
      ret(cv("l2i", cv("i2l", un("ineg", cv("l2i", ld("l"))))))]),
    ("ifs2", "(II)I", [P("p0", "I"), P("p1", "I")], "I", [("x", "I")],
     [ite("icmpeq", ld("p0"), ld("p0"), [ite("icmplt", ld("p0"), ld("p1"), [asg("x", c("I", 1))], [asg("x", un("ineg", ld("p1")))])],
          [asg("x", c("I", 3))]), ret(ld("x"))]),
    ("line3", "(JI)I", [P("p0", "J"), P("p1", "I")], "I", [], [chk(c("J", 0)), chk(ld("p1")), ret(ld("p1"))]),
    ("long", "(J)J", [P("p0", "J")], "J", [("y", "J")], [asg("y", cv("i2l", cv("l2i", ld("p0")))), ret(un("lneg", ld("y")))]),
    ("narrow", "(S)B", [P("p0", "S")], "B", [("s", "I")],
     [asg("s", cv("ofShort", ld("p0"))), asg("s", cv("i2b", ld("s"))), ret(cv("toByte", ld("s")))]),
    ("negc", "()J", [], "J", [], [ret(un("lneg", c("J", -5)))]),
    ("rng", "(C)I", [P("p0", "C")], "I", [("s", "I")], [asg("s", cv("ofChar", ld("p0"))), ret(cv("i2s", ld("s")))]),
    ("shadow", "(I)I", [P("p0", "I")], "I", [("x", "I")],
     [asg("x", un("ineg", ld("p0"))), asg("x", cv("i2b", ld("x"))), asg("x", un("ineg", ld("x"))), ret(ld("x"))]),
    ("swArm", "(II)I", [P("p0", "I"), P("p1", "I")], "I", [("x", "I")],
     [sw(ld("p0"), [([1, 2], [asg("x", bi("isub", ld("p0"), c("I", 1)))]), ([3], [asg("x", c("I", 4))])], [asg("x", un("ineg", ld("p1")))]),
      ret(ld("x"))]),
    ("swIf", "(II)I", [P("p0", "I"), P("p1", "I")], "I", [("x", "I")],
     [sw(ld("p0"), [([2], [ite("icmplt", ld("p0"), ld("p1"), [asg("x", c("I", 1))], [asg("x", c("I", 2))])])], [asg("x", c("I", 3))]),
      ret(ld("x"))]),
    ("swKeys", "(I)I", [P("p0", "I")], "I", [],
     [sw(ld("p0"), [([-2, 5], [ret(c("I", 20))]), ([1], [ret(c("I", 10))])], [ret(ld("p0"))])]),
    ("thr", "(I)I", [P("p0", "I")], "I", [], [{"k": "throw", "class": "rv.Checked"}]),
    ("vret", "(I)V", [P("p0", "I")], "V", [], [{"k": "return"}]),
]


GATE = {"Ctl": ["binI", "binJ", "blkNested", "edges", "swIf"], "Plant": ["b128", "binI", "cneg", "ifs2", "line3", "negc", "rng", "swArm", "swIf", "swKeys", "thr"],
        "Gap": ["keys3", "body250", "divJoin", "shadowJoin"]}
# Closing tests only: out of the mutant step's document (round 3's length pins; round 4's shapes of the repairs).
LENGTH_PINS = ["fresh140", "divs64", "live140", "body250", "deep64", "divJoin", "shadowJoin", "rot800"]


def gap():
    body = [asg("x", bi("iadd", ld("p0"), ld("p1")))] + [asg("x", bi("imul" if i % 2 else "isub", ld("x"), ld("p1"))) for i in range(3)] + [ret(ld("x"))]
    bin4 = method("Gap", "bin4", "(II)I", [P("p0", "I"), P("p1", "I")], "I", [("x", "I")], body)

    def chain(k):
        if k == 0:
            return [ret(c("I", 0))]
        return [ite("icmplt", ld("p0"), c("I", k * 10), [ret(c("I", k))], chain(k - 1))]
    if4 = method("Gap", "if4", "(I)I", [P("p0", "I")], "I", [], chain(4))
    sw4 = method("Gap", "sw4", "(I)I", [P("p0", "I")], "I", [], [{"k": "switch", "selector": ld("p0"),
          "cases": [{"keys": [str(k * 3)], "body": [ret(c("I", k + 1))]} for k in range(4)], "default": [ret(c("I", 0))]}])
    # round 2: a case of three keys and one of seven (the emitter's `a || b || c`, which Lean reads as `(a || b) || c`)
    keys3 = method("Gap", "keys3", "(I)I", [P("p0", "I")], "I", [], [sw(ld("p0"), [([1, 2, 3], [ret(c("I", 7))]), ([9], [ret(c("I", 8))])], [ret(ld("p0"))])])
    keys7 = method("Gap", "keys7", "(I)I", [P("p0", "I")], "I", [], [sw(ld("p0"), [([1, 3, 5, 7, 8, 10, 12], [ret(c("I", 31))]), ([2], [ret(c("I", 28))])], [ret(c("I", 30))])])
    # round 2: a straight line of 400 scalar assignments (javac's `x = x + b; x = x * a; x = x ^ b; …`), whose proof must
    # close under Lean's default heartbeats (F5: the walk's cost is superlinear in the statements)
    chain400 = method("Gap", "chain400", "(II)I", [P("p0", "I"), P("p1", "I")], "I", [("x", "I")],
                      [asg("x", ld("p0"))] + [asg("x", bi(["iadd", "imul", "ixor"][i % 3], ld("x"), ld("p1" if i % 3 != 1 else "p0"))) for i in range(400)] + [ret(ld("x"))])
    # round 3: shapes the F5 repair and the tactic's metadata and boundary steps leave at the default limits (F6, F7, F8),
    # each a method of the covered set whose theorem must close: 140 fresh locals, each reading the previous one and a
    # parameter (fresh140: a read's `lookup` is unified at Meta level through the whole names list, F6); 64 divisions by a
    # parameter, each after its check (divs64: the scans over every earlier division and check, and a continuation carried
    # whole past every bind, F7); 140 locals live across 140 reassignments of a parameter (live140: every live name projected
    # again at each shadowing, F6). Since C2-T1zc (decision "C2-T1zb": every generated test input within the sizes real code
    # reaches, 140 locals and 64 divisions a method) these three are at the envelope's numbers; they were fresh400 (401
    # locals), divs400 (400 divisions) and live150 (150 locals). Then a straight line of 250 statements, which the IR writer keeps inline, and a 64-deep
    # expression (the most the IR allows) at the end of a 185-statement inline body (body250, deep64: the tactic's `simp`
    # steps traverse the record past Lean's default recursion depth, F8).
    ps2 = [P("p0", "I"), P("p1", "I")]
    fresh140 = method("Gap", "fresh140", "(II)I", ps2, "I", [(f"l{i}", "I") for i in range(140)],
                      [asg("l0", ld("p0"))] + [asg(f"l{i}", bi("iadd", ld(f"l{i - 1}"), ld("p1"))) for i in range(1, 140)] + [ret(ld("l139"))])
    divs64 = method("Gap", "divs64", "(II)I", ps2, "I", [("x", "I")],
                    [asg("x", ld("p0"))] + sum([[chk(ld("p1")), asg("x", bi("iadd", bi("idiv", ld("x"), ld("p1")), c("I", i)))] for i in range(64)], []) + [ret(ld("x"))])
    live140 = method("Gap", "live140", "(II)I", ps2, "I", [(f"l{i}", "I") for i in range(140)],
                     [asg(f"l{i}", bi("iadd", ld("p1"), c("I", i))) for i in range(140)] + [asg("p0", bi("iadd", ld("p0"), ld(f"l{i}"))) for i in range(140)] + [ret(ld("p0"))])
    body250 = method("Gap", "body250", "(II)I", ps2, "I", [("x", "I")],
                     [asg("x", ld("p0"))] + [asg("x", bi(["iadd", "imul", "ixor"][i % 3], ld("x"), ld("p1" if i % 3 != 1 else "p0"))) for i in range(248)] + [ret(ld("x"))])

    def total(i):
        return ld("l0") if i == 0 else bi("iadd", total(i - 1), ld(f"l{i}"))
    deep64 = method("Gap", "deep64", "(II)I", ps2, "I", [(f"l{i}", "I") for i in range(64)] + [("x", "I")],
                    [asg(f"l{i}", bi("iadd", ld("p0"), c("I", i))) for i in range(64)] + [asg("x", ld("p1"))]
                    + [asg("x", bi(["iadd", "imul", "ixor"][i % 3], ld("x"), ld("p1" if i % 3 != 1 else "p0"))) for i in range(119)] + [ret(bi("iadd", total(62), ld("x")))])
    # round 4: the shapes the F6 and F7 repairs touch, each a closing test. divJoin: a quotient live across a join (the
    # bound result among the suffix's parameters), a division in each arm of an if and in a switch case, a division after each
    # join (the join's parameter divided: no earlier division is its text), a division repeated inside one expression (the
    # walk's `bind_repeat` by structural equality), each after its check. shadowJoin: a live local shadowed inside an arm, inside
    # one case of a switch whose default is empty, and after each join (the join's names list replaced in place). rot800: 140
    # locals, all live, reassigned in rotation across 660 statements (800 statements and 140 locals: the most real code reaches,
    # the operator's measurement of 2026-10-31; every shadowing replaces one pair of a 140-name list).
    divJoin = method("Gap", "divJoin", "(II)I", ps2, "I", [("x", "I"), ("y", "I")],
                     [chk(ld("p1")), asg("x", bi("idiv", ld("p0"), ld("p1"))),
                      ite("icmplt", ld("x"), ld("p1"), [asg("y", bi("iadd", ld("x"), c("I", 1)))], [asg("y", bi("isub", ld("x"), c("I", 1)))]),
                      ite("icmplt", ld("p0"), ld("p1"), [chk(ld("p1")), asg("x", bi("idiv", ld("y"), ld("p1")))],
                          [chk(ld("y")), asg("x", bi("irem", ld("p1"), ld("y")))]),
                      chk(ld("p1")), asg("x", bi("iadd", bi("idiv", ld("x"), ld("p1")), c("I", 1))),
                      chk(ld("p1")), asg("y", bi("iadd", bi("idiv", ld("x"), ld("p1")), bi("idiv", ld("x"), ld("p1")))),
                      sw(ld("p0"), [([1], [chk(ld("p1")), asg("x", bi("idiv", ld("x"), ld("p1")))]), ([2, 3], [asg("x", bi("iadd", ld("x"), ld("y")))])],
                         [ite("icmpeq", ld("y"), c("I", 0), [asg("x", c("I", 0))], [chk(ld("y")), asg("x", bi("irem", ld("x"), ld("y")))])]),
                      chk(ld("p1")), ret(bi("iadd", bi("idiv", ld("x"), ld("p1")), ld("y")))])
    shadowJoin = method("Gap", "shadowJoin", "(II)I", ps2, "I", [("x", "I"), ("y", "I")],
                        [asg("x", ld("p0")), asg("y", ld("p1")),
                         ite("icmplt", ld("p0"), ld("p1"), [asg("x", bi("iadd", ld("x"), ld("y"))), asg("y", bi("iadd", ld("y"), c("I", 1))), asg("x", bi("imul", ld("x"), ld("y")))],
                             [asg("x", bi("isub", ld("x"), ld("y")))]),
                         asg("x", bi("imul", ld("x"), ld("y"))),
                         sw(ld("x"), [([1, 2], [asg("y", bi("iadd", ld("y"), ld("x")))]), ([3], [asg("x", ld("y")), asg("p0", bi("iadd", ld("p0"), ld("x")))])], []),
                         asg("y", bi("iadd", ld("x"), ld("y"))), asg("x", ld("y")), asg("p1", bi("isub", ld("p1"), ld("p0"))),
                         ret(bi("iadd", bi("iadd", ld("x"), ld("y")), bi("iadd", ld("p0"), ld("p1"))))])
    rot800 = method("Gap", "rot800", "(II)I", ps2, "I", [(f"l{i}", "I") for i in range(140)],
                    [asg(f"l{i}", bi("iadd", ld("p1"), c("I", i))) for i in range(140)]
                    + [asg(f"l{j % 140}", bi("iadd", ld(f"l{j % 140}"), ld(f"l{(j + 1) % 140}"))) for j in range(660)]
                    + [ret(bi("iadd", ld("l0"), ld("l139")))])
    return [bin4, if4, sw4, keys3, keys7, chain400, fresh140, divs64, live140, body250, deep64, divJoin, shadowJoin, rot800]


def main():
    gate = sys.argv[1] == "--gate"
    mutants = sys.argv[1] == "--mutants"
    methods = [method(cls, *shape) for cls in ("Ctl", "Plant") for shape in SHAPES
               if not gate or shape[0] in GATE[cls]] + [m for m in gap() if (not gate or m["id"].split("#")[1].split("(")[0] in GATE["Gap"])
               and not (mutants and m["id"].split("#")[1].split("(")[0] in LENGTH_PINS)]
    methods.sort(key=lambda m: m["id"])
    doc = {"schema": "achates-ir/0.1", "methods": methods,
           "classes": [{"name": "rv.Checked", "kind": "final", "super": "java.lang.Exception", "fields": []}]}
    with open(sys.argv[-1], "w") as out:
        json.dump(doc, out, indent=1)
        out.write("\n")


main()
