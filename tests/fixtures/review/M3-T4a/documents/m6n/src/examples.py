#!/usr/bin/env python3
# review/M3-T4a check 7 (M6-T4e reviewer step on F1's text): the documents written by hand for docs/naming.md "Paths through boundary
# nodes" over the text's two example trees (no source lines): Example1v (m6-tree, S permits M then B, M permits A, as value classes, and
# an owned H holding an S: the equal-type and S-to-A reads, the three boundary injections), Example1o (the same tree with an owned A
# whose `set` writes it: the lines after a call), Example2 (the separate path example, S with A then B, A with `w : int[][]`: the `.w`
# read and reconstruction, the `.w[i]` array helpers) and Nulls (an entirely kotlinc document: a null constant crossing unequal class
# types as a result, a call argument and a field store's value); since the reviewer step after F2's repair, Example3 ("After a call"'s
# trees: S with A then B, A with `x : int`, HA with `a : A`, HH with `h : HA`, HS with `s : S`: a nonempty path's call and reconstruction,
# viaField, viaVariantField and viaDeep). Usage: examples.py <out dir>; --deep writes them again and wants the committed bytes.
import json, sys
out = sys.argv[1]
def F(name, t): return {"name": name, "type": t, "final": False, "nullable": False, "unsigned": False}
def P(name, t): return {"name": name, "type": t, "nullable": False, "unsigned": False}
def L(name, t): return {"name": name, "type": t}
def R(t): return {"type": t, "nullable": False, "unsigned": False}
def loc(n): return {"k": "local", "name": n}
def load(n): return {"k": "load", "place": loc(n)}
def c(t, v): return {"k": "const", "type": t, "value": v}
def ret(v=None): return {"k": "return", "value": v} if v is not None else {"k": "return"}
def guard(cls, x, then):  # if (test(cls, x) == 0) then [then]
    return {"k": "if", "cond": {"k": "cmp", "op": "icmpeq", "left": {"k": "test", "class": cls, "arg": load(x)}, "right": c("I", "0")}, "then": then, "else": []}
def narrow(x, y): return {"k": "assign", "local": x, "value": load(y), "narrow": True}
def assign(x, v): return {"k": "assign", "local": x, "value": v}
def fld(b, cls, f): return {"k": "field", "base": loc(b), "class": cls, "name": f}
def elem(a, i): return {"k": "elem", "array": loc(a), "index": i}
def call(target, *args, line=None): return {"k": "call", "target": target, "args": list(args)}
def nonnull(x): return {"k": "check.nonnull", "place": loc(x)}
def index(a, i): return {"k": "check.index", "array": loc(a), "index": i}
def M(id, params, ret_t, locals_, body): return {"id": id, "compiler": "javac", "params": params, "ret": R(ret_t), "locals": locals_, "body": body}

# Example1v: the text's tree m6-tree (S permits M, B; M permits A) as value classes, H (owned) holding an S: the boundary injections
ex1v = {"schema": "achates-ir/0.1", "classes": [
    {"name": "r.A", "kind": "final", "super": "r.M", "fields": []},
    {"name": "r.B", "kind": "final", "super": "r.S", "fields": []},
    {"name": "r.H", "kind": "final", "super": "java.lang.Object", "fields": [F("s", "Lr/S;")]},
    {"name": "r.M", "kind": "abstract", "super": "r.S", "fields": [], "sealed": True, "permitted": ["r.A"]},
    {"name": "r.S", "kind": "abstract", "super": "java.lang.Object", "fields": [], "sealed": True, "permitted": ["r.M", "r.B"]},
], "methods": [
    M("r.C#id(Lr/S;)Lr/S;", [P("s", "Lr/S;")], "Lr/S;", [], [ret(load("s"))]),
    M("r.E#same(Lr/S;)Lr/S;", [P("s", "Lr/S;")], "Lr/S;", [], [ret(load("s"))]),
    M("r.E#toA(Lr/S;)Lr/A;", [P("s", "Lr/S;")], "Lr/A;", [L("x", "Lr/A;")], [guard("r.A", "s", [{"k": "throw", "class": "java.lang.IllegalStateException"}]), narrow("x", "s"), ret(load("x"))]),
    M("r.E#up(Lr/A;)Lr/S;", [P("a", "Lr/A;")], "Lr/S;", [], [ret(load("a"))]),
    M("r.E#callId(Lr/A;)I", [P("a", "Lr/A;")], "I", [L("t", "Lr/S;")], [assign("t", call("r.C#id(Lr/S;)Lr/S;", load("a"))), ret(c("I", "0"))]),
    M("r.E#put(Lr/H;Lr/A;)V", [P("h", "Lr/H;"), P("a", "Lr/A;")], "V", [], [nonnull("h"), {"k": "store", "place": fld("h", "r.H", "s"), "value": load("a")}, ret()]),
]}
# Nulls: a null constant crossing unequal class types (an entirely kotlinc document: nullable slots)
def K(m): m["compiler"] = "kotlinc"; return m
nulls = {"schema": "achates-ir/0.1", "classes": [
    {"name": "r.A", "kind": "final", "super": "r.M", "fields": []},
    {"name": "r.B", "kind": "final", "super": "r.S", "fields": []},
    {"name": "r.H", "kind": "final", "super": "java.lang.Object", "fields": [dict(F("s", "Lr/S;"), nullable=True)]},
    {"name": "r.M", "kind": "abstract", "super": "r.S", "fields": [], "sealed": True, "permitted": ["r.A"]},
    {"name": "r.S", "kind": "abstract", "super": "java.lang.Object", "fields": [], "sealed": True, "permitted": ["r.M", "r.B"]},
], "methods": [
    K(M("r.C#id(Lr/S;)I", [dict(P("s", "Lr/S;"), nullable=True)], "I", [], [ret(c("I", "0"))])),
    K(dict(M("r.E#nul()Lr/S;", [], "Lr/S;", [], [ret(c("Lr/A;", "null"))]), ret={"type": "Lr/S;", "nullable": True, "unsigned": False})),
    K(M("r.E#nulArg()I", [], "I", [L("t", "I")], [assign("t", call("r.C#id(Lr/S;)I", c("Lr/A;", "null"))), ret(load("t"))])),
    K(M("r.E#nulPut(Lr/H;)V", [P("h", "Lr/H;")], "V", [], [nonnull("h"), {"k": "store", "place": fld("h", "r.H", "s"), "value": c("Lr/A;", "null")}, ret()])),
]}
# Example1o: the same tree with A owned (a field x for `set` to write): the lines after a call
ex1o = {"schema": "achates-ir/0.1", "classes": [
    {"name": "r.A", "kind": "final", "super": "r.M", "fields": [F("x", "I")]},
    {"name": "r.B", "kind": "final", "super": "r.S", "fields": []},
    {"name": "r.M", "kind": "abstract", "super": "r.S", "fields": [], "sealed": True, "permitted": ["r.A"]},
    {"name": "r.S", "kind": "abstract", "super": "java.lang.Object", "fields": [], "sealed": True, "permitted": ["r.M", "r.B"]},
], "methods": [
    M("r.A#set(I)V", [P("this", "Lr/A;"), P("n", "I")], "V", [], [nonnull("this"), {"k": "store", "place": fld("this", "r.A", "x"), "value": load("n")}, ret()]),
    M("r.E#callSet(Lr/S;I)V", [P("s", "Lr/S;"), P("n", "I")], "V", [L("x", "Lr/A;")], [guard("r.A", "s", [ret()]), narrow("x", "s"), nonnull("x"), dict(call("r.A#set(I)V", load("x"), load("n")), dispatch="exact"), ret()]),
    M("r.E#setS(Lr/S;)V", [P("s", "Lr/S;")], "V", [L("x", "Lr/A;")], [guard("r.A", "s", [ret()]), narrow("x", "s"), nonnull("x"), {"k": "store", "place": fld("x", "r.A", "x"), "value": c("I", "1")}, ret()]),
    M("r.E#callS(Lr/S;)V", [P("s", "Lr/S;")], "V", [], [call("r.E#setS(Lr/S;)V", load("s")), ret()]),
]}
# Example2: the text's separate path example (S with variants A then B; A with w : int[][]; B without w)
ex2 = {"schema": "achates-ir/0.1", "classes": [
    {"name": "r.A", "kind": "final", "super": "r.S", "fields": [F("w", "[[I")]},
    {"name": "r.B", "kind": "final", "super": "r.S", "fields": []},
    {"name": "r.S", "kind": "abstract", "super": "java.lang.Object", "fields": [], "sealed": True, "permitted": ["r.A", "r.B"]},
], "methods": [
    M("r.E#fill([[I)V", [P("w", "[[I")], "V", [L("q", "[I")], [nonnull("w"), index("w", c("I", "0")), assign("q", {"k": "load", "place": elem("w", c("I", "0"))}), nonnull("q"), index("q", c("I", "0")), {"k": "store", "place": elem("q", c("I", "0")), "value": c("I", "1")}, ret()]),
    M("r.E#fillW(Lr/S;)V", [P("s", "Lr/S;")], "V", [L("x", "Lr/A;"), L("t", "[[I")], [guard("r.A", "s", [ret()]), narrow("x", "s"), nonnull("x"), assign("t", {"k": "load", "place": fld("x", "r.A", "w")}), call("r.E#fill([[I)V", load("t")), ret()]),
    M("r.E#row(Lr/S;I)I", [P("s", "Lr/S;"), P("i", "I")], "I", [L("x", "Lr/A;"), L("t", "[[I"), L("q", "[I")], [guard("r.A", "s", [ret(c("I", "0"))]), narrow("x", "s"), nonnull("x"), assign("t", {"k": "load", "place": fld("x", "r.A", "w")}), nonnull("t"), index("t", load("i")), assign("q", {"k": "load", "place": elem("t", load("i"))}), nonnull("q"), index("q", c("I", "0")), {"k": "store", "place": elem("q", c("I", "0")), "value": c("I", "7")}, ret(c("I", "1"))]),
]}
# Example3 (M6-T4e reviewer step after F2's repair): "After a call"'s nonempty path (HS with `s : S`, the local read from `h.s` passed to
# setS) and its separate example (HA with `a : A`, HH with `h : HA`; incA and setS write their argument and return an int); a local `a`
# read from `h.a` passed to incA (viaField) or setS (viaVariantField), and from `h.a` after `h` from `g.h` (viaDeep)
def tcall(t, target, x): return assign(t, call(target, load(x)))
ex3 = {"schema": "achates-ir/0.1", "classes": [
    {"name": "r.A", "kind": "final", "super": "r.S", "fields": [F("x", "I")]},
    {"name": "r.B", "kind": "final", "super": "r.S", "fields": []},
    {"name": "r.HA", "kind": "final", "super": "java.lang.Object", "fields": [F("a", "Lr/A;")]},
    {"name": "r.HH", "kind": "final", "super": "java.lang.Object", "fields": [F("h", "Lr/HA;")]},
    {"name": "r.HS", "kind": "final", "super": "java.lang.Object", "fields": [F("s", "Lr/S;")]},
    {"name": "r.S", "kind": "abstract", "super": "java.lang.Object", "fields": [], "sealed": True, "permitted": ["r.A", "r.B"]},
], "methods": [
    M("r.Use#incA(Lr/A;)I", [P("a", "Lr/A;")], "I", [], [nonnull("a"), {"k": "store", "place": fld("a", "r.A", "x"), "value": c("I", "1")}, ret(c("I", "1"))]),
    M("r.Use#setS(Lr/S;)I", [P("s", "Lr/S;")], "I", [L("x", "Lr/A;")], [guard("r.A", "s", [ret(c("I", "0"))]), narrow("x", "s"), nonnull("x"), {"k": "store", "place": fld("x", "r.A", "x"), "value": c("I", "1")}, ret(c("I", "1"))]),
    M("r.Use#viaNode(Lr/HS;)I", [P("h", "Lr/HS;")], "I", [L("s", "Lr/S;"), L("t", "I")], [nonnull("h"), assign("s", {"k": "load", "place": fld("h", "r.HS", "s")}), tcall("t", "r.Use#setS(Lr/S;)I", "s"), ret(load("t"))]),
    M("r.Use#viaField(Lr/HA;)I", [P("h", "Lr/HA;")], "I", [L("a", "Lr/A;"), L("t", "I")], [nonnull("h"), assign("a", {"k": "load", "place": fld("h", "r.HA", "a")}), tcall("t", "r.Use#incA(Lr/A;)I", "a"), ret(load("t"))]),
    M("r.Use#viaVariantField(Lr/HA;)I", [P("h", "Lr/HA;")], "I", [L("a", "Lr/A;"), L("t", "I")], [nonnull("h"), assign("a", {"k": "load", "place": fld("h", "r.HA", "a")}), tcall("t", "r.Use#setS(Lr/S;)I", "a"), ret(load("t"))]),
    M("r.Use#viaDeep(Lr/HH;)I", [P("g", "Lr/HH;")], "I", [L("h", "Lr/HA;"), L("a", "Lr/A;"), L("t", "I")], [nonnull("g"), assign("h", {"k": "load", "place": fld("g", "r.HH", "h")}), nonnull("h"), assign("a", {"k": "load", "place": fld("h", "r.HA", "a")}), tcall("t", "r.Use#setS(Lr/S;)I", "a"), ret(load("t"))]),
]}
for name, d in (("Example1v", ex1v), ("Example1o", ex1o), ("Example2", ex2), ("Nulls", nulls), ("Example3", ex3)):
    d["methods"].sort(key=lambda m: m["id"])
    with open(f"{out}/{name}.ir.json", "w") as f: json.dump(d, f, indent=2); f.write("\n")
