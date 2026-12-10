#!/usr/bin/env python3
"""The hand-written IR documents of the M4-T4a review set, from a small DSL over the nodes of docs/ir-spec.md section 3.

    tools/mkdocs.py <out dir>      writes <stem>.ir.json (and <stem>.facts.json where a document asks for rejections)

Each document is the IR that docs/ir-spec.md section 6 asks the lifter to write for the Java source under java/<stem>/ (javac
--release 21 -g), derived by hand from the rules L1 to L35 and the shapes of the m4-* examples of section 11, with the
structurer's forms of section 13 for the loops; four (NewUnkept, TypesOrder, TypesOrderArr, TypesOrderArr2) have no source: they
are shapes the IR allows and javac does not write. run.sh re-derives the files and compares them with documents/ byte for byte.
"""
import json, os, sys

# ----------------------------------------------------------------------------- the DSL
def ld(name): return {"k": "load", "place": {"k": "local", "name": name}}
def c(v, t="I"): return {"k": "const", "type": t, "value": str(v)}
def cnull(t): return {"k": "const", "type": t, "value": "null"}
def fld(base, cls, name): return {"k": "field", "base": {"k": "local", "name": base}, "class": cls, "name": name}
def elem(a, i): return {"k": "elem", "array": {"k": "local", "name": a}, "index": i}
def ldp(place): return {"k": "load", "place": place}
def new(cls): return {"k": "new", "class": cls}
def newarray(t, n): return {"k": "newarray", "type": t, "length": n}
def multi(t, ns): return {"k": "multianewarray", "type": t, "lengths": ns}
def bin(op, l, r): return {"k": "binop", "op": op, "left": l, "right": r}
def un(op, a): return {"k": "unop", "op": op, "arg": a}
def conv(op, a): return {"k": "conv", "op": op, "arg": a}
def cmp(op, l, r): return {"k": "cmp", "op": op, "left": l, "right": r}
def nullcmp(op, a): return {"k": "nullcmp", "op": op, "arg": a}
def alen(a): return {"k": "alen", "array": {"k": "local", "name": a}}
def callnode(target, args, dispatch=None):
    n = {"k": "call", "target": target, "args": args}
    if dispatch: n["dispatch"] = dispatch
    return n

def L(n, line):
    if line is not None: n["line"] = line
    return n
def assign(x, v, line=None): return L({"k": "assign", "local": x, "value": v}, line)
def store(place, v, line=None): return L({"k": "store", "place": place, "value": v}, line)
def call(target, args, dispatch=None, line=None): return L(callnode(target, args, dispatch), line)
def callv(x, target, args, dispatch=None, line=None): return assign(x, callnode(target, args, dispatch), line)
def ret(v=None, line=None): return L({"k": "return"} if v is None else {"k": "return", "value": v}, line)
def throw(cls, line=None): return L({"k": "throw", "class": cls}, line)
def nn(x, line=None): return L({"k": "check.nonnull", "place": {"k": "local", "name": x}}, line)
def idx(a, i, line=None): return L({"k": "check.index", "array": {"k": "local", "name": a}, "index": i}, line)
def newsize(n, line=None): return L({"k": "check.newsize", "length": n}, line)
def divisor(e, line=None): return L({"k": "check.divisor", "divisor": e}, line)
def iff(cond, then, els, line=None): return L({"k": "if", "cond": cond, "then": then, "else": els}, line)
def switch(sel, cases, default, line=None): return L({"k": "switch", "selector": sel, "cases": cases, "default": default}, line)
def case(keys, body): return {"keys": [str(k) for k in keys], "body": body}
def loop(i, body): return {"k": "loop", "id": i, "body": body}
def block(i, body): return {"k": "block", "id": i, "body": body}
def brk(t): return {"k": "break", "target": t}
def cont(t): return {"k": "continue", "target": t}

def param(name, t): return {"name": name, "type": t, "nullable": False, "unsigned": False}
def local(name, t): return {"name": name, "type": t}
def method(id, params, ret, locals, body, outlines=None, compiler="javac"):
    m = {"id": id, "compiler": compiler, "params": [param(n, t) for n, t in params], "ret": {"type": ret, "nullable": False, "unsigned": False},
         "locals": [local(n, t) for n, t in locals], "body": body}
    if outlines: m["outlines"] = outlines
    return m
def refused(id, reasons, compiler="javac"): return {"id": id, "compiler": compiler, "refused": reasons}
def field(name, t, final=False): return {"name": name, "type": t, "final": final, "nullable": False, "unsigned": False}
def cls(name, kind, fields, sup="java.lang.Object"): return {"name": name, "kind": kind, "super": sup, "fields": fields}

def document(methods, classes=None):
    d = {"schema": "achates-ir/0.1", "methods": sorted(methods, key=lambda m: m["id"].encode())}
    if classes: d["classes"] = sorted(classes, key=lambda r: r["name"].encode())
    return d

# ----------------------------------------------------------------------------- the documents
DOCS = {}
FACTS = {}

def this_(cls): return param("this", "L" + cls.replace(".", "/") + ";")
def T(cls): return "L" + cls.replace(".", "/") + ";"

# WriteBack: a write-back through a field step and through a field and an element step (the two shapes of docs/notes/naming-objects-m4/Probe4.lean, as real IR)
qIn, qOut = T("q.In"), T("q.Out")
DOCS["WriteBack"] = document([
    method("q.In#<init>(I)V", [("this", qIn), ("x", "I")], "V", [], [
        nn("this", 4), store(fld("this", "q.In", "x"), ld("x"), 4), ret(line=4)]),
    method("q.In#incr()I", [("this", qIn)], "I", [("t", "I")], [
        nn("this", 5), assign("t", ldp(fld("this", "q.In", "x")), 5),
        nn("this", 5), store(fld("this", "q.In", "x"), bin("iadd", ld("t"), c(1)), 5),
        ret(ld("t"), 5)]),
    method("q.Out#<init>(III)V", [("this", qOut), ("v", "I"), ("n", "I"), ("m", "I")], "V", [("t1", qIn), ("t2", "[[I")], [
        assign("t1", new("q.In"), 11), call("q.In#<init>(I)V", [ld("t1"), ld("v")], "exact", 11),
        nn("this", 11), store(fld("this", "q.Out", "inn"), ld("t1"), 11),
        newsize(ld("n"), 12), newsize(ld("m"), 12), assign("t2", multi("[[I", [ld("n"), ld("m")]), 12),
        nn("this", 12), store(fld("this", "q.Out", "rows"), ld("t2"), 12),
        ret(line=13)]),
    method("q.Out#go(I)I", [("this", qOut), ("i", "I")], "I", [("t1", qIn), ("r", "I"), ("t2", "[[I"), ("row", "[I")], [
        nn("this", 15), assign("t1", ldp(fld("this", "q.Out", "inn")), 15),
        nn("t1", 15), callv("r", "q.In#incr()I", [ld("t1")], "exact", 15),
        nn("this", 16), assign("t2", ldp(fld("this", "q.Out", "rows")), 16),
        nn("t2", 16), idx("t2", ld("i"), 16), assign("row", ldp(elem("t2", ld("i"))), 16),
        call("q.Out#fill([I)V", [ld("row")], None, 17),
        ret(ld("r"), 18)]),
    method("q.Out#fill([I)V", [("a", "[I")], "V", [], [
        nn("a", 21), idx("a", c(0), 21), store(elem("a", c(0)), c(9), 21), ret(line=22)]),
], [cls("q.In", "final", [field("x", "I")]), cls("q.Out", "final", [field("inn", qIn), field("rows", "[[I"), field("n", "J")])])

# CopyOrder: a copy store whose slot's path and value's path both have a field step (finding F1: the order of the two reads)
rV, rX, rW, rU = T("r.V"), T("r.X"), T("r.W"), T("r.U")
DOCS["CopyOrder"] = document([
    method("r.V#<init>(I)V", [("this", rV), ("v", "I")], "V", [], [nn("this", 4), store(fld("this", "r.V", "v"), ld("v"), 4), ret(line=4)]),
    method("r.X#<init>(I)V", [("this", rX), ("b", "I")], "V", [("t1", rV)], [
        assign("t1", new("r.V"), 7), call("r.V#<init>(I)V", [ld("t1"), ld("b")], "exact", 7), nn("this", 7), store(fld("this", "r.X", "b"), ld("t1"), 7), ret(line=7)]),
    method("r.W#<init>(I)V", [("this", rW), ("b", "I")], "V", [("t1", rX)], [
        assign("t1", new("r.X"), 10), call("r.X#<init>(I)V", [ld("t1"), ld("b")], "exact", 10), nn("this", 10), store(fld("this", "r.W", "c"), ld("t1"), 10), ret(line=10)]),
    method("r.U#<init>(I)V", [("this", rU), ("a", "I")], "V", [("t1", rV)], [
        assign("t1", new("r.V"), 13), call("r.V#<init>(I)V", [ld("t1"), ld("a")], "exact", 13), nn("this", 13), store(fld("this", "r.U", "a"), ld("t1"), 13), ret(line=13)]),
    method("r.Ops#cp(Lr/W;Lr/U;)I", [("w", rW), ("u", rU)], "I", [("x", rX), ("t", rV), ("t1", rV), ("t2", "I")], [
        nn("w", 17), assign("x", ldp(fld("w", "r.W", "c")), 17),
        nn("u", 18), assign("t", ldp(fld("u", "r.U", "a")), 18),
        nn("x", 19), store(fld("x", "r.X", "b"), ld("t"), 19),
        nn("x", 20), assign("t1", ldp(fld("x", "r.X", "b")), 20), nn("t1", 20), assign("t2", ldp(fld("t1", "r.V", "v")), 20),
        ret(ld("t2"), 20)]),
], [cls("r.V", "final", [field("v", "I", True)]), cls("r.X", "final", [field("b", rV)]), cls("r.W", "final", [field("c", rX)]), cls("r.U", "final", [field("a", rV)])])

# TypesOrder: an open record (abstract) with a field of an owned class, before the owned classes in document order (finding F4: the search's start and reach)
sA, sB, sC, sD = T("s.A"), T("s.B"), T("s.C"), T("s.D")
DOCS["TypesOrder"] = document([
    method("s.Ops#useA(Ls/A;)I", [("a", sA)], "I", [("t1", "I")], [nn("a", 9), assign("t1", ldp(fld("a", "s.A", "k")), 9), ret(ld("t1"), 9)]),
    method("s.Ops#getB(Ls/B;)I", [("b", sB)], "I", [("t1", sC), ("t2", "I")], [
        nn("b", 10), assign("t1", ldp(fld("b", "s.B", "c")), 10), nn("t1", 10), assign("t2", ldp(fld("t1", "s.C", "v")), 10), ret(ld("t2"), 10)]),
    method("s.Ops#getD(Ls/D;)I", [("d", sD)], "I", [("t1", "I")], [nn("d", 11), assign("t1", ldp(fld("d", "s.D", "w")), 11), ret(ld("t1"), 11)]),
], [cls("s.A", "abstract", [field("d", sD), field("k", "I")]), cls("s.B", "final", [field("c", sC)]), cls("s.C", "final", [field("v", "I")]), cls("s.D", "final", [field("w", "I")])])

# LoopRoot: a loop that carries an object root and writes a field each turn; a loop that writes a field and a parameter's array
tC = T("t.Counter")
DOCS["LoopRoot"] = document([
    method("t.Counter#<init>(I)V", [("this", tC), ("x", "I")], "V", [], [nn("this", 4), store(fld("this", "t.Counter", "x"), ld("x"), 4), ret(line=4)]),
    method("t.Counter#count(I)V", [("this", tC), ("n", "I")], "V", [("i", "I"), ("t1", "I")], [
        assign("i", c(0), 5),
        loop(0, [
            iff(cmp("icmpge", ld("i"), ld("n")), [brk(0)], [], 5),
            nn("this", 5), assign("t1", ldp(fld("this", "t.Counter", "x")), 5),
            nn("this", 5), store(fld("this", "t.Counter", "x"), bin("iadd", ld("t1"), c(1)), 5),
            assign("i", bin("iadd", ld("i"), c(1)), 5)]),
        ret(line=5)]),
    method("t.Counter#sum([I)I", [("this", tC), ("a", "[I")], "I", [("s", "I"), ("i", "I"), ("t1", "I")], [
        assign("s", c(0), 6), assign("i", c(0), 6),
        loop(0, [
            nn("a", 6), iff(cmp("icmpge", ld("i"), alen("a")), [brk(0)], [], 6),
            nn("a", 6), idx("a", ld("i"), 6), assign("t1", ldp(elem("a", ld("i"))), 6),
            assign("s", bin("iadd", ld("s"), ld("t1")), 6),
            nn("this", 6), store(fld("this", "t.Counter", "x"), ld("s"), 6),
            nn("a", 6), idx("a", ld("i"), 6), store(elem("a", ld("i")), c(0), 6),
            assign("i", bin("iadd", ld("i"), c(1)), 6)]),
        ret(ld("s"), 6)]),
    # a loop whose only exit is a return, in a method that writes this: the root is a component, handed back with the value
    method("t.Counter#until(I)I", [("this", tC), ("k", "I")], "I", [("t1", "I"), ("t2", "I")], [
        loop(0, [
            nn("this", 8), assign("t1", ldp(fld("this", "t.Counter", "x")), 8),
            iff(cmp("icmplt", ld("t1"), ld("k")), [], [ret(ld("t1"), 8)], 8),
            nn("this", 8), assign("t2", ldp(fld("this", "t.Counter", "x")), 8),
            nn("this", 8), store(fld("this", "t.Counter", "x"), bin("iadd", ld("t2"), c(1)), 8)])]),
    # a method in a cycle (it calls itself) whose join point is made into a function that takes the root of this (an ordinary def: its code leads into no cycle)
    method("t.Counter#rec(I)V", [("this", tC), ("n", "I")], "V", [("t1", "I")], [
        iff(cmp("icmple", ld("n"), c(0)), [], [
            nn("this", 7), assign("t1", ldp(fld("this", "t.Counter", "x")), 7),
            nn("this", 7), store(fld("this", "t.Counter", "x"), bin("iadd", ld("t1"), c(1)), 7),
            nn("this", 7), call("t.Counter#rec(I)V", [ld("this"), bin("isub", ld("n"), c(1))], "exact", 7)], 7),
        ret(line=7)]),
], [cls("t.Counter", "final", [field("x", "I")])])

# ThrowShapes: a throw as a shared continuation, a loop that only throws or repeats, a throw inside a loop that has a break and a return
uT = T("u.T")
DOCS["ThrowShapes"] = document([
    method("u.T#<init>(I)V", [("this", uT), ("v", "I")], "V", [], [nn("this", 4), store(fld("this", "u.T", "v"), ld("v"), 4), ret(line=4)]),
    method("u.T#bump(Lu/T;I)V", [("t", uT), ("a", "I")], "V", [("s", "I")], [
        iff(cmp("icmple", ld("a"), c(0)), [assign("s", c(2), 7)], [assign("s", c(1), 6)], 5),
        nn("t", 8), store(fld("t", "u.T", "v"), ld("s"), 8),
        throw("java.lang.IllegalStateException", 9)]),
    method("u.T#spin(I)V", [("n", "I")], "V", [("i", "I")], [
        assign("i", c(0), 11),
        loop(0, [
            iff(cmp("icmpgt", ld("i"), ld("n")), [throw("java.lang.IllegalArgumentException", 12)], [], 12),
            assign("i", bin("iadd", ld("i"), c(1)), 13)])]),
    method("u.T#find([II)I", [("a", "[I"), ("k", "I")], "I", [("i", "I"), ("t1", "I"), ("t2", "I")], [
        assign("i", c(0), 15),
        loop(0, [
            nn("a", 15), iff(cmp("icmpge", ld("i"), alen("a")), [brk(0)], [], 15),
            nn("a", 16), idx("a", ld("i"), 16), assign("t1", ldp(elem("a", ld("i"))), 16),
            iff(cmp("icmpne", ld("t1"), ld("k")), [], [ret(ld("i"), 16)], 16),
            nn("a", 17), idx("a", ld("i"), 17), assign("t2", ldp(elem("a", ld("i"))), 17),
            iff(cmp("icmpge", ld("t2"), c(0)), [], [throw("java.lang.IllegalArgumentException", 17)], 17),
            assign("i", bin("iadd", ld("i"), c(1)), 15)]),
        ret(c(-1), 19)]),
], [cls("u.T", "final", [field("v", "I")])])

# CallShapes: the three ways a call binds its components, a narrow result, a fresh result with a kept root, two write-backs into one root, a write-back whose path reads the call's target
DOCS["CallShapes"] = document([
    method("v.Ops#nop([I)V", [("a", "[I")], "V", [], [ret(line=4)]),
    method("v.Ops#low(I)B", [("v", "I")], "B", [], [ret(conv("toByte", conv("i2b", ld("v"))), 5)]),
    method("v.Ops#mk(I)[I", [("n", "I")], "[I", [("t1", "[I")], [newsize(ld("n"), 6), assign("t1", newarray("[I", ld("n")), 6), ret(ld("t1"), 6)]),
    method("v.Ops#fill9([I)I", [("a", "[I")], "I", [("t1", "I")], [
        nn("a", 7), idx("a", c(0), 7), store(elem("a", c(0)), c(9), 7), nn("a", 7), assign("t1", alen("a"), 7), ret(ld("t1"), 7)]),
    method("v.Ops#two([I[I)V", [("p", "[I"), ("q", "[I")], "V", [], [
        nn("p", 8), idx("p", c(0), 8), store(elem("p", c(0)), c(1), 8), nn("q", 8), idx("q", c(0), 8), store(elem("q", c(0)), c(2), 8), ret(line=8)]),
    method("v.Ops#flip([I)Z", [("a", "[I")], "Z", [("t1", "I"), ("t2", "I"), ("s0", "I")], [
        nn("a", 9), idx("a", c(0), 9), nn("a", 9), idx("a", c(0), 9), assign("t1", ldp(elem("a", c(0))), 9), store(elem("a", c(0)), un("ineg", ld("t1")), 9),
        nn("a", 9), idx("a", c(0), 9), assign("t2", ldp(elem("a", c(0))), 9),
        iff(cmp("icmple", ld("t2"), c(0)), [assign("s0", c(0), 9)], [assign("s0", c(1), 9)], 9),
        ret(conv("toBool", ld("s0")), 9)]),
    method("v.Ops#shapes(II)I", [("n", "I"), ("v", "I")], "I", [("t1", "[I"), ("a", "[I"), ("t2", "I"), ("b", "I"), ("t3", "I"), ("f", "I"), ("t4", "I"), ("t5", "I")], [
        callv("t1", "v.Ops#mk(I)[I", [ld("n")], None, 11), assign("a", ld("t1"), 11),
        call("v.Ops#nop([I)V", [ld("a")], None, 12),
        callv("t2", "v.Ops#low(I)B", [ld("v")], None, 13), assign("b", ld("t2"), 13),
        call("v.Ops#fill9([I)I", [ld("a")], None, 14),
        callv("t3", "v.Ops#flip([I)Z", [ld("a")], None, 15), assign("f", ld("t3"), 15),
        nn("a", 16), idx("a", c(0), 16), assign("t4", ldp(elem("a", c(0))), 16),
        assign("t5", bin("iadd", bin("iadd", ld("b"), ld("f")), ld("t4")), 16),
        ret(ld("t5"), 16)]),
    method("v.Ops#both([[I)I", [("m", "[[I")], "I", [("t1", "[I"), ("t2", "[I"), ("t3", "[I"), ("t4", "I"), ("t5", "[I"), ("t6", "I")], [
        nn("m", 18), idx("m", c(0), 18), assign("t1", ldp(elem("m", c(0))), 18),
        nn("m", 18), idx("m", c(1), 18), assign("t2", ldp(elem("m", c(1))), 18),
        call("v.Ops#two([I[I)V", [ld("t1"), ld("t2")], None, 18),
        nn("m", 19), idx("m", c(0), 19), assign("t3", ldp(elem("m", c(0))), 19), nn("t3", 19), idx("t3", c(0), 19), assign("t4", ldp(elem("t3", c(0))), 19),
        nn("m", 19), idx("m", c(1), 19), assign("t5", ldp(elem("m", c(1))), 19), nn("t5", 19), idx("t5", c(0), 19), assign("t6", ldp(elem("t5", c(0))), 19),
        ret(bin("iadd", ld("t4"), ld("t6")), 19)]),
    method("v.Ops#tricky([[II)I", [("m", "[[I"), ("x", "I")], "I", [("t", "[I"), ("t1", "I")], [
        nn("m", 21), idx("m", bin("iand", ld("x"), c(1)), 21), assign("t", ldp(elem("m", bin("iand", ld("x"), c(1)))), 21),
        callv("t1", "v.Ops#fill9([I)I", [ld("t")], None, 22), assign("x", ld("t1"), 22),
        ret(ld("x"), 23)]),
])

# CtorShapes: a class with no field and a constructor with no parameter, a record as a value class with an accessor, a copy of a fresh value object into a field, this(...)
wE, wP, wBox = T("w.E"), T("w.P"), T("w.Box")
DOCS["CtorShapes"] = document([
    method("w.E#<init>()V", [("this", wE)], "V", [], [ret(line=4)]),
    method("w.P#<init>(II)V", [("this", wP), ("x", "I"), ("y", "I")], "V", [], [
        nn("this", 6), store(fld("this", "w.P", "x"), ld("x"), 6), nn("this", 6), store(fld("this", "w.P", "y"), ld("y"), 6), ret(line=6)]),
    method("w.P#x()I", [("this", wP)], "I", [("t1", "I")], [nn("this", 6), assign("t1", ldp(fld("this", "w.P", "x")), 6), ret(ld("t1"), 6)]),
    method("w.P#y()I", [("this", wP)], "I", [("t1", "I")], [nn("this", 6), assign("t1", ldp(fld("this", "w.P", "y")), 6), ret(ld("t1"), 6)]),
    refused("w.P#toString()Ljava/lang/String;", [{"code": "INVOKEDYNAMIC", "at": 0, "line": 6}]),
    method("w.Box#<init>(I)V", [("this", wBox), ("n", "I")], "V", [("t1", wP)], [
        assign("t1", new("w.P"), 9), call("w.P#<init>(II)V", [ld("t1"), ld("n"), ld("n")], "exact", 9), nn("this", 9), store(fld("this", "w.Box", "p"), ld("t1"), 9),
        nn("this", 9), store(fld("this", "w.Box", "n"), ld("n"), 9), ret(line=9)]),
    method("w.Box#<init>()V", [("this", wBox)], "V", [], [call("w.Box#<init>(I)V", [ld("this"), c(1)], "exact", 10), ret(line=10)]),
    method("w.Box#sum(Lw/Box;)I", [("b", wBox)], "I", [("t1", wP), ("t2", "I"), ("t3", "I")], [
        nn("b", 11), assign("t1", ldp(fld("b", "w.Box", "p")), 11), nn("t1", 11), callv("t2", "w.P#x()I", [ld("t1")], "exact", 11),
        nn("b", 11), assign("t3", ldp(fld("b", "w.Box", "n")), 11), ret(bin("iadd", ld("t2"), ld("t3")), 11)]),
    method("w.Box#fresh(I)Lw/Box;", [("n", "I")], wBox, [("t2", wE), ("e", wE), ("t1", wBox)], [
        assign("t2", new("w.E"), 12), call("w.E#<init>()V", [ld("t2")], "exact", 12), assign("e", ld("t2"), 12),
        assign("t1", new("w.Box"), 12), call("w.Box#<init>(I)V", [ld("t1"), ld("n")], "exact", 12), ret(ld("t1"), 12)]),
], [cls("w.E", "final", []), cls("w.P", "final", [field("x", "I", True), field("y", "I", True)], "java.lang.Record"), cls("w.Box", "final", [field("p", wP), field("n", "I")])])

# Narrow: fields of the four narrow types and a long; narrow parameters and results of calls (toShort/ofShort, toChar/ofChar)
xN = T("x.N")
DOCS["Narrow"] = document([
    method("x.N#<init>()V", [("this", xN)], "V", [], [ret(line=4)]),
    method("x.N#set(I)V", [("this", xN), ("v", "I")], "V", [("s0", xN), ("s1", "I")], [
        assign("s0", ld("this"), 5),
        iff(cmp("icmple", ld("v"), c(0)), [assign("s1", c(0), 5)], [assign("s1", c(1), 5)], 5),
        nn("s0", 5), store(fld("s0", "x.N", "f"), ld("s1"), 5),
        nn("this", 5), store(fld("this", "x.N", "b"), conv("i2b", ld("v")), 5),
        nn("this", 5), store(fld("this", "x.N", "s"), conv("i2s", ld("v")), 5),
        nn("this", 5), store(fld("this", "x.N", "c"), conv("i2c", ld("v")), 5),
        nn("this", 5), store(fld("this", "x.N", "j"), conv("i2l", ld("v")), 5),
        ret(line=5)]),
    method("x.N#get()I", [("this", xN)], "I", [("t1", "I"), ("s0", "I"), ("t2", "I"), ("t3", "I"), ("t4", "I"), ("t5", "J")], [
        nn("this", 6), assign("t1", ldp(fld("this", "x.N", "f")), 6),
        iff(cmp("icmpeq", ld("t1"), c(0)), [assign("s0", c(0), 6)], [assign("s0", c(1), 6)], 6),
        nn("this", 6), assign("t2", ldp(fld("this", "x.N", "b")), 6),
        nn("this", 6), assign("t3", ldp(fld("this", "x.N", "s")), 6),
        nn("this", 6), assign("t4", ldp(fld("this", "x.N", "c")), 6),
        nn("this", 6), assign("t5", ldp(fld("this", "x.N", "j")), 6),
        ret(bin("iadd", bin("iadd", bin("iadd", bin("iadd", ld("s0"), ld("t2")), ld("t3")), ld("t4")), conv("l2i", ld("t5"))), 6)]),
    method("x.N#half(S)S", [("s", "S")], "S", [("s_1", "I")], [
        assign("s_1", conv("ofShort", ld("s"))), ret(conv("toShort", conv("i2s", bin("iadd", ld("s_1"), c(1)))), 7)]),
    method("x.N#useHalf(I)I", [("v", "I")], "I", [("t1", "I")], [callv("t1", "x.N#half(S)S", [conv("i2s", ld("v"))], None, 8), ret(ld("t1"), 8)]),
    method("x.N#up(C)C", [("c", "C")], "C", [("c_1", "I")], [
        assign("c_1", conv("ofChar", ld("c"))), ret(conv("toChar", conv("i2c", bin("iadd", ld("c_1"), c(1)))), 9)]),
    method("x.N#useUp(I)I", [("v", "I")], "I", [("t1", "I")], [callv("t1", "x.N#up(C)C", [conv("i2c", ld("v"))], None, 10), ret(ld("t1"), 10)]),
], [cls("x.N", "final", [field("f", "Z"), field("b", "B"), field("s", "S"), field("c", "C"), field("j", "J")])])

# LeafKind and LeafFinal: one document twice, the class of kind `class` (a leaf: no record names it as super) and of kind `final`; the modules must be the same
def leaf(kind):
    yL = T("y.L")
    return document([
        method("y.L#<init>(I)V", [("this", yL), ("v", "I")], "V", [], [nn("this", 4), store(fld("this", "y.L", "v"), ld("v"), 4), ret(line=4)]),
        method("y.L#read(Ly/L;)I", [("l", yL)], "I", [("t1", "I")], [nn("l", 5), assign("t1", ldp(fld("l", "y.L", "v")), 5), ret(ld("t1"), 5)]),
        method("y.L#make(I)Ly/L;", [("v", "I")], yL, [("t1", yL)], [assign("t1", new("y.L"), 6), call("y.L#<init>(I)V", [ld("t1"), ld("v")], "exact", 6), ret(ld("t1"), 6)]),
    ], [cls("y.L", kind, [field("v", "I")])])
DOCS["LeafKind"] = leaf("class")
DOCS["LeafFinal"] = leaf("final")

# Overloads: the suffix for every descriptor (arrays, class types, V, a class name that rule 1 rewrites), constructors under `new`
zO, zB, zU = T("z.O"), T("z.O$B"), T("z.Unsafe")
DOCS["Overloads"] = document([
    method("z.O#<init>()V", [("this", zO)], "V", [], [ret(line=4)]),
    method("z.O#<init>(I)V", [("this", zO), ("v", "I")], "V", [], [nn("this", 5), store(fld("this", "z.O", "v"), ld("v"), 5), ret(line=5)]),
    method("z.O#f([IJ)V", [("a", "[I"), ("j", "J")], "V", [], [ret(line=6)]),
    method("z.O#f(I)I", [("i", "I")], "I", [], [ret(bin("iadd", ld("i"), c(1)), 7)]),
    method("z.O#g(Lz/O$B;)V", [("this", zO), ("b", zB)], "V", [], [ret(line=8)]),
    method("z.O#g(Lz/O;I)V", [("this", zO), ("o", zO), ("i", "I")], "V", [], [ret(line=9)]),
    method("z.O#h(Lz/Unsafe;)V", [("u", zU)], "V", [], [ret(line=10)]),
    method("z.O#h(I)V", [("i", "I")], "V", [], [ret(line=11)]),
    method("z.O$B#<init>(I)V", [("this", zB), ("b", "I")], "V", [], [nn("this", 13), store(fld("this", "z.O$B", "b"), ld("b"), 13), ret(line=13)]),
    method("z.Unsafe#<init>(I)V", [("this", zU), ("u", "I")], "V", [], [nn("this", 16), store(fld("this", "z.Unsafe", "u"), ld("u"), 16), ret(line=16)]),
], [cls("z.O", "final", [field("v", "I")]), cls("z.O$B", "final", [field("b", "I", True)]), cls("z.Unsafe", "final", [field("u", "I", True)])])

# NewUnkept: a `new` whose root nothing reaches (no constructor call, no use): the IR allows it, javac never writes it (finding F2)
zK = T("z2.K")
DOCS["NewUnkept"] = document([
    method("z2.K#<init>()V", [("this", zK)], "V", [], [ret(line=4)]),
    method("z2.K#make(I)I", [("v", "I")], "I", [("t", zK), ("u", zK)], [
        assign("t", new("z2.K"), 5),
        assign("u", new("z2.K"), 6), call("z2.K#<init>()V", [ld("u")], "exact", 6),
        ret(ld("v"), 7)]),
], [cls("z2.K", "final", [field("k", "I")])])

# TypesOrderArr: an open record (abstract) before the structures, holding a field of an array of a class (an open class may hold one)
# and a field of its own class (a list node: the visited set), then an open-only way in to a structure (round 2, finding F5: does the
# search follow an array field to its element class?)
s2A, s2B, s2C, s2D, s2E = T("s2.A"), T("s2.B"), T("s2.C"), T("s2.D"), T("s2.E")
DOCS["TypesOrderArr"] = document([
    method("s2.Ops#useA(Ls2/A;)I", [("a", s2A)], "I", [("t1", "I")], [nn("a", 9), assign("t1", ldp(fld("a", "s2.A", "k")), 9), ret(ld("t1"), 9)]),
    method("s2.Ops#getB(Ls2/B;)I", [("b", s2B)], "I", [("t1", s2C), ("t2", "I")], [
        nn("b", 10), assign("t1", ldp(fld("b", "s2.B", "c")), 10), nn("t1", 10), assign("t2", ldp(fld("t1", "s2.C", "v")), 10), ret(ld("t2"), 10)]),
    method("s2.Ops#getD(Ls2/D;)I", [("d", s2D)], "I", [("t1", "I")], [nn("d", 11), assign("t1", ldp(fld("d", "s2.D", "w")), 11), ret(ld("t1"), 11)]),
    method("s2.Ops#getE(Ls2/E;)I", [("e", s2E)], "I", [("t1", "I")], [nn("e", 12), assign("t1", ldp(fld("e", "s2.E", "u")), 12), ret(ld("t1"), 12)]),
], [cls("s2.A", "abstract", [field("next", s2A), field("ds", "[" + s2D), field("e", s2E), field("k", "I")]),
    cls("s2.B", "final", [field("c", s2C)]), cls("s2.C", "final", [field("v", "I")]), cls("s2.D", "final", [field("w", "I")]),
    cls("s2.E", "final", [field("u", "I")])])

# DropCall: a `call` statement that drops an object result, before a `new` that is kept: is the dropped call an allocation statement
# that takes a number (the `new` is `«#A1»`) or not (`«#A0»`)? (round 2, finding F6)
z3K = T("z3.K")
DOCS["DropCall"] = document([
    method("z3.K#<init>()V", [("this", z3K)], "V", [], [ret(line=4)]),
    method("z3.K#mk()Lz3/K;", [], z3K, [("t", z3K)], [assign("t", new("z3.K"), 5), call("z3.K#<init>()V", [ld("t")], "exact", 5), ret(ld("t"), 5)]),
    method("z3.K#make(I)I", [("v", "I")], "I", [("u", z3K), ("t1", "I")], [
        call("z3.K#mk()Lz3/K;", [], None, 6),
        assign("u", new("z3.K"), 7), call("z3.K#<init>()V", [ld("u")], "exact", 7),
        nn("u", 8), store(fld("u", "z3.K", "k"), ld("v"), 8),
        nn("u", 9), assign("t1", ldp(fld("u", "z3.K", "k")), 9),
        ret(bin("iadd", ld("t1"), c(1)), 9)]),
], [cls("z3.K", "final", [field("k", "I")])])

# RegionRoot: an outlined block whose only exit is a return, and a loop with a break and a return, in methods that write this (round 2:
# "For the control flow", the root handed back with the value, beyond the `until` of LoopRoot)
r2A = T("r2.Acc")
DOCS["RegionRoot"] = document([
    method("r2.Acc#<init>(I)V", [("this", r2A), ("x", "I")], "V", [], [nn("this", 4), store(fld("this", "r2.Acc", "x"), ld("x"), 4), ret(line=4)]),
    method("r2.Acc#findOut(I)I", [("this", r2A), ("k", "I")], "I", [("t1", "I"), ("t2", "I")], [{"k": "outlined", "outline": 0}],
           outlines=[{"id": 0, "body": [
               nn("this", 5), assign("t1", ldp(fld("this", "r2.Acc", "x")), 5),
               nn("this", 5), store(fld("this", "r2.Acc", "x"), bin("iadd", ld("t1"), ld("k")), 5),
               nn("this", 6), assign("t2", ldp(fld("this", "r2.Acc", "x")), 6), ret(ld("t2"), 6)]}]),
    method("r2.Acc#mixed(I)I", [("this", r2A), ("n", "I")], "I", [("i", "I"), ("t1", "I"), ("t2", "I")], [
        assign("i", c(0), 7),
        loop(0, [
            iff(cmp("icmpge", ld("i"), ld("n")), [brk(0)], [], 7),
            nn("this", 8), assign("t1", ldp(fld("this", "r2.Acc", "x")), 8),
            nn("this", 8), store(fld("this", "r2.Acc", "x"), bin("iadd", ld("t1"), c(1)), 8),
            nn("this", 9), assign("t2", ldp(fld("this", "r2.Acc", "x")), 9),
            iff(cmp("icmpgt", ld("t2"), c(10)), [ret(ld("t2"), 9)], [], 9),
            assign("i", bin("iadd", ld("i"), c(1)), 10)]),
        ret(ld("i"), 11)]),
], [cls("r2.Acc", "final", [field("x", "I")])])

# TypesOrderArr2: the round 3 clause ("Only a field of class type `L<c>;` is followed; a field of array type (whose descriptor starts
# with `[`) is not followed") at two dimensions, `[[Ls3/D;` on an open record first, then a throwable record (no structure, the search
# goes through it) holding a field of a value class: s3.E, s3.D, s3.C under the text; s3.D first if the search follows the array.
# A throwable class is no IR type (docs/ir-spec.md L30), so its record comes from a `throw` (2.6 rule 1): a modeled exception class,
# whose fields the record lists and no code reads (L35); its field's class is a member by rule 3
s3A, s3B, s3C, s3D, s3E = T("s3.A"), T("s3.B"), T("s3.C"), T("s3.D"), T("s3.E")
DOCS["TypesOrderArr2"] = document([
    method("s3.Ops#useA(Ls3/A;)I", [("a", s3A)], "I", [("t1", "I")], [nn("a", 9), assign("t1", ldp(fld("a", "s3.A", "k")), 9), ret(ld("t1"), 9)]),
    method("s3.Ops#boom()V", [], "V", [], [throw("s3.B", 10)]),
    method("s3.Ops#getC(Ls3/C;)I", [("c", s3C)], "I", [("t1", s3D), ("t2", "I")], [
        nn("c", 11), assign("t1", ldp(fld("c", "s3.C", "d")), 11), nn("t1", 11), assign("t2", ldp(fld("t1", "s3.D", "w")), 11), ret(ld("t2"), 11)]),
    method("s3.Ops#getE(Ls3/E;)I", [("e", s3E)], "I", [("t1", "I")], [nn("e", 12), assign("t1", ldp(fld("e", "s3.E", "u")), 12), ret(ld("t1"), 12)]),
], [cls("s3.A", "abstract", [field("dd", "[[" + s3D), field("k", "I")]),
    cls("s3.B", "final", [field("e", s3E, final=True), field("n", "I")], sup="java.lang.RuntimeException"),
    cls("s3.C", "final", [field("d", s3D)]), cls("s3.D", "final", [field("w", "I", final=True)]),
    cls("s3.E", "final", [field("u", "I", final=True)])])

# All: every document above but LeafFinal in one (their packages are distinct), the one package the gate builds; --deep builds each
DOCS["All"] = document([m for stem in sorted(DOCS) if stem != "LeafFinal" for m in DOCS[stem]["methods"]],
                       [c for stem in sorted(DOCS) if stem != "LeafFinal" for c in DOCS[stem].get("classes", [])])

# ----------------------------------------------------------------------------- the files
def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    for stem, doc in sorted(DOCS.items()):
        with open(os.path.join(out, stem + ".ir.json"), "w") as f:
            json.dump(doc, f, indent=1, ensure_ascii=False)
            f.write("\n")
        if stem in FACTS:
            with open(os.path.join(out, stem + ".facts.json"), "w") as f:
                json.dump(FACTS[stem], f, indent=1)
                f.write("\n")
    print("documents", len(DOCS))

if __name__ == "__main__":
    main()
