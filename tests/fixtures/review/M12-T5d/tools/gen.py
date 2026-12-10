#!/usr/bin/env python3
"""Writes Rv.ir.json: one IR document (achates-ir/0.1, compiler kotlinc: V-FLAG-1 admits the flags only in an entirely kotlinc document) of stage 4's constructs (static places and extracted
constants, the JDK rows of 7.2 and the unsigned rows, `cha` dispatch, nullable and unsigned boundaries, marker helpers, closed
trees with tests, narrowing and the exhaustive chain's default arm), each shape twice, as `rv.Ctl...` (the control, whose theorem
must close) and `rv.Plant...` (the twin whose model the pinned plants of expected/plants.tsv change; its callees, classes and
constants are its own: `rv.Plant#...`, `rv.PlantS`, `rv.PlantK.T`, ...). Usage: gen.py [--gate|--mutants] <out.ir.json>: --gate
writes the gate part's subset (GATE), one package the set builds within its CPU share; --mutants the document of the deep part's
mutant step (every twin); otherwise everything (the same twins: this set has no gap methods, the operator's size rule names no
stage-4 shape real code repeats)."""
import json
import sys


def ld(n): return {"k": "load", "place": {"k": "local", "name": n}}
def c(t, v): return {"k": "const", "type": t, "value": str(v)}
def null(t): return {"k": "const", "type": t, "value": "null"}
def bi(op, a, b): return {"k": "binop", "op": op, "left": a, "right": b}
def un(op, a): return {"k": "unop", "op": op, "arg": a}
def cv(op, e): return {"k": "conv", "op": op, "arg": e}
def asg(x, e): return {"k": "assign", "local": x, "value": e}
def nar(x, s): return {"k": "assign", "local": x, "value": ld(s), "narrow": True}
def ret(e): return {"k": "return", "value": e}
def retv(): return {"k": "return"}
def cmp(op, a, b): return {"k": "cmp", "op": op, "left": a, "right": b}
def ite(op, a, b, t, e): return {"k": "if", "cond": cmp(op, a, b), "then": t, "else": e}
def ifnull(op, e, t, el): return {"k": "if", "cond": {"k": "nullcmp", "op": op, "arg": e}, "then": t, "else": el}
def throw(cls="java.lang.IllegalArgumentException"): return {"k": "throw", "class": cls}
def elem(a, i): return {"k": "elem", "array": {"k": "local", "name": a}, "index": i}
def field(b, cls, n): return {"k": "field", "base": {"k": "local", "name": b}, "class": cls, "name": n}
def static(cls, n, t): return {"k": "static", "class": cls, "name": n, "type": t}
def ldp(p): return {"k": "load", "place": p}
def store(p, v): return {"k": "store", "place": p, "value": v}
def alen(a): return {"k": "alen", "array": {"k": "local", "name": a}}
def newarr(t, n): return {"k": "newarray", "type": t, "length": n}
def new(cls): return {"k": "new", "class": cls}
def test(cls, e): return {"k": "test", "class": cls, "arg": e}
def nn(a): return {"k": "check.nonnull", "place": {"k": "local", "name": a}}
def ci(a, i): return {"k": "check.index", "array": {"k": "local", "name": a}, "index": i}
def cns(n): return {"k": "check.newsize", "length": n}
def callx(target, *args, dispatch=None):
    out = {"k": "call", "target": target, "args": list(args)}
    if dispatch: out["dispatch"] = dispatch
    return out
def jdk(target, *args): return callx(target, *args)   # a JDK row of 7.2: the target is never twin-prefixed
def ctor(cls, this, *args): return callx(f"rv.{cls}#<init>(" + "".join(SIGS[cls]) + ")V", ld(this), *args, dispatch="exact")
def asgc(x, target, *args, dispatch=None): return asg(x, callx(target, *args, dispatch=dispatch))
def P(n, t, nullable=False, unsigned=False): return {"name": n, "type": t, "nullable": nullable, "unsigned": unsigned}
def MARK(n="marker"): return {"name": n, "type": "Ljava/lang/Object;", "nullable": False, "unsigned": False, "kind": "marker"}
def R(t, nullable=False, unsigned=False): return {"type": t, "nullable": nullable, "unsigned": unsigned}


# the classes, by their twin-free names; the generator prefixes the twin (rv.CtlS, rv.PlantS): a constructor is a method of its
# class, and a planted class or variant must belong to one twin
SIGS = {"A": ["I"], "B": ["I"], "Base": ["I"], "NHold": ["I"], "UBox": ["I", "B"]}
S, A, B, BASE, NHOLD, UBOX = "Lrv/S;", "Lrv/A;", "Lrv/B;", "Lrv/Base;", "Lrv/NHold;", "Lrv/UBox;"
CLASSES = [
    # a closed tree of two variants (2.6.1): the root S, the variants A (field v) and B (field w)
    {"name": "rv.S", "kind": "abstract", "super": "java.lang.Object", "fields": [], "sealed": True, "permitted": ["rv.A", "rv.B"]},
    {"name": "rv.A", "kind": "final", "super": "rv.S", "fields": [{"name": "v", "type": "I", "final": False, "nullable": False, "unsigned": False}]},
    {"name": "rv.B", "kind": "final", "super": "rv.S", "fields": [{"name": "w", "type": "I", "final": False, "nullable": False, "unsigned": False}]},
    # a leaf class (M4) whose instance methods are called with `cha`
    {"name": "rv.Base", "kind": "class", "super": "java.lang.Object", "fields": [{"name": "s", "type": "I", "final": False, "nullable": False, "unsigned": False}]},
    # a nullable array field
    {"name": "rv.NHold", "kind": "final", "super": "java.lang.Object", "fields": [{"name": "p", "type": "[I", "final": False, "nullable": True, "unsigned": False}]},
    # unsigned fields of two widths
    {"name": "rv.UBox", "kind": "final", "super": "java.lang.Object", "fields": [
        {"name": "u", "type": "I", "final": False, "nullable": False, "unsigned": True},
        {"name": "b", "type": "B", "final": False, "nullable": False, "unsigned": True}]},
    # the exhaustive chain's default arm throws this library exception (2.6.1, KS4); its record is not twin-prefixed
    {"name": "kotlin.NoWhenBranchMatchedException", "kind": "class", "super": "java.lang.RuntimeException", "fields": []},
]
# the extracted constants (2.7) of the twin's holder rv.<Twin>K: a scalar int, a negative long, a negative byte, two int
# tables and a table of rows
CONSTANTS = [
    {"class": "rv.K", "name": "K", "type": "I", "value": "3"},
    {"class": "rv.K", "name": "N", "type": "J", "value": "-7"},
    {"class": "rv.K", "name": "B", "type": "B", "value": "-5"},
    {"class": "rv.K", "name": "T", "type": "[I", "root": 0, "arrays": [{"id": 0, "type": "[I", "elements": ["2", "3", "5", "7"]}]},
    {"class": "rv.K", "name": "T2", "type": "[I", "root": 0, "arrays": [{"id": 0, "type": "[I", "elements": ["11", "13"]}]},
    {"class": "rv.K", "name": "M", "type": "[[I", "root": 2, "arrays": [
        {"id": 0, "type": "[I", "elements": ["1", "2"]}, {"id": 1, "type": "[I", "elements": ["3", "4"]}, {"id": 2, "type": "[[I", "elements": [0, 1]}]},
]
MATH, INT, LONG, ARR, SYS = "java.lang.Math#", "java.lang.Integer#", "java.lang.Long#", "java.util.Arrays#", "java.lang.System#"
NWB = "kotlin.NoWhenBranchMatchedException"


def method(cls, name, sig, params, ret_ty, body, types, ctor_of=None):
    """`types` gives each local's type; the locals are listed in the order of their first assignment (V-LOC-1). `ctor_of` names the
    class of an instance method (the name `init` is its constructor)."""
    def fix(v):
        if isinstance(v, dict):
            out = {}
            for k, x in v.items():
                if k == "target" and isinstance(x, str) and x.startswith("#"):
                    x = f"rv.{cls}{x}".replace("Lrv/", f"Lrv/{cls}")
                elif k == "target" and isinstance(x, str) and x.startswith("rv."):
                    x = x.replace("rv.", f"rv.{cls}", 1).replace("Lrv/", f"Lrv/{cls}")
                elif k in ("class", "type") and isinstance(x, str):
                    x = x.replace("rv.", f"rv.{cls}").replace("Lrv/", f"Lrv/{cls}")
                else:
                    x = fix(x)
                out[k] = x
            return out
        if isinstance(v, list):
            return [fix(x) for x in v]
        return v
    order = []

    def walk(stmts):
        for s in stmts:
            if s["k"] == "assign" and s["local"] not in order and s["local"] not in {p["name"] for p in params}:
                order.append(s["local"])
            for key in ("then", "else", "body", "default"):
                if key in s and isinstance(s[key], list):
                    walk(s[key])
    walk(body)
    owner = f"rv.{cls}{ctor_of}" if ctor_of else f"rv.{cls}"
    sig = sig.replace("Lrv/", f"Lrv/{cls}")
    mid = f"{owner}#{'<init>' if name == 'init' else name}{sig}"
    return {"id": mid, "compiler": "kotlinc", "params": fix(params), "ret": fix(ret_ty if isinstance(ret_ty, dict) else R(ret_ty)),
            "locals": [{"name": n, "type": fix({"type": types[n]})["type"]} for n in order], "body": fix(body)}


def K(n, t): return static("rv.K", n, t)


A1 = [P("a", "[I")]
# (name, signature, params, return, body, local types[, constructor's class]); every local assigned before it is read (V-USE-2);
# a check before each heap access and allocation (V-NN-1, V-NEW-1); a narrow parameter copied at statement 0 (L7).
SHAPES = [
    # ---- static places (2.7): a scalar, a negative long, a byte widened at its read, a table, a table of rows ----
    ("rdK", "(I)I", [P("i", "I")], "I", [asg("t", ldp(K("K", "I"))), ret(bi("iadd", ld("t"), ld("i")))], {"t": "I"}),
    ("rdN", "(J)J", [P("a", "J")], "J", [asg("t", ldp(K("N", "J"))), ret(bi("ladd", ld("t"), ld("a")))], {"t": "J"}),
    ("rdB", "(I)I", [P("i", "I")], "I", [asg("t", ldp(K("B", "B"))), ret(bi("imul", ld("t"), ld("i")))], {"t": "I"}),
    ("rdT", "(I)I", [P("i", "I")], "I",
     [asg("t", ldp(K("T", "[I"))), nn("t"), ci("t", ld("i")), asg("x", ldp(elem("t", ld("i")))), ret(ld("x"))], {"t": "[I", "x": "I"}),
    ("rdM", "(II)I", [P("i", "I"), P("j", "I")], "I",
     [asg("m", ldp(K("M", "[[I"))), nn("m"), ci("m", ld("i")), asg("r", ldp(elem("m", ld("i")))), nn("r"), ci("r", ld("j")),
      asg("x", ldp(elem("r", ld("j")))), ret(ld("x"))], {"m": "[[I", "r": "[I", "x": "I"}),
    # the Slot shape (design F23): k() reads T[1] after g(), whose callee only reads; kw() after a callee that writes its parameter
    ("g", "()I", [], "I", [asg("t", ldp(K("T", "[I"))), nn("t"), ci("t", c("I", 1)), asg("x", ldp(elem("t", c("I", 1)))), ret(ld("x"))], {"t": "[I", "x": "I"}),
    ("k", "()I", [], "I",
     [asgc("a", "#g()I"), asg("t", ldp(K("T", "[I"))), nn("t"), ci("t", c("I", 1)), asg("y", ldp(elem("t", c("I", 1)))), ret(bi("iadd", bi("imul", ld("a"), c("I", 100)), ld("y")))],
     {"a": "I", "t": "[I", "y": "I"}),
    ("w", "([I)V", A1, "V", [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), c("I", 9)), retv()], {}),
    ("kw", "([I)I", A1, "I",
     [callx("#w([I)V", ld("a")), asg("t", ldp(K("T", "[I"))), nn("t"), ci("t", c("I", 1)), asg("y", ldp(elem("t", c("I", 1)))),
      nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))), ret(bi("iadd", bi("imul", ld("x"), c("I", 100)), ld("y")))], {"t": "[I", "y": "I", "x": "I"}),
    # a slot-rooted scalar array passed to a callee that reads its parameter (covered); beside a parameter it may alias (both sides
    # of `unshared`'s part 2 and the callee's `disjoint`)
    ("rdA", "([II)I", [P("a", "[I"), P("i", "I")], "I", [nn("a"), ci("a", ld("i")), asg("x", ldp(elem("a", ld("i")))), ret(ld("x"))], {"x": "I"}),
    ("passT", "(I)I", [P("i", "I")], "I", [asg("t", ldp(K("T", "[I"))), asgc("x", "#rdA([II)I", ld("t"), ld("i")), ret(ld("x"))], {"t": "[I", "x": "I"}),
    ("two", "([I[II)I", [P("a", "[I"), P("b", "[I"), P("i", "I")], "I",
     [nn("a"), ci("a", ld("i")), asg("x", ldp(elem("a", ld("i")))), nn("b"), ci("b", ld("i")), asg("y", ldp(elem("b", ld("i")))),
      ret(bi("iadd", bi("imul", ld("x"), c("I", 10)), ld("y")))], {"x": "I", "y": "I"}),
    ("passBoth", "([II)I", [P("a", "[I"), P("i", "I")], "I",
     [asg("t", ldp(K("T", "[I"))), asgc("r", "#two([I[II)I", ld("t"), ld("a"), ld("i")), ret(ld("r"))], {"t": "[I", "r": "I"}),
    # ---- the overlap shapes (design section 9, F20): uncovered, their callers with them ----
    ("twoSlots", "(I)I", [P("i", "I")], "I",
     [asg("t", ldp(K("T", "[I"))), asg("u", ldp(K("T2", "[I"))), asgc("r", "#two([I[II)I", ld("t"), ld("u"), ld("i")), ret(ld("r"))], {"t": "[I", "u": "[I", "r": "I"}),
    ("twoLoads", "(I)I", [P("i", "I")], "I",
     [asg("t", ldp(K("T", "[I"))), asg("u", ldp(K("T", "[I"))), asgc("r", "#two([I[II)I", ld("t"), ld("u"), ld("i")), ret(ld("r"))], {"t": "[I", "u": "[I", "r": "I"}),
    ("rowRd", "([[II)I", [P("m", "[[I"), P("i", "I")], "I",
     [nn("m"), ci("m", ld("i")), asg("r", ldp(elem("m", ld("i")))), nn("r"), ci("r", c("I", 0)), asg("x", ldp(elem("r", c("I", 0)))), ret(ld("x"))], {"r": "[I", "x": "I"}),
    ("slotRef", "(I)I", [P("i", "I")], "I", [asg("m", ldp(K("M", "[[I"))), asgc("r", "#rowRd([[II)I", ld("m"), ld("i")), ret(ld("r"))], {"m": "[[I", "r": "I"}),
    ("g2", "([I)I", A1, "I",
     [nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))), asg("u", ldp(K("T2", "[I"))), nn("u"), ci("u", c("I", 0)),
      asg("y", ldp(elem("u", c("I", 0)))), ret(bi("iadd", ld("x"), ld("y")))], {"x": "I", "u": "[I", "y": "I"}),
    ("slotReader", "()I", [], "I", [asg("t", ldp(K("T", "[I"))), asgc("r", "#g2([I)I", ld("t")), ret(ld("r"))], {"t": "[I", "r": "I"}),
    ("callOverlap", "(I)I", [P("i", "I")], "I", [asgc("r", "#twoSlots(I)I", ld("i")), ret(ld("r"))], {"r": "I"}),
    # ---- JDK rows (7.2): scalar rows at their boundaries, the unsigned rows, fill, copyOf, arraycopy ----
    ("absI", "(I)I", [P("x", "I")], "I", [asgc("t", MATH + "abs(I)I", ld("x")), ret(ld("t"))], {"t": "I"}),
    ("minMax", "(II)I", [P("a", "I"), P("b", "I")], "I",
     [asgc("t", MATH + "min(II)I", ld("a"), ld("b")), asgc("u", MATH + "max(II)I", ld("a"), ld("b")), ret(bi("isub", ld("t"), ld("u")))], {"t": "I", "u": "I"}),
    ("bits", "(I)I", [P("x", "I")], "I",
     [asgc("t", INT + "bitCount(I)I", ld("x")), asgc("u", INT + "numberOfLeadingZeros(I)I", ld("x")), asgc("v", INT + "numberOfTrailingZeros(I)I", ld("x")),
      ret(bi("iadd", bi("imul", ld("t"), c("I", 10000)), bi("iadd", bi("imul", ld("u"), c("I", 100)), ld("v"))))], {"t": "I", "u": "I", "v": "I"}),
    ("rotR", "(II)I", [P("x", "I"), P("n", "I")], "I", [asgc("t", INT + "rotateRight(II)I", ld("x"), ld("n")), ret(ld("t"))], {"t": "I"}),
    ("rotL", "(JI)J", [P("x", "J"), P("n", "I")], "J", [asgc("t", LONG + "rotateLeft(JI)J", ld("x"), ld("n")), ret(ld("t"))], {"t": "J"}),
    ("bitsL", "(J)I", [P("x", "J")], "I",
     [asgc("t", LONG + "bitCount(J)I", ld("x")), asgc("u", LONG + "numberOfLeadingZeros(J)I", ld("x")), asgc("v", LONG + "numberOfTrailingZeros(J)I", ld("x")),
      ret(bi("iadd", bi("imul", ld("t"), c("I", 10000)), bi("iadd", bi("imul", ld("u"), c("I", 100)), ld("v"))))], {"t": "I", "u": "I", "v": "I"}),
    ("absL", "(J)J", [P("x", "J")], "J", [asgc("t", MATH + "abs(J)J", ld("x")), ret(ld("t"))], {"t": "J"}),
    ("divU", "(II)I", [P("a", "I", unsigned=True), P("b", "I", unsigned=True)], R("I", unsigned=True),
     [asgc("t", INT + "divideUnsigned(II)I", ld("a"), ld("b")), ret(ld("t"))], {"t": "I"}),
    ("remU", "(II)I", [P("a", "I", unsigned=True), P("b", "I", unsigned=True)], R("I", unsigned=True),
     [asgc("t", INT + "remainderUnsigned(II)I", ld("a"), ld("b")), ret(ld("t"))], {"t": "I"}),
    ("ltU", "(II)Z", [P("a", "I", unsigned=True), P("b", "I", unsigned=True)], "Z",
     [asgc("t", INT + "compareUnsigned(II)I", ld("a"), ld("b")), ite("icmplt", ld("t"), c("I", 0), [asg("s", c("I", 1))], [asg("s", c("I", 0))]), ret(cv("toBool", ld("s")))],
     {"t": "I", "s": "I"}),
    ("uMax", "(II)I", [P("a", "I", unsigned=True), P("b", "I", unsigned=True)], R("I", unsigned=True),
     [asgc("t", INT + "compareUnsigned(II)I", ld("a"), ld("b")), ite("icmpgt", ld("t"), c("I", 0), [asg("s", ld("a"))], [asg("s", ld("b"))]), ret(ld("s"))], {"t": "I", "s": "I"}),
    ("toUL", "(I)J", [P("a", "I", unsigned=True)], R("J", unsigned=True), [asgc("t", INT + "toUnsignedLong(I)J", ld("a")), ret(ld("t"))], {"t": "J"}),
    ("divUL", "(JJ)J", [P("a", "J", unsigned=True), P("b", "J", unsigned=True)], R("J", unsigned=True),
     [asgc("t", LONG + "divideUnsigned(JJ)J", ld("a"), ld("b")), ret(ld("t"))], {"t": "J"}),
    ("remUL", "(JJ)J", [P("a", "J", unsigned=True), P("b", "J", unsigned=True)], R("J", unsigned=True),
     [asgc("t", LONG + "remainderUnsigned(JJ)J", ld("a"), ld("b")), ret(ld("t"))], {"t": "J"}),
    ("cmpUL", "(JJ)I", [P("a", "J", unsigned=True), P("b", "J", unsigned=True)], "I", [asgc("t", LONG + "compareUnsigned(JJ)I", ld("a"), ld("b")), ret(ld("t"))], {"t": "I"}),
    ("uintCtor", "(I)I", [P("x", "I")], R("I", unsigned=True), [asgc("t", "kotlin.UInt#constructor-impl(I)I", ld("x")), ret(ld("t"))], {"t": "I"}),
    ("ulongCtor", "(J)J", [P("x", "J")], R("J", unsigned=True), [asgc("t", "kotlin.ULong#constructor-impl(J)J", ld("x")), ret(ld("t"))], {"t": "J"}),
    ("uintCmp", "(II)I", [P("a", "I", unsigned=True), P("b", "I", unsigned=True)], "I", [asgc("t", "kotlin.UnsignedKt#uintCompare(II)I", ld("a"), ld("b")), ret(ld("t"))], {"t": "I"}),
    ("ulongCmp", "(JJ)I", [P("a", "J", unsigned=True), P("b", "J", unsigned=True)], "I", [asgc("t", "kotlin.UnsignedKt#ulongCompare(JJ)I", ld("a"), ld("b")), ret(ld("t"))], {"t": "I"}),
    ("kCmp", "(II)I", [P("a", "I"), P("b", "I")], "I", [asgc("t", "kotlin.jvm.internal.Intrinsics#compare(II)I", ld("a"), ld("b")), ret(ld("t"))], {"t": "I"}),
    ("fillDirect", "([II)I", [P("a", "[I"), P("v", "I")], "I",
     [nn("a"), jdk(ARR + "fill([II)V", ld("a"), ld("v")), nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))), ret(ld("x"))], {"x": "I"}),
    ("fillB7", "([B)I", [P("a", "[B")], "I",
     [nn("a"), jdk(ARR + "fill([BB)V", ld("a"), c("I", 7)), nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))), ret(ld("x"))], {"x": "I"}),
    ("fillL", "([JJ)V", [P("a", "[J"), P("v", "J")], "V", [nn("a"), jdk(ARR + "fill([JJ)V", ld("a"), ld("v")), retv()], {}),
    ("callFillL", "([JJ)J", [P("a", "[J"), P("v", "J")], "J",
     [callx("#fillL([JJ)V", ld("a"), ld("v")), nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))), ret(ld("x"))], {"x": "J"}),
    ("callCopy", "([II)I", [P("a", "[I"), P("n", "I")], "I",
     [nn("a"), asgc("t", ARR + "copyOf([II)[I", ld("a"), ld("n")), nn("t"), ci("t", c("I", 0)), asg("x", ldp(elem("t", c("I", 0)))),
      nn("a"), ci("a", c("I", 0)), asg("y", ldp(elem("a", c("I", 0)))), ret(bi("iadd", bi("imul", ld("x"), c("I", 10)), bi("iadd", bi("imul", alen("t"), c("I", 100)), ld("y"))))],
     {"t": "[I", "x": "I", "y": "I"}),
    ("copyB", "([BI)[B", [P("a", "[B"), P("n", "I")], "[B", [nn("a"), asgc("t", ARR + "copyOf([BI)[B", ld("a"), ld("n")), ret(ld("t"))], {"t": "[B"}),
    ("cp", "([I[II)V", [P("a", "[I"), P("b", "[I"), P("n", "I")], "V", [nn("a"), nn("b"), jdk(SYS + "arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", ld("a"), c("I", 0), ld("b"), c("I", 0), ld("n")), retv()], {}),
    ("callCp", "([I[II)I", [P("a", "[I"), P("b", "[I"), P("n", "I")], "I",
     [callx("#cp([I[II)V", ld("a"), ld("b"), ld("n")), nn("b"), ci("b", c("I", 0)), asg("x", ldp(elem("b", c("I", 0)))), ret(ld("x"))], {"x": "I"}),
    ("shift", "([II)V", [P("a", "[I"), P("n", "I")], "V", [nn("a"), jdk(SYS + "arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", ld("a"), c("I", 0), ld("a"), c("I", 1), ld("n")), retv()], {}),
    ("callShift", "([II)I", [P("a", "[I"), P("n", "I")], "I",
     [callx("#shift([II)V", ld("a"), ld("n")), nn("a"), ci("a", c("I", 1)), asg("x", ldp(elem("a", c("I", 1)))), ret(ld("x"))], {"x": "I"}),
    # ---- dispatch by hierarchy: a leaf class, its constructor, two instance methods, `cha` calls on a parameter and on a fresh object ----
    ("init", "(I)V", [P("this", BASE), P("s", "I")], "V", [nn("this"), store(field("this", "rv.Base", "s"), ld("s")), retv()], {}, "Base"),
    ("area", "()I", [P("this", BASE)], "I", [nn("this"), asg("t", ldp(field("this", "rv.Base", "s"))), ret(bi("imul", ld("t"), ld("t")))], {"t": "I"}, "Base"),
    ("perim", "()I", [P("this", BASE)], "I", [nn("this"), asg("t", ldp(field("this", "rv.Base", "s"))), ret(bi("imul", ld("t"), c("I", 4)))], {"t": "I"}, "Base"),
    # (both callers also call perim, so the model defines it before them: the cha-target plant runs perim in area's place)
    ("areaOf", f"({BASE})I", [P("b", BASE)], "I",
     [nn("b"), asgc("r", "rv.Base#area()I", ld("b"), dispatch="cha"), nn("b"), asgc("p", "rv.Base#perim()I", ld("b"), dispatch="cha"),
      ret(bi("iadd", bi("imul", ld("r"), c("I", 1000)), ld("p")))], {"r": "I", "p": "I"}),
    ("areaNew", "(I)I", [P("s", "I")], "I",
     [asg("t", new("rv.Base")), ctor("Base", "t", ld("s")), nn("t"), asgc("r", "rv.Base#area()I", ld("t"), dispatch="cha"), nn("t"),
      asgc("p", "rv.Base#perim()I", ld("t"), dispatch="cha"), ret(bi("iadd", bi("imul", ld("r"), c("I", 1000)), ld("p")))], {"t": BASE, "r": "I", "p": "I"}),
    # ---- nullable boundaries: a parameter, a return, a field ----
    ("nullOr", "([II)I", [P("a", "[I", nullable=True), P("d", "I")], "I",
     [ifnull("notnull", ld("a"), [nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))), asg("s", ld("x"))], [asg("s", ld("d"))]), ret(ld("s"))], {"x": "I", "s": "I"}),
    ("nullRet", "(I)[I", [P("n", "I")], R("[I", nullable=True),
     [ite("icmplt", ld("n"), c("I", 0), [ret(null("[I"))], []), cns(ld("n")), asg("t", newarr("[I", ld("n"))), ret(ld("t"))], {"t": "[I"}),
    ("callNullRet", "(I)I", [P("n", "I")], "I",
     [asgc("t", "#nullRet(I)[I", ld("n")), ifnull("isnull", ld("t"), [ret(c("I", -1))], []), nn("t"), ret(alen("t"))], {"t": "[I"}),
    ("init", "(I)V", [P("this", NHOLD), P("n", "I")], "V",
     [ite("icmplt", ld("n"), c("I", 0), [nn("this"), store(field("this", "rv.NHold", "p"), null("[I"))],
          [cns(ld("n")), asg("t", newarr("[I", ld("n"))), nn("this"), store(field("this", "rv.NHold", "p"), ld("t"))]), retv()], {"t": "[I"}, "NHold"),
    ("getLen", f"({NHOLD})I", [P("h", NHOLD)], "I",
     [nn("h"), asg("t", ldp(field("h", "rv.NHold", "p"))), ifnull("isnull", ld("t"), [ret(c("I", 0))], []), nn("t"), ret(alen("t"))], {"t": "[I"}),
    ("mkHold", "(I)I", [P("n", "I")], "I",
     [asg("t", new("rv.NHold")), ctor("NHold", "t", ld("n")), asgc("r", f"#getLen({NHOLD})I", ld("t")), ret(ld("r"))], {"t": NHOLD, "r": "I"}),
    # ---- unsigned boundaries: a byte widened then masked (the named plant), a short, an unsigned shift, unsigned fields ----
    ("ubToInt", "(B)I", [P("a", "B", unsigned=True)], "I", [asg("a_1", cv("ofByte", ld("a"))), ret(bi("iand", ld("a_1"), c("I", 255)))], {"a_1": "I"}),
    ("usToInt", "(S)I", [P("a", "S", unsigned=True)], "I", [asg("a_1", cv("ofShort", ld("a"))), ret(bi("iand", ld("a_1"), c("I", 65535)))], {"a_1": "I"}),
    ("uHalf", "(I)I", [P("a", "I", unsigned=True)], R("I", unsigned=True), [ret(bi("iushr", ld("a"), c("I", 1)))], {}),
    ("init", "(IB)V", [P("this", UBOX), P("u", "I", unsigned=True), P("b", "B", unsigned=True)], "V",
     [asg("b_1", cv("ofByte", ld("b"))), nn("this"), store(field("this", "rv.UBox", "u"), ld("u")), nn("this"), store(field("this", "rv.UBox", "b"), ld("b_1")), retv()], {"b_1": "I"}, "UBox"),
    ("getU", f"({UBOX})I", [P("h", UBOX)], R("I", unsigned=True), [nn("h"), asg("t", ldp(field("h", "rv.UBox", "u"))), ret(ld("t"))], {"t": "I"}),
    ("getB", f"({UBOX})I", [P("h", UBOX)], "I", [nn("h"), asg("t", ldp(field("h", "rv.UBox", "b"))), ret(bi("iand", ld("t"), c("I", 255)))], {"t": "I"}),
    ("mkUBox", "(IB)I", [P("u", "I", unsigned=True), P("b", "B", unsigned=True)], "I",
     [asg("b_1", cv("ofByte", ld("b"))), asg("t", new("rv.UBox")), ctor("UBox", "t", ld("u"), ld("b_1")), asgc("r", f"#getB({UBOX})I", ld("t")), asgc("q", f"#getU({UBOX})I", ld("t")),
      ret(bi("iadd", bi("imul", ld("r"), c("I", 1000)), ld("q")))], {"b_1": "I", "t": UBOX, "r": "I", "q": "I"}),
    # ---- marker helpers (2.3, L40): a scalar helper, a helper writing its array parameter, a helper reading a static ----
    ("mask$default", "(ILjava/lang/Object;)I", [P("x", "I"), MARK()], "I", [ret(bi("iand", ld("x"), c("I", 255)))], {}),
    ("useMask", "(I)I", [P("x", "I")], "I", [asgc("r", "#mask$default(ILjava/lang/Object;)I", ld("x")), ret(ld("r"))], {"r": "I"}),
    ("fill$default", "([ILjava/lang/Object;)V", [P("a", "[I"), MARK()], "V", [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), c("I", 7)), retv()], {}),
    ("fillUse", "([I)I", A1, "I",
     [callx("#fill$default([ILjava/lang/Object;)V", ld("a")), nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))), ret(ld("x"))], {"x": "I"}),
    ("rdK$default", "(ILjava/lang/Object;)I", [P("i", "I"), MARK()], "I", [asg("t", ldp(K("K", "I"))), ret(bi("imul", ld("t"), ld("i")))], {"t": "I"}),
    ("useRdK", "(I)I", [P("i", "I")], "I", [asgc("r", "#rdK$default(ILjava/lang/Object;)I", ld("i")), ret(ld("r"))], {"r": "I"}),
    ("len$default", "([ILjava/lang/Object;)I", [P("a", "[I"), MARK()], "I", [nn("a"), ret(alen("a"))], {}),
    ("useLen", "([I)I", A1, "I", [asgc("r", "#len$default([ILjava/lang/Object;)I", ld("a")), ret(ld("r"))], {"r": "I"}),
    # ---- closed trees (2.6.1, 3.2.4, 3.3 narrow): the exhaustive chain over A and B with its default arm, on a non-null subject
    # (`tag`, the default dead) and on a nullable one (`tagN`, the default reached by null); a lone test; the variants injected ----
    ("init", "(I)V", [P("this", A), P("v", "I")], "V", [nn("this"), store(field("this", "rv.A", "v"), ld("v")), retv()], {}, "A"),
    ("init", "(I)V", [P("this", B), P("w", "I")], "V", [nn("this"), store(field("this", "rv.B", "w"), ld("w")), retv()], {}, "B"),
    ("tag", f"({S})I", [P("s", S)], "I",
     [nn("s"),
      ite("icmpne", test("rv.A", ld("s")), c("I", 0),
          [nar("x", "s"), nn("x"), asg("v", ldp(field("x", "rv.A", "v"))), ret(ld("v"))],
          [ite("icmpne", test("rv.B", ld("s")), c("I", 0),
               [nar("y", "s"), nn("y"), asg("w", ldp(field("y", "rv.B", "w"))), ret(bi("imul", ld("w"), c("I", 10)))],
               [throw(NWB)])])],
     {"x": A, "v": "I", "y": B, "w": "I"}),
    ("tagN", f"({S})I", [P("s", S, nullable=True)], "I",
     [ite("icmpne", test("rv.A", ld("s")), c("I", 0),
          [nar("x", "s"), nn("x"), asg("v", ldp(field("x", "rv.A", "v"))), ret(ld("v"))],
          [ite("icmpne", test("rv.B", ld("s")), c("I", 0),
               [nar("y", "s"), nn("y"), asg("w", ldp(field("y", "rv.B", "w"))), ret(bi("imul", ld("w"), c("I", 10)))],
               [throw(NWB)])])],
     {"x": A, "v": "I", "y": B, "w": "I"}),
    ("isA", f"({S})I", [P("s", S, nullable=True)], "I", [ret(test("rv.A", ld("s")))], {}),
    ("isB", f"({S})I", [P("s", S, nullable=True)], "I", [ret(test("rv.B", ld("s")))], {}),
    ("mkA", "(I)I", [P("v", "I")], "I",
     [asg("t", new("rv.A")), ctor("A", "t", ld("v")), asg("s", ld("t")), asgc("r", f"#tag({S})I", ld("s")), ret(ld("r"))], {"t": A, "s": S, "r": "I"}),
    ("mkB", "(I)I", [P("w", "I")], "I",
     [asg("t", new("rv.B")), ctor("B", "t", ld("w")), asg("s", ld("t")), asgc("r", f"#tagN({S})I", ld("s")), ret(ld("r"))], {"t": B, "s": S, "r": "I"}),
    ("tagNull", "()I", [], "I", [asg("s", null(S)), asgc("r", f"#tagN({S})I", ld("s")), ret(ld("r"))], {"s": S, "r": "I"}),
]
UNCOVERED = ["twoSlots(I)I", "twoLoads(I)I", "slotRef(I)I", "callOverlap(I)I"]   # accepted, no theorem (call.overlap)
REFUSED = ["slotReader()I"]                                                     # the checker's ALIAS_ARGS: the callee reads a table
GATE = {"Ctl": ["rdT", "k", "passBoth", "tagN", "useMask"],
        "Plant": ["ubToInt", "rdM", "divU", "ltU", "tagN", "fillUse", "areaOf", "nullOr"]}


def classes(cls):
    out = []
    for rec in CLASSES:
        r = json.loads(json.dumps(rec))
        if r["name"].startswith("rv."):
            r["name"] = r["name"].replace("rv.", f"rv.{cls}")
            if r["super"].startswith("rv."): r["super"] = r["super"].replace("rv.", f"rv.{cls}")
            if "permitted" in r: r["permitted"] = [p.replace("rv.", f"rv.{cls}") for p in r["permitted"]]
            for f in r["fields"]: f["type"] = f["type"].replace("Lrv/", f"Lrv/{cls}")
        elif cls != "Ctl":
            continue  # the library exception's record is written once
        out.append(r)
    return out


def constants(cls):
    out = []
    for rec in CONSTANTS:
        r = json.loads(json.dumps(rec))
        r["class"] = r["class"].replace("rv.", f"rv.{cls}")
        out.append(r)
    return out


def main():
    gate = sys.argv[1] == "--gate"
    methods, recs, consts = [], [], []
    for cls in ("Ctl", "Plant"):
        for shape in SHAPES:
            if gate and shape[0] not in GATE[cls]:
                continue
            m = method(cls, *shape)
            methods.append(m)
            # a marker helper is in the gate part exactly when its caller is: it has no record of its own
        if gate:
            # the subset's transitive callees (helpers, instance methods, constructors) come along: a call names a method of the document
            while True:
                text = json.dumps(methods)
                have = {m["id"] for m in methods}
                more = [method(cls, *shape) for shape in SHAPES if method(cls, *shape)["id"] not in have and f'"target": "{method(cls, *shape)["id"]}"' in text]
                if not more:
                    break
                methods += more
        recs += classes(cls)
        consts += constants(cls)
    methods.sort(key=lambda m: m["id"])
    text = json.dumps(methods)
    recs = sorted((r for r in recs if f'"{r["name"]}"' in text or f'"L{r["name"].replace(".", "/")};"' in text
                   or any(f'"{r["name"]}"' in json.dumps(o) for o in recs if o.get("sealed") and f'"L{o["name"].replace(".", "/")};"' in text)),
                  key=lambda r: r["name"])
    consts = sorted((k for k in consts if f'"class": "{k["class"]}", "name": "{k["name"]}"' in text), key=lambda k: (k["class"], k["name"], k["type"]))
    doc = {"schema": "achates-ir/0.1", "methods": methods}
    if recs:
        doc["classes"] = recs
    if consts:
        doc["constants"] = consts
    with open(sys.argv[-1], "w") as out:
        json.dump(doc, out, indent=1)
        out.write("\n")


main()
