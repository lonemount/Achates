#!/usr/bin/env python3
"""Hand-written IR documents for the reviewer step of M6-T4b, written from docs/ir-spec.md 2.6.1, 3.2.4, 3.3, 4.1, 6.1 and 10f,
docs/ownership.md 3.1 and docs/naming.md "Closed class trees", with the reviewer's expectation for each (the text read a second time).

Usage: docs4b.py <out dir>
Writes <name>.ir.json per document, expect.txt (one expectation per line) and model.txt (the model runs: method, input, outcome).

Expectation lines:
  V <doc> valid                       the validator reports nothing
  V <doc> <rule>[,<rule>]             each rule is among the reported rules
  K <doc> <class> VALUE|OWNED|OPEN    the checker's class kind (ownership 3.1)
  C <doc> <id> ACCEPT reads=[a,b] writes=[a] cw=yes|no
  C <doc> <id> REJECT <code>[:<detail>][,...]   each listed reason is among the method's reasons
"""
import json, sys, os

# ---- the DSL ---------------------------------------------------------------------------------------------------------------
def local(n): return {"k": "local", "name": n}
def load(n): return {"k": "load", "place": local(n)}
def const(t, v): return {"k": "const", "type": t, "value": str(v)}
def I(n): return const("I", n)
def null(t): return const(t, "null")
def test(cls, e): return {"k": "test", "class": cls, "arg": e}
def binop(op, l, r): return {"k": "binop", "op": op, "left": l, "right": r}
def cmp(op, l, r): return {"k": "cmp", "op": op, "left": l, "right": r}
def nullcmp(op, e): return {"k": "nullcmp", "op": op, "arg": e}
def fieldp(base, cls, name): return {"k": "field", "base": local(base), "class": cls, "name": name}
def elemp(arr, idx): return {"k": "elem", "array": local(arr), "index": idx}
def loadf(base, cls, name): return {"k": "load", "place": fieldp(base, cls, name)}
def loade(arr, idx): return {"k": "load", "place": elemp(arr, idx)}
def alen(a): return {"k": "alen", "array": local(a)}
def new(cls): return {"k": "new", "class": cls}
def newarray(t, n): return {"k": "newarray", "type": t, "length": n}
def assign(x, e, narrow=False, line=None):
    s = {"k": "assign", "local": x, "value": e}
    if narrow: s["narrow"] = True
    if line is not None: s["line"] = line
    return s
def narrow(x, y): return assign(x, load(y), narrow=True)
def copy(x, y): return assign(x, load(y))
def store(place, e): return {"k": "store", "place": place, "value": e}
def nn(x): return {"k": "check.nonnull", "place": local(x)}
def cidx(a, i): return {"k": "check.index", "array": local(a), "index": i}
def cnew(n): return {"k": "check.newsize", "length": n}
def ret(e=None): return {"k": "return", "value": e} if e is not None else {"k": "return"}
def throw(cls): return {"k": "throw", "class": cls}
def call(target, args, dispatch=None):
    c = {"k": "call", "target": target, "args": args}
    if dispatch: c["dispatch"] = dispatch
    return c
def iff(c, t, e): return {"k": "if", "cond": c, "then": t, "else": e}
def switch(sel, cases, default): return {"k": "switch", "selector": sel, "cases": [{"keys": [str(k) for k in ks], "body": b} for ks, b in cases], "default": default}
def loop(i, body): return {"k": "loop", "id": i, "body": body}
def block(i, body): return {"k": "block", "id": i, "body": body}
def brk(i): return {"k": "break", "target": i}
def cont(i): return {"k": "continue", "target": i}
def outlined(i): return {"k": "outlined", "outline": i}

def isA(s, cls="r.A", op="icmpne", k=0): return cmp(op, test(cls, load(s)), I(k))

def param(n, t): return {"name": n, "type": t, "nullable": False, "unsigned": False}
def first_assigned(body, outlines):
    order = []
    def walk(stmts):
        for st in stmts:
            if st.get("k") == "assign" and st["local"] not in order:
                order.append(st["local"])
            for key in ("then", "else", "body", "default"):
                if key in st and isinstance(st[key], list): walk(st[key])
            for c in st.get("cases", []): walk(c["body"])
    walk(body)
    for _, b in (outlines or []): walk(b)
    return order
def method(id_, params, ret_t, locals_, body, outlines=None):
    types = dict(locals_)
    names = [n for n in first_assigned(body, outlines) if n in types] + [n for n, _ in locals_ if n not in first_assigned(body, outlines)]
    m = {"id": id_, "compiler": "assembler", "params": [param(n, t) for n, t in params],
         "ret": {"type": ret_t, "nullable": False, "unsigned": False},
         "locals": [{"name": n, "type": types[n]} for n in names], "body": body}
    if outlines is not None: m["outlines"] = [{"id": i, "body": b} for i, b in outlines]
    return m
def field(n, t, final=False): return {"name": n, "type": t, "final": final, "nullable": False, "unsigned": False}
def rec(name, kind, sup, fields=(), permitted=None):
    r = {"name": name, "kind": kind, "super": sup, "fields": list(fields)}
    if permitted is not None:
        r["sealed"] = True
        r["permitted"] = list(permitted)
    return r
def doc(methods, classes):
    return {"schema": "achates-ir/0.1", "methods": sorted(methods, key=lambda m: m["id"]), "classes": sorted(classes, key=lambda c: c["name"])}

A, B, M, S, U = "Lr/A;", "Lr/B;", "Lr/M;", "Lr/S;", "Lr/U;"
# The spec's m6-tree, with the fields the probes need: A (under M) owned by its mutable n and its array w; B (under S) a value, no field.
def tree(a_fields=(field("n", "I"), field("w", "[I", True)), b_fields=(), m_fields=(), s_fields=(), extra=()):
    return [rec("r.A", "final", "r.M", a_fields), rec("r.B", "final", "r.S", b_fields),
            rec("r.M", "abstract", "r.S", m_fields, ["r.A"]), rec("r.S", "abstract", "java.lang.Object", s_fields, ["r.M", "r.B"])] + list(extra)

DOCS = {}
EXPECT = []
MODEL = []
def D(name, d, *expect):
    assert name not in DOCS, name
    DOCS[name] = d
    EXPECT.extend(f"{kind} {name} {rest}" for kind, rest in expect)
def V(rules="valid"): return ("V", rules)
def K(cls, kind): return ("K", f"{cls} {kind}")
def ACC(id_, reads="", writes="", cw="yes"): return ("C", f"{id_} ACCEPT reads=[{reads}] writes=[{writes}] cw={cw}")
def REJ(id_, reasons): return ("C", f"{id_} REJECT {reasons}")

USE = "r.Use#"
def one(id_, params, ret_t, locals_, body, classes=None, outlines=None):
    return doc([method(USE + id_, params, ret_t, locals_, body, outlines)], classes if classes is not None else tree())

# ---- A. the validator: 2.6.1's rule as V1 to V6 (10f), V-CLS-2's reach, V-TEST-1, V-NARROW-1 ----------------------------------
# A01 the spec's own example, from the text (2.6.1 / 10f): valid.
D("a01-tree", one("tag(Lr/A;Lr/B;)I", [("a", A), ("b", B)], "I", [("s", S), ("x", A)],
    [copy("s", "a"), iff(isA("s"), [narrow("x", "s"), ret(I(1))], [ret(I(0))])]), V())
# A02 N5: no method names r.B, which only r.S's list reaches (rule 5; V-CLS-2 "gains reach through permitted"). Valid with the reach.
D("a02-reach-list", one("only(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(test("r.B", load("s")))]), V())
# A03 the same without r.B's record: S's list names a class with no record (V2).
D("a03-reach-missing", one("only(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(test("r.B", load("s")))],
    [rec("r.A", "final", "r.M", [field("n", "I")]), rec("r.M", "abstract", "r.S", [], ["r.A"]), rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"])]),
  V("V-SEAL-2"))
# A04 an unlisted final subclass of the root that no method names: outside every tree, reached by nothing (lists reach only entries).
D("a04-unlisted-unreached", one("only(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(I(0))], tree(extra=[rec("r.U", "final", "r.S")])),
  V("V-CLS-2"))
# A05 the same, named by a parameter: a valid document (its type is the checker's to refuse, 2.6.1 "A record outside every tree").
D("a05-unlisted-named", one("u(Lr/U;)I", [("u", U)], "I", [], [ret(I(0))], tree(extra=[rec("r.U", "final", "r.S")])), V(),
  REJ(USE + "u(Lr/U;)I", "UNSUPPORTED_TYPE:Lr/U;"), K("r.U", "OPEN"))
# A06 V1: a marked record of kind class.
D("a06-v1-class", one("only(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(I(0))],
    [rec("r.A", "final", "r.M"), rec("r.B", "final", "r.S"), rec("r.M", "class", "r.S", [], ["r.A"]), rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"])]),
  V("V-SEAL-1"))
# A07 V3: the inner node's list names the root (whose super is Object, not r.M).
D("a07-v3-lists-root", one("only(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(I(0))],
    [rec("r.A", "final", "r.M"), rec("r.B", "final", "r.S"), rec("r.M", "abstract", "r.S", [], ["r.A", "r.S"]), rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"])]),
  V("V-SEAL-3"))
# A08 V3: one class named by two lists (one super): r.B in S's and in M's list.
D("a08-v3-two-lists", one("only(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(I(0))],
    [rec("r.A", "final", "r.M"), rec("r.B", "final", "r.S"), rec("r.M", "abstract", "r.S", [], ["r.A", "r.B"]), rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"])]),
  V("V-SEAL-3"))
# A09 V4: a list entry of kind class (an open M4 leaf shape) and one unmarked abstract.
D("a09-v4-entries", one("only(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(I(0))],
    [rec("r.A", "class", "r.M"), rec("r.B", "abstract", "r.S"), rec("r.M", "abstract", "r.S", [], ["r.A"]), rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"])]),
  V("V-SEAL-4"))
# A10 V5 alone: r.M marked under marked r.S whose list omits it (V6 holds: the chain reaches S, super Object).
D("a10-v5-omitted", one("only(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(I(0))],
    [rec("r.A", "final", "r.M"), rec("r.B", "final", "r.S"), rec("r.M", "abstract", "r.S", [], ["r.A"]), rec("r.S", "abstract", "java.lang.Object", [], ["r.B"])]),
  V("V-SEAL-5"))
# A11 V5: a marked record under an unmarked abstract class.
D("a11-v5-unmarked-super", one("only(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(I(0))],
    [rec("r.A", "final", "r.M"), rec("r.M", "abstract", "r.S", [], ["r.A"]), rec("r.S", "abstract", "java.lang.Object", [])]),
  V("V-SEAL-5"))
# A12 V6: the marked two-cycle (review/M6-T4a round 3's F6 with the marks): each is listed by its super, so V5 holds of both.
D("a12-v6-two-cycle", one("only(Lr/A;)I", [("a", A)], "I", [], [ret(I(0))],
    [rec("r.A", "final", "r.M"), rec("r.M", "abstract", "r.S", [], ["r.A", "r.S"]), rec("r.S", "abstract", "r.M", [], ["r.M"])]),
  V("V-SEAL-6"))
# A13 V-SEAL-SYN-1: a list without the mark; the mark on a final record without a list.
D("a13-syn-list-alone", one("only(Lr/A;)I", [("a", A)], "I", [], [ret(I(0))],
    [rec("r.A", "final", "r.M"), rec("r.B", "final", "r.S"), {"name": "r.M", "kind": "abstract", "super": "r.S", "fields": [], "permitted": ["r.A"]}, rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"])]),
  V("V-SEAL-SYN-1"))
D("a14-syn-mark-alone", one("only(Lr/A;)I", [("a", A)], "I", [], [ret(I(0))],
    [{"name": "r.A", "kind": "final", "super": "r.M", "fields": [], "sealed": True}, rec("r.B", "final", "r.S"), rec("r.M", "abstract", "r.S", [], ["r.A"]), rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"])]),
  V("V-SEAL-SYN-1"))
# A15 an unmarked abstract class with a final subclass: M4's form, no tree; a test between them is no tree's (V-TEST-1).
D("a15-unmarked-no-tree", one("t(Lq/Sub;)I", [("x", "Lq/Sub;")], "I", [("b", "Lq/Base;")], [copy("b", "x"), ret(test("q.Sub", load("b")))],
    [rec("q.Base", "abstract", "java.lang.Object"), rec("q.Sub", "final", "q.Base")]),
  V("V-TEST-1"))
# A16 V-TEST-1 forms that are valid: a variant operand tested as its sibling; a null constant of a class type; a node tested as the root.
D("a16-test-forms", one("t(Lr/A;)I", [("a", A)], "I", [("s", S), ("m", M), ("r", "I")],
    [copy("s", "a"), copy("m", "a"),
     assign("r", binop("iadd", binop("iadd", test("r.B", load("a")), test("r.A", null(S))), binop("iadd", test("r.S", load("m")), test("r.M", load("s"))))),
     ret(load("r"))]),
  V(), ACC(USE + "t(Lr/A;)I"))
# A17 V-TEST-1: a tested class of another tree; an operand of array type; an int operand.
tree2 = [rec("r2.X", "final", "r2.T"), rec("r2.T", "abstract", "java.lang.Object", [], ["r2.X"])]
D("a17-test-other-tree", one("t(Lr/A;Lr2/X;)I", [("a", A), ("x", "Lr2/X;")], "I", [("s", S)], [copy("s", "a"), ret(test("r2.T", load("s")))], tree(extra=tree2)), V("V-TEST-1"))
D("a18-test-array", one("t([I)I", [("w", "[I")], "I", [("s", S)], [assign("s", null(S)), ret(test("r.A", load("w")))]), V("V-TEST-1"))
D("a19-test-int", one("t(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(test("r.A", test("r.A", load("s"))))]), V("V-TEST-1"))
# A20 V-NARROW-1 forms: a null value; a parameter target; the same class; an upcast with the flag; a sibling; another tree.
def nf(name, locals_, body, params=(("a", A),), classes=None):
    D(name, one("n(" + "".join(t for _, t in params) + ")I", list(params), "I", locals_, body, classes), V("V-NARROW-1"))
nf("a20-narrow-null", [("s", S), ("x", A)], [copy("s", "a"), iff(isA("s"), [assign("x", null(S), narrow=True), ret(I(1))], [ret(I(0))])])
nf("a21-narrow-param", [("s", S)], [copy("s", "a"), iff(isA("s"), [narrow("a", "s"), ret(I(1))], [ret(I(0))])])
nf("a22-narrow-same", [("s", S), ("t", S)], [copy("s", "a"), iff(isA("s"), [narrow("t", "s"), ret(I(1))], [ret(I(0))])])
nf("a23-narrow-up", [("s", S), ("m", M)], [copy("m", "a"), iff(isA("m"), [narrow("s", "m"), ret(I(1))], [ret(I(0))])])
nf("a24-narrow-sibling", [("s", S), ("b", B)], [copy("s", "a"), iff(isA("s", "r.B"), [assign("b", load("a"), narrow=True), ret(I(1))], [ret(I(0))])])
nf("a25-narrow-other-tree", [("s", S), ("u", "Lr2/T;"), ("x", "Lr2/X;")], [copy("s", "a"), copy("u", "p"), iff(isA("s"), [narrow("x", "s"), ret(I(1))], [ret(I(0))])],
   params=(("a", A), ("p", "Lr2/X;")), classes=tree(extra=tree2))
# A26 the proving edges beyond the table's zero: other constants, the test on the right (6.1: "the two values 0 and 1").
def edge(name, op, left_test, k, taken, valid):
    c = cmp(op, test("r.A", load("s")), I(k)) if left_test else cmp(op, I(k), test("r.A", load("s")))
    body = [copy("s", "a"), iff(c, [narrow("x", "s"), ret(I(1))] if taken else [ret(I(1))], [ret(I(0))] if taken else [narrow("x", "s"), ret(I(0))])]
    D(name, one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("x", A)], body), V() if valid else V("V-NARROW-1"))
edge("a26-eq1-t", "icmpeq", True, 1, True, True)      # test == 1 holds for 1 alone: T proves
edge("a27-ne1-f", "icmpne", True, 1, False, True)     # test != 1 fails for 1 alone: F proves
edge("a28-ge1-t", "icmpge", True, 1, True, True)      # test >= 1: T
edge("a29-lt1-f", "icmplt", True, 1, False, True)     # test < 1: F
edge("a30-eq2-t", "icmpeq", True, 2, True, False)     # test == 2 holds for neither value: nothing
edge("a31-ne2-f", "icmpne", True, 2, False, False)    # test != 2 holds for both: nothing
edge("a32-r-lt0-t", "icmplt", False, 0, True, True)   # 0 < test: T (the test on the right, operands in written order)
edge("a33-r-eq1-t", "icmpeq", False, 1, True, True)   # 1 == test: T
edge("a34-r-gt1-t", "icmpgt", False, 1, True, False)  # 1 > test holds for 0 alone: nothing
edge("a35-r-ge1-f", "icmpge", False, 1, False, False) # 1 >= test holds for both: nothing
# A36 javac's early-return shape: if (!(s instanceof A)) return; then the narrowing after the if (the F edge proves, T is top).
D("a36-early-return", one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("x", A)],
    [copy("s", "a"), iff(isA("s", op="icmpeq"), [ret(I(0))], []), narrow("x", "s"), ret(I(1))]), V(), ACC(USE + "n(Lr/A;)I"))
# A37 the early throw: a throw arm is top, so the fact of the other edge survives the meet.
D("a37-early-throw", one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("x", A)],
    [copy("s", "a"), iff(isA("s", op="icmpeq"), [throw("java.lang.IllegalStateException")], []), narrow("x", "s"), ret(I(1))]), V())
# A38 two edges into one join, both proving (nested if): the meet keeps the fact.
D("a38-both-edges-prove", one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("x", A), ("y", A), ("z", A)],
    [copy("s", "a"), iff(isA("s"), [narrow("x", "s")], [iff(isA("s"), [narrow("y", "s")], [ret(I(0))])]), narrow("z", "s"), ret(I(1))]), V())
# A39 a fact of M does not prove A; a fact of A proves M (a class at or below P).
D("a39-m-not-a", one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("m", M), ("x", A)],
    [copy("s", "a"), iff(isA("s", "r.M"), [narrow("m", "s"), narrow("x", "s"), ret(I(1))], [ret(I(0))])]), V("V-NARROW-1"))
D("a40-a-proves-m", one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("m", M)],
    [copy("s", "a"), iff(isA("s"), [narrow("m", "s"), ret(I(1))], [ret(I(0))])]), V(), ACC(USE + "n(Lr/A;)I"))
# A41 a chain S -> M -> A: the first narrowing is a copy and keeps the fact for the second.
D("a41-chain", one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("m", M), ("x", A), ("r", "I")],
    [copy("s", "a"), iff(isA("s"), [narrow("m", "s"), narrow("x", "m"), nn("x"), assign("r", loadf("x", "r.A", "n")), ret(load("r"))], [ret(I(0))])]),
  V(), ACC(USE + "n(Lr/A;)I", reads="a"))
# A42 statements that assign no local preserve the state: a store, a call statement, a check; an assigning call kills its target only.
D("a42-preserved", doc([
    method(USE + "n(Lr/A;Lr/H;)I", [("a", A), ("h", "Lr/H;")], "I", [("s", S), ("x", A), ("k", "I")],
        [copy("s", "a"), iff(isA("s"), [nn("h"), store(fieldp("h", "r.H", "c"), I(1)), call(USE + "noop()V", []), assign("k", call(USE + "get()I", [])),
                                        nn("a"), store(fieldp("a", "r.A", "n"), load("k")), narrow("x", "s"), ret(I(1))], [ret(I(0))])]),
    method(USE + "noop()V", [], "V", [], [ret()]),
    method(USE + "get()I", [], "I", [], [ret(I(3))])],
    tree(extra=[rec("r.H", "final", "java.lang.Object", [field("c", "I")])])),
  V(), ACC(USE + "n(Lr/A;Lr/H;)I", writes="a,h"))
# A43 a switch keeps the entry state in each case body.
D("a43-switch-body", one("n(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S), ("x", A)],
    [copy("s", "a"), iff(isA("s"), [switch(load("k"), [([1], [narrow("x", "s"), ret(I(1))])], [ret(I(2))])], [ret(I(0))])]), V())
# A44 a loop with a proving break: after the loop the fact holds, though the body kills s after the test.
D("a44-loop-break-proves", one("n(Lr/A;Lr/B;)I", [("a", A), ("b", B)], "I", [("s", S), ("x", A)],
    [copy("s", "a"), loop(0, [iff(isA("s"), [brk(0)], []), copy("s", "b"), cont(0)]), narrow("x", "s"), ret(I(1))]), V())
# A45 the same loop with a second break that proves nothing: the meet of the break states loses the fact.
D("a45-loop-two-breaks", one("n(Lr/A;Lr/B;I)I", [("a", A), ("b", B), ("k", "I")], "I", [("s", S), ("x", A)],
    [copy("s", "a"), loop(0, [iff(isA("s"), [brk(0)], []), iff(cmp("icmpeq", load("k"), I(0)), [brk(0)], []), copy("s", "b"), cont(0)]), narrow("x", "s"), ret(I(1))]),
  V("V-NARROW-1"))
# A46 a back edge that copies: s = t inside the loop, t a copy made under the test, keeps s's class.
D("a46-loop-copy-back", one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("t", S), ("x", A), ("i", "I")],
    [copy("s", "a"), assign("i", I(0)), iff(isA("s"), [copy("t", "s"), loop(0, [narrow("x", "s"), copy("s", "t"), assign("i", binop("iadd", load("i"), I(1))),
                                                                       iff(cmp("icmplt", load("i"), I(3)), [cont(0)], [brk(0)])]), ret(I(1))], [ret(I(0))])]), V())
# A47 an outline is read at its call site: after an if whose two edges meet, the fact is gone, so the outline's narrowing is unproved.
D("a47-outline-after-meet", one("n(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S), ("x", A)],
    [copy("s", "a"), iff(isA("s"), [], []), iff(cmp("icmpeq", load("k"), I(0)), [outlined(0)], []), ret(I(0))],
    outlines=[(0, [narrow("x", "s"), ret(I(1))])]), V("V-NARROW-1"))
# A48 the copy tested, the copy overwritten, the original narrowed: the original keeps the class (and the reverse).
D("a48-copy-tested", one("n(Lr/A;Lr/B;)I", [("a", A), ("b", B)], "I", [("s", S), ("t", S), ("x", A)],
    [copy("s", "a"), copy("t", "s"), iff(isA("t"), [copy("t", "b"), narrow("x", "s"), ret(I(1))], [ret(I(0))])]), V())
D("a49-copy-tested-killed", one("n(Lr/A;Lr/B;)I", [("a", A), ("b", B)], "I", [("s", S), ("t", S), ("x", A)],
    [copy("s", "a"), copy("t", "s"), iff(isA("t"), [copy("t", "b"), narrow("x", "t"), ret(I(1))], [ret(I(0))])]), V("V-NARROW-1"))
# A50 the test inside a larger condition proves nothing; a nullcmp proves nothing.
D("a50-test-in-binop", one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("x", A)],
    [copy("s", "a"), iff(cmp("icmpne", binop("iand", test("r.A", load("s")), I(1)), I(0)), [narrow("x", "s"), ret(I(1))], [ret(I(0))])]), V("V-NARROW-1"))
D("a51-nullcmp", one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("x", A)],
    [copy("s", "a"), iff(nullcmp("notnull", load("s")), [narrow("x", "s"), ret(I(1))], [ret(I(0))])]), V("V-NARROW-1"))
# A52 the narrowing of a null constant: the T edge proves A for s syntactically (never taken on the JVM): valid, and accepted.
D("a52-narrow-null-local", one("n()I", [], "I", [("s", S), ("x", A), ("r", "I")],
    [assign("s", null(S)), iff(isA("s"), [narrow("x", "s"), nn("x"), assign("r", loadf("x", "r.A", "n")), ret(load("r"))], [ret(I(0))])]), V(), ACC(USE + "n()I"))
# A53 an ordinary downward assignment without the flag is no validator violation: the checker refuses the flow (ownership 3.1).
D("a53-down-no-flag", one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("x", A)],
    [copy("s", "a"), iff(isA("s"), [copy("x", "s"), ret(I(1))], [ret(I(0))])]), V(), REJ(USE + "n(Lr/A;)I", "UNSUPPORTED_TYPE:Lr/A;"))
# A54 the member order: a reader accepts any order of members (section 9), the writer alone is canonical (2.6.1, 3.3): both valid.
d = one("n(Lr/A;)I", [("a", A)], "I", [("s", S), ("x", A)],
    [copy("s", "a"), iff(isA("s"), [{"k": "assign", "local": "x", "value": load("s"), "line": 3, "narrow": True}, ret(I(1))], [ret(I(0))])])
D("a54-order-narrow-line", d, V())
d = one("n(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(I(0))],
    [rec("r.A", "final", "r.M"), rec("r.B", "final", "r.S"), {"name": "r.M", "kind": "abstract", "super": "r.S", "fields": [], "permitted": ["r.A"], "sealed": True}, rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"])])
D("a55-order-permitted-sealed", d, V())

# ---- B. the checker: ownership 3.1 ------------------------------------------------------------------------------------------
# B01 a test on a maybe-null local (M(p) after a join of a and null): section 4 lists no test among the uses, 3.1 says a test reads the
# tag and nothing else, and 3.2.4 gives 0 on null. The text accepts; see expected/findings.txt (F1).
D("b01-test-maybe-null", one("t(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S)],
    [iff(cmp("icmpne", load("k"), I(0)), [copy("s", "a")], [assign("s", null(S))]), ret(test("r.B", load("s")))]), V(), ACC(USE + "t(Lr/A;I)I"))
# B02 a test on a local with two paths (a or b): no use, so no AMBIGUOUS_PATH (F1).
D("b02-test-two-paths", one("t(Lr/A;Lr/B;I)I", [("a", A), ("b", B), ("k", "I")], "I", [("s", S)],
    [iff(cmp("icmpne", load("k"), I(0)), [copy("s", "a")], [copy("s", "b")]), ret(test("r.B", load("s")))]), V(), ACC(USE + "t(Lr/A;Lr/B;I)I"))
# B03 the narrowing of a maybe-null local, refined by check.nonnull before the field read (F1). Round 2: its statements carry lines
# 1 to 9 in document order, so the pin says where each reason is (the test is line 4, the narrowing 5, the check 6, the field read 7).
def lines(stmts, n=None):
    """Numbers the statements in document order (an if before its arms), from 1."""
    n = n if n is not None else [0]
    for st in stmts:
        n[0] += 1
        st["line"] = n[0]
        for key in ("then", "else", "body", "default"):
            if isinstance(st.get(key), list): lines(st[key], n)
    return stmts
D("b03-narrow-maybe-null", one("t(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S), ("x", A), ("r", "I")],
    lines([iff(cmp("icmpne", load("k"), I(0)), [copy("s", "a")], [assign("s", null(S))]),
           iff(isA("s"), [narrow("x", "s"), nn("x"), assign("r", loadf("x", "r.A", "n")), ret(load("r"))], [ret(I(-1))])])), V(), ACC(USE + "t(Lr/A;I)I", reads="a"))
# B03c round 2, b03's control with no tree construct: x is a or null, then check.nonnull x and the field read (ownership section 4,
# "The two null refinements": the check refines M(p) to Ref(p); KN4 (b), whose code the text's "Handoff" gives to M6-T1e).
D("b03c-nonnull-maybe-null", one("t(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("x", A), ("r", "I")],
    lines([iff(cmp("icmpne", load("k"), I(0)), [copy("x", "a")], [assign("x", null(A))]),
           nn("x"), assign("r", loadf("x", "r.A", "n")), ret(load("r"))])), V(), ACC(USE + "t(Lr/A;I)I", reads="a", cw="no"))
# B04 N7 (b): two aliases of one node value; a write through a narrowing of one, a read through a narrowing of the other.
D("b04-aliases", one("t(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S), ("t", S), ("x", A), ("y", A), ("r", "I")],
    [copy("s", "a"), copy("t", "s"), iff(isA("t"), [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("k")),
                                                      narrow("y", "t"), nn("y"), assign("r", loadf("y", "r.A", "n")), ret(load("r"))], [ret(I(-1))])]),
  V(), ACC(USE + "t(Lr/A;I)I", reads="a", writes="a"))
# B05 N7 (a): the root is a variant parameter; a narrowing to the sibling variant and a write through it (dead on the JVM and in the model).
# M6-T4b-f1 (ownership 4, "Typed junctions", and the write rule): the store's place field(b, r.B, m) is a junction at P(0), whose class is
# r.A only; r.B is not a class of it, so it forms no slot and writes nothing, and b is Ref with reference classes on both sides, so the
# state after it is bottom. Until M6-T4b-f1, writes=[a].
D("b05-dead-sibling", one("t(Lr/A;)I", [("a", A)], "I", [("s", S), ("b", B)],
    [copy("s", "a"), iff(isA("s", "r.B"), [narrow("b", "s"), nn("b"), store(fieldp("b", "r.B", "m"), I(7)), ret(I(7))], [ret(I(0))])],
    tree(b_fields=(field("m", "I"),))),
  V(), ACC(USE + "t(Lr/A;)I"))
# B06 N7 (c): the classes. T1 mixed (A owned under M, B value): every node owned. Each tree is a document of its own.
D("b06-kinds-mixed", one("t(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(test("r.B", load("s")))]),
  V(), K("r.A", "OWNED"), K("r.B", "VALUE"), K("r.M", "OWNED"), K("r.S", "OWNED"))
D("b07-kinds-all-value", one("t(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(test("r.B", load("s")))], tree(a_fields=(field("n", "I", True),))),
  V(), K("r.A", "VALUE"), K("r.B", "VALUE"), K("r.M", "VALUE"), K("r.S", "VALUE"))
# the value variant below M, the owned one directly below S: the inner node's variants are all values, the root's are not
D("b08-kinds-value-subtree", one("t(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(test("r.B", load("s")))],
    tree(a_fields=(field("n", "I", True),), b_fields=(field("m", "I"),))),
  V(), K("r.A", "VALUE"), K("r.B", "OWNED"), K("r.M", "VALUE"), K("r.S", "OWNED"))
# a node with an instance field: every node of the tree open; the variant below that node open (its chain); the other variant keeps its type
D("b09-kinds-node-field", one("t(Lr/B;)I", [("b", B)], "I", [], [ret(I(0))], tree(m_fields=(field("hidden", "I", True),))),
  V(), K("r.A", "OPEN"), K("r.B", "VALUE"), K("r.M", "OPEN"), K("r.S", "OPEN"))
# an open variant (a float field) opens every node; the other variant keeps its type
D("b10-kinds-open-variant", one("t(Lr/B;)I", [("b", B)], "I", [], [ret(I(0))], tree(a_fields=(field("f", "F", True),))),
  V(), K("r.A", "OPEN"), K("r.B", "VALUE"), K("r.M", "OPEN"), K("r.S", "OPEN"))
# a node-typed field (the recursive tree) is open, so is its variant and every node
D("b11-kinds-recursive", one("t(Lr/B;)I", [("b", B)], "I", [], [ret(I(0))], tree(a_fields=(field("next", S),))),
  V(), K("r.A", "OPEN"), K("r.B", "VALUE"), K("r.M", "OPEN"), K("r.S", "OPEN"))
# a final class outside the tree with a field of a variant's type is a type (a variant is a type at fields); with a node's type it was
# open in M6-T4c's first form. M6-T4e's reviewer step before round 1 (docs/ownership.md 3.1 under promise v4): "A node-typed field is
# judged in the same least fixed point as the other class-typed fields: it is supported when that node is supported", so G is owned (S's
# variant A is), and t lists closed_world, since G's field names the node S (section 8, item 7)
D("b12-kinds-holder", doc([method(USE + "t(Lr/H;Lr/G;)I", [("h", "Lr/H;"), ("g", "Lr/G;")], "I", [], [ret(I(0))])],
    tree(extra=[rec("r.H", "final", "java.lang.Object", [field("a", A)]), rec("r.G", "final", "java.lang.Object", [field("s", S)])])),
  V(), K("r.H", "OWNED"), K("r.G", "OWNED"), ACC(USE + "t(Lr/H;Lr/G;)I"))
# B13 KS7, the first boundary: a node as a parameter, as a result, as this, and a static method declared on a node. M6-T4e's reviewer
# step before round 1 (3.1, "The boundary (promise v4)"): "A supported node is a type at every ordinary class boundary", so p is accepted;
# r returns its owned parameter, injected into S: ALIAS_RETURN, as for a final class ("All rules for alias arguments, stores, returns and
# ambiguous paths continue"); "An ordinary instance method declared on a node is judged with its node-typed this by the same rules" (S#g);
# a static method declared on a node is an ordinary method, its class named only by an instance method or a constructor (section 8, item
# 7: no closed_world); and the node constructor "presents one as an entry": UNSUPPORTED_TYPE of the node.
D("b13-boundary", doc([
    method(USE + "p(Lr/S;)I", [("s", S)], "I", [], [ret(I(0))]),
    method(USE + "r(Lr/A;)Lr/S;", [("a", A)], S, [("s", S)], [copy("s", "a"), ret(load("s"))]),
    method("r.S#g()I", [("this", S)], "I", [], [ret(I(0))]),
    method("r.M#h()I", [], "I", [], [ret(I(0))]),
    method("r.M#<init>()V", [("this", M)], "V", [], [ret()])], tree()),
  V(), ACC(USE + "p(Lr/S;)I"), REJ(USE + "r(Lr/A;)Lr/S;", "ALIAS_RETURN"),
  ACC("r.S#g()I"), ACC("r.M#h()I", cw="no"), REJ("r.M#<init>()V", "UNSUPPORTED_TYPE:Lr/M;"))
# B14 a local of an open node (a node with a field) and a parameter of the variant under it.
D("b14-open-node-local", doc([
    method(USE + "l(Lr/B;)I", [("b", B)], "I", [("s", S)], [copy("s", "b"), ret(test("r.B", load("s")))]),
    method(USE + "v(Lr/A;)I", [("a", A)], "I", [], [ret(I(0))])], tree(m_fields=(field("hidden", "I", True),))),
  V(), REJ(USE + "l(Lr/B;)I", "UNSUPPORTED_TYPE:Lr/S;"), REJ(USE + "v(Lr/A;)I", "UNSUPPORTED_TYPE:Lr/A;"))
# B15 flows: into an ancestor node (ok), node into its ancestor (ok), into a sibling variant, downward without the flag, unlisted into the root.
D("b15-flows-ok", one("f(Lr/A;)I", [("a", A)], "I", [("m", M), ("s", S)], [copy("m", "a"), copy("s", "m"), ret(test("r.A", load("s")))]), V(), ACC(USE + "f(Lr/A;)I"))
D("b16-flow-sibling", one("f(Lr/A;)I", [("a", A)], "I", [("b", B)], [copy("b", "a"), ret(I(0))]), V(), REJ(USE + "f(Lr/A;)I", "UNSUPPORTED_TYPE:Lr/B;"))
D("b17-flow-unlisted", one("f(Lr/U;)I", [("u", U)], "I", [("s", S)], [copy("s", "u"), ret(I(0))], tree(extra=[rec("r.U", "final", "r.S")])),
  V(), REJ(USE + "f(Lr/U;)I", "UNSUPPORTED_TYPE:Lr/U;,UNSUPPORTED_TYPE:Lr/S;"))
# B18 closed_world: the test's method lists it, so does its caller (the activation); a node local alone was no trigger in M6-T4c's text.
# M6-T4e's reviewer step before round 1 (section 8, "M6's node trigger": "A plain injection into a node local therefore lists it too"):
# plain lists it.
D("b18-closed-world", doc([
    method(USE + "callee(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(test("r.B", load("s")))]),
    method(USE + "caller(Lr/A;)I", [("a", A)], "I", [("r", "I")], [nn("a"), assign("r", call(USE + "callee(Lr/A;)I", [load("a")])), ret(load("r"))]),
    method(USE + "plain(Lr/A;)I", [("a", A)], "I", [("s", S)], [copy("s", "a"), ret(I(0))])], tree()),
  V(), ACC(USE + "callee(Lr/A;)I"), ACC(USE + "caller(Lr/A;)I"), ACC(USE + "plain(Lr/A;)I"))
# B19 a call selecting a node's method through a variant receiver is UNKNOWN_EXTERNAL; a variant's own method is an ordinary callee.
# M6-T4e's reviewer step before round 1 (3.1, "Dispatch"): "A single selected node method is judged by the ordinary callable closure and
# its node-typed receiver", so viaNode is accepted, closed_world for its cha call and the node its callee names.
D("b19-node-method-call", doc([
    method("r.M#g()I", [("this", M)], "I", [], [ret(I(0))]),
    method("r.A#own()I", [("this", A)], "I", [("r", "I")], [nn("this"), assign("r", loadf("this", "r.A", "n")), ret(load("r"))]),
    method(USE + "viaNode(Lr/A;)I", [("a", A)], "I", [("r", "I")], [nn("a"), assign("r", call("r.M#g()I", [load("a")], "cha")), ret(load("r"))]),
    method(USE + "viaOwn(Lr/A;)I", [("a", A)], "I", [("r", "I")], [nn("a"), assign("r", call("r.A#own()I", [load("a")], "exact")), ret(load("r"))])], tree()),
  V(), ACC(USE + "viaNode(Lr/A;)I"), ACC(USE + "viaOwn(Lr/A;)I", reads="a", cw="no"))
# B20 the equally named field on two variants, read through two narrowings and joined: section 4 names a field step by its name
# ("the name is enough"), so the two paths are one and the join is Ref((P(0), .w)); the text accepts with reads=[a] (F2).
D("b20-same-name-join", one("t(Lr/A;)I", [("a", A)], "I", [("s", S), ("x", A), ("y", B), ("w", "[I"), ("r", "I")],
    [copy("s", "a"), iff(isA("s"), [narrow("x", "s"), nn("x"), assign("w", loadf("x", "r.A", "w"))],
                         [iff(isA("s", "r.B"), [narrow("y", "s"), nn("y"), assign("w", loadf("y", "r.B", "w"))], [ret(I(0))])]),
     nn("w"), assign("r", alen("w")), ret(load("r"))], tree(b_fields=(field("w", "[I", True),))),
  V(), ACC(USE + "t(Lr/A;)I", reads="a"))
# B21 a narrowed owned value returned: ALIAS_RETURN as before (3.1: "All rules for alias ... returns ... continue").
D("b21-alias-return", one("t(Lr/A;)Lr/A;", [("a", A)], A, [("s", S), ("x", A)],
    [copy("s", "a"), iff(isA("s"), [narrow("x", "s"), ret(load("x"))], [ret(load("a"))])]), V(), REJ(USE + "t(Lr/A;)Lr/A;", "ALIAS_RETURN"))
# B22 a value variant narrowed and written outside its constructor: rule 4 continues.
D("b22-value-write", one("t(Lr/B;)I", [("b", B)], "I", [("s", S), ("y", B)],
    [copy("s", "b"), iff(isA("s", "r.B"), [narrow("y", "s"), nn("y"), store(fieldp("y", "r.B", "m"), I(1)), ret(I(1))], [ret(I(0))])],
    tree(a_fields=(field("n", "I", True),), b_fields=(field("m", "I", True),))),
  V(), REJ(USE + "t(Lr/B;)I", "NULLABLE_FIELD"))
# B23 a variant's constructor is the earlier final-class rule (no node constructor call: the lifter drops it).
D("b23-variant-ctor", doc([method("r.A#<init>(I)V", [("this", A), ("n", "I")], "V", [],
    [nn("this"), store(fieldp("this", "r.A", "n"), load("n")), ret()])], tree(a_fields=(field("n", "I"),))),
  V(), ACC("r.A#<init>(I)V", cw="no"))
# B24 `new` of a node: no node is allocated (3.1); the JVM throws InstantiationError and L31 refuses it. A hand-written document must be
# refused by the validator or the checker, not reach the emitter.
D("b24-new-node", one("t()I", [], "I", [("m", M), ("s", S)], [assign("m", new("r.M")), copy("s", "m"), ret(test("r.A", load("s")))]),
  V("V-NEW-2"))
# B25 a test on a local of a node of an all-value tree, and a narrowing to its value variant then a copy out: value copies.
D("b25-value-narrow-copy", one("t(Lr/B;)I", [("b", B)], "I", [("s", S), ("y", B), ("z", B), ("r", "I")],
    [copy("s", "b"), iff(isA("s", "r.B"), [narrow("y", "s"), copy("z", "y"), nn("z"), assign("r", loadf("z", "r.B", "m")), ret(load("r"))], [ret(I(0))])],
    tree(a_fields=(field("n", "I", True),), b_fields=(field("m", "I", True),))),
  V(), ACC(USE + "t(Lr/B;)I", reads="b"))

# ---- C. the model: one document the checker accepts whole, built and run (naming, "Closed class trees"; ir-spec 4.1) ------------
def M_(name, params, ret_t, locals_, body): return method(USE + name, params, ret_t, locals_, body)
model = doc([
    # the two aliases: the write through x is seen through y, and a is written
    M_("aliases(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S), ("t", S), ("x", A), ("y", A), ("r", "I")],
       [copy("s", "a"), copy("t", "s"), iff(isA("t"), [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("k")),
                                                         narrow("y", "t"), nn("y"), assign("r", loadf("y", "r.A", "n")), ret(load("r"))], [ret(I(-1))])]),
    # the dead sibling arm: a is an A, so the write through b never runs
    M_("dead(Lr/A;)I", [("a", A)], "I", [("s", S), ("b", B)],
       [copy("s", "a"), iff(isA("s", "r.B"), [narrow("b", "s"), nn("b"), store(fieldp("b", "r.B", "m"), I(7)), ret(I(7))], [ret(I(0))])]),
    # the tags: bit i of the result is a test's value
    M_("tags(Lr/A;Lr/B;)I", [("a", A), ("b", B)], "I", [("s", S), ("t", S), ("r", "I")],
       [copy("s", "a"), copy("t", "b"),
        assign("r", binop("ior", binop("ior", test("r.A", load("s")), binop("ishl", test("r.M", load("s")), I(1))),
                          binop("ior", binop("ishl", test("r.B", load("s")), I(2)), binop("ishl", test("r.S", load("s")), I(3))))),
        assign("r", binop("ior", load("r"), binop("ior", binop("ishl", test("r.B", load("t")), I(4)), binop("ior", binop("ishl", test("r.M", load("t")), I(5)), binop("ishl", test("r.S", load("t")), I(6)))))),
        ret(load("r"))]),
    # null through two injections: every test gives 0
    M_("nulls()I", [], "I", [("m", M), ("s", S), ("r", "I")],
       [assign("m", null(M)), copy("s", "m"), assign("r", binop("ior", test("r.A", load("s")), binop("ior", test("r.M", load("s")), test("r.S", load("s"))))), ret(load("r"))]),
    # the chain S -> M -> A, the field read through the last
    M_("chain(Lr/A;)I", [("a", A)], "I", [("s", S), ("m", M), ("x", A), ("r", "I")],
       [copy("s", "a"), iff(isA("s"), [narrow("m", "s"), narrow("x", "m"), nn("x"), assign("r", loadf("x", "r.A", "n")), ret(load("r"))], [ret(I(-1))])]),
    # a node operand tested as itself and as its variant after a projection to the intermediate node
    M_("mid(Lr/A;)I", [("a", A)], "I", [("s", S), ("m", M), ("r", "I")],
       [copy("s", "a"), iff(isA("s", "r.M"), [narrow("m", "s"), assign("r", binop("ior", test("r.A", load("m")), binop("ishl", test("r.M", load("m")), I(1)))), ret(load("r"))], [ret(I(-1))])]),
    # a write through a narrowed alias, then the tags of the node local again: the variant is preserved
    M_("rewrap(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S), ("x", A), ("r", "I")],
       [copy("s", "a"), iff(isA("s"), [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("k")),
                                        assign("r", binop("ior", test("r.A", load("s")), binop("ishl", test("r.M", load("s")), I(1)))), ret(load("r"))], [ret(I(-1))])]),
    # an array field written through one narrowing and read through another
    M_("arr(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S), ("x", A), ("y", A), ("w", "[I"), ("w2", "[I"), ("r", "I")],
       [copy("s", "a"), iff(isA("s"), [narrow("x", "s"), nn("x"), assign("w", loadf("x", "r.A", "w")), nn("w"), cidx("w", I(0)), store(elemp("w", I(0)), load("k")),
                                        narrow("y", "s"), nn("y"), assign("w2", loadf("y", "r.A", "w")), nn("w2"), cidx("w2", I(0)), assign("r", loade("w2", I(0))), ret(load("r"))], [ret(I(-1))])]),
    # a loop: the narrowing each pass writes the counter; after the loop the field holds the last
    M_("loop(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S), ("x", A), ("y", A), ("i", "I"), ("r", "I")],
       [copy("s", "a"), assign("i", I(0)), iff(isA("s"), [loop(0, [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("i")), assign("i", binop("iadd", load("i"), I(1))),
                                                                  iff(cmp("icmplt", load("i"), load("k")), [cont(0)], [brk(0)])]),
                                                         narrow("y", "s"), nn("y"), assign("r", loadf("y", "r.A", "n")), ret(load("r"))], [ret(I(-1))])]),
    # the other variant injected and narrowed back, its field read
    M_("bval(Lr/B;)I", [("b", B)], "I", [("s", S), ("y", B), ("r", "I")],
       [copy("s", "b"), iff(isA("s", "r.B"), [narrow("y", "s"), nn("y"), assign("r", loadf("y", "r.B", "m")), ret(load("r"))], [ret(I(-1))])]),
], tree(a_fields=(field("n", "I"), field("w", "[I", True)), b_fields=(field("m", "I"),)))
# M6-T4b-f1: dead's store is b05's untyped junction (no slot, no write, bottom after it), so dead writes nothing (until then writes=[a])
# and its run's post is [] (docs/value-format.md: post holds the written parameters, [] when none is written; until then [a0]).
D("c01-model", model, V(),
  ACC(USE + "aliases(Lr/A;I)I", reads="a", writes="a"), ACC(USE + "dead(Lr/A;)I"), ACC(USE + "tags(Lr/A;Lr/B;)I"), ACC(USE + "nulls()I"),
  ACC(USE + "chain(Lr/A;)I", reads="a"), ACC(USE + "mid(Lr/A;)I"), ACC(USE + "rewrap(Lr/A;I)I", writes="a"), ACC(USE + "arr(Lr/A;I)I", reads="a", writes="a"),
  ACC(USE + "loop(Lr/A;I)I", reads="a", writes="a"), ACC(USE + "bval(Lr/B;)I", reads="b"))
V1 = "achates-value/0.1"
def run(id_, args, ok, post):
    MODEL.append(f'{USE}{id_}\t{{"v":"{V1}","args":{json.dumps(args, separators=(",", ":"))}}}\t{{"v":"{V1}","ok":{json.dumps(ok, separators=(",", ":"))},"post":{json.dumps(post, separators=(",", ":"))}}}')
a0 = {"n": 4, "w": [3]}
run("aliases(Lr/A;I)I", [a0, 9], 9, [{"n": 9, "w": [3]}])
run("aliases(Lr/A;I)I", [a0, -2147483648], -2147483648, [{"n": -2147483648, "w": [3]}])
run("dead(Lr/A;)I", [a0], 0, [])
run("tags(Lr/A;Lr/B;)I", [a0, {"m": 1}], 1 | 2 | 8 | 16 | 64, [])
run("nulls()I", [], 0, [])
run("chain(Lr/A;)I", [{"n": -7, "w": []}], -7, [])
run("mid(Lr/A;)I", [a0], 3, [])
run("rewrap(Lr/A;I)I", [a0, 5], 3, [{"n": 5, "w": [3]}])
run("arr(Lr/A;I)I", [a0, 11], 11, [{"n": 4, "w": [11]}])
run("loop(Lr/A;I)I", [a0, 3], 2, [{"n": 2, "w": [3]}])
run("loop(Lr/A;I)I", [a0, 0], 0, [{"n": 0, "w": [3]}])
run("bval(Lr/B;)I", [{"m": 42}], 42, [])

# ---- D. round 1: the checker on the rules the change keeps (ownership 3.1, section 8 item 7, ir-spec 6.1) -------------------
K_, H_ = "Lr/K;", "Lr/H;"
def exact(target, args): return call(target, args, "exact")
# the spec's tree with the fields the call-result probes need: A {n, k (an owned final class K), w}, B {m}
def rtree(extra=()):
    return [rec("r.A", "final", "r.M", [field("n", "I"), field("k", K_), field("w", "[I", True)]), rec("r.B", "final", "r.S", [field("m", "I")]),
            rec("r.M", "abstract", "r.S", [], ["r.A"]), rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"]),
            rec("r.K", "final", "java.lang.Object", [field("x", "I")])] + list(extra)
CTOR_K = method("r.K#<init>()V", [("this", K_)], "V", [], [ret()])
CTOR_A = method("r.A#<init>()V", [("this", A)], "V", [("t", K_), ("v", "[I")],
    [assign("t", new("r.K")), exact("r.K#<init>()V", [load("t")]), nn("this"), store(fieldp("this", "r.A", "k"), load("t")),
     cnew(I(1)), assign("v", newarray("[I", I(1))), store(fieldp("this", "r.A", "w"), load("v")), ret()])
MK_A = method(USE + "mkA()Lr/A;", [], A, [("x", A)], [assign("x", new("r.A")), exact("r.A#<init>()V", [load("x")]), ret(load("x"))])
HELPERS = [CTOR_K, CTOR_A, MK_A]
HELPERS_OK = [ACC("r.K#<init>()V", cw="no"), ACC("r.A#<init>()V", cw="no"), ACC(USE + "mkA()Lr/A;", cw="no")]
# s : S := mkA() (the result root's local has a node type), then the narrowing; the shape of a node-typed call-result root
def fromCall(arm): return [assign("s", call(USE + "mkA()Lr/A;", [])), iff(isA("s"), [narrow("x", "s")] + arm, [ret(I(-1))])]
# D01 a variant constructor calling its node's constructor (no dropped delegation): 6.1 "a call of any other node constructor ... is
# L33's UNKNOWN_EXTERNAL:<callee id> at the call site"; the node constructor itself has a node-typed this (3.1).
D("d01-node-ctor-call", doc([method("r.A#<init>()V", [("this", A)], "V", [], [exact("r.M#<init>()V", [load("this")]), ret()]),
                             method("r.M#<init>()V", [("this", M)], "V", [], [ret()])], tree(a_fields=())),
  V(), REJ("r.A#<init>()V", "UNKNOWN_EXTERNAL:r.M#<init>()V"), REJ("r.M#<init>()V", "UNSUPPORTED_TYPE:Lr/M;"))
# D02 a narrowing of a borrowed parameter stored into a field: 3.1 "All rules for alias arguments, stores ... continue".
D("d02-alias-store", one("st(Lr/A;Lr/H;)I", [("a", A), ("h", H_)], "I", [("s", S), ("x", A)],
    [copy("s", "a"), iff(isA("s"), [narrow("x", "s"), nn("h"), store(fieldp("h", "r.H", "a"), load("x")), ret(I(1))], [ret(I(0))])],
    tree(extra=[rec("r.H", "final", "java.lang.Object", [field("a", A)])])),
  V(), REJ(USE + "st(Lr/A;Lr/H;)I", "ALIAS_STORE"))
# D03 the node-typed fresh root moved twice through one narrowing: the second store holds a path, an alias.
D("d03-move-twice", doc(HELPERS + [method(USE + "mv2(Lr/H;Lr/H;)I", [("h", H_), ("h2", H_)], "I", [("s", S), ("x", A)],
    fromCall([nn("h"), store(fieldp("h", "r.H", "a"), load("x")), nn("h2"), store(fieldp("h2", "r.H", "a"), load("x")), ret(I(1))]))],
    rtree([rec("r.H", "final", "java.lang.Object", [field("a", A)])])),
  V(), *HELPERS_OK, REJ(USE + "mv2(Lr/H;Lr/H;)I", "ALIAS_STORE"))
# D04 the only test is in an outline: section 8, "a test ... anywhere in the activation" lists closed_world.
D("d04-cw-outline", one("ol(Lr/A;)I", [("a", A)], "I", [("s", S), ("r", "I")], [copy("s", "a"), outlined(0)],
    outlines=[(0, [assign("r", test("r.B", load("s"))), ret(load("r"))])]), V(), ACC(USE + "ol(Lr/A;)I"))
# D05 the only test is in a statement no execution reaches (after the check of a Null local: the state is unreachable, section 5):
# "including unreachable statements" lists closed_world all the same; the method is accepted (the check throws on every run).
D("d05-cw-unreachable", one("un()I", [], "I", [("s", S), ("r", "I")], [assign("s", null(S)), nn("s"), assign("r", test("r.B", load("s"))), ret(load("r"))]),
  V(), ACC(USE + "un()I"))

# ---- E. round 1: the model of node-typed call-result roots and of other forms, built and run (naming, "Closed class trees") -----
# Each document is built alone; models.txt holds <doc> <method> <input> <outcome>. A document named in expected/emit-findings.txt is a
# recorded disagreement: its package fails lake build with the recorded message (STALE once a repair builds and runs it; the reviewer then removes the line).
MODELS = []
def mrun(doc_, id_, args, outcome):
    MODELS.append(f'{doc_}\t{id_}\t{{"v":"{V1}","args":{json.dumps(args, separators=(",", ":"))}}}\t{{"v":"{V1}",{outcome}}}')
def ok(v, post=()): return f'"ok":{json.dumps(v, separators=(",", ":"))},"post":{json.dumps(list(post), separators=(",", ":"))}'
FRESH_A = {"n": 0, "k": {"x": 0}, "w": [0]}
def U(n, params, ret_t, locals_, body, outlines=None): return method(USE + n, params, ret_t, locals_, body, outlines)
BUMP_K = U("bumpK(Lr/K;)V", [("k", K_)], "V", [("t", "I")], [nn("k"), assign("t", loadf("k", "r.K", "x")), store(fieldp("k", "r.K", "x"), binop("iadd", load("t"), I(1))), ret()])
FILL = U("fill([II)V", [("w", "[I"), ("v", "I")], "V", [], [nn("w"), cidx("w", I(0)), store(elemp("w", I(0)), load("v")), ret()])
BUMP_A = U("bumpA(Lr/A;)V", [("a", A)], "V", [("t", "I")], [nn("a"), assign("t", loadf("a", "r.A", "n")), store(fieldp("a", "r.A", "n"), binop("iadd", load("t"), I(1))), ret()])
MK_AK = U("mkAk(Lr/K;)Lr/A;", [("k", K_)], A, [("x", A)], [nn("k"), store(fieldp("k", "r.K", "x"), I(5)), assign("x", new("r.A")), exact("r.A#<init>()V", [load("x")]), ret(load("x"))])
ID_I = U("idI(I)I", [("v", "I")], "I", [], [ret(load("v"))])
roots = [
    # a write through one narrowing of the node-typed result, a read through another
    U("callNode(I)I", [("q", "I")], "I", [("s", S), ("x", A), ("y", A), ("r", "I")],
      fromCall([nn("x"), store(fieldp("x", "r.A", "n"), load("q")), narrow("y", "s"), nn("y"), assign("r", loadf("y", "r.A", "n")), ret(load("r"))])),
    # a store through a K part of it (the path's view of A, then K)
    U("stK(I)I", [("q", "I")], "I", [("s", S), ("x", A), ("kk", K_), ("y", A), ("k2", K_), ("r", "I")],
      fromCall([nn("x"), assign("kk", loadf("x", "r.A", "k")), nn("kk"), store(fieldp("kk", "r.K", "x"), load("q")),
                narrow("y", "s"), nn("y"), assign("k2", loadf("y", "r.A", "k")), nn("k2"), assign("r", loadf("k2", "r.K", "x")), ret(load("r"))])),
    # an element store through its array part, alen and the element through another narrowing
    U("stW(I)I", [("q", "I")], "I", [("s", S), ("x", A), ("w", "[I"), ("y", A), ("w2", "[I"), ("r", "I")],
      fromCall([nn("x"), assign("w", loadf("x", "r.A", "w")), nn("w"), cidx("w", I(0)), store(elemp("w", I(0)), load("q")),
                narrow("y", "s"), nn("y"), assign("w2", loadf("y", "r.A", "w")), nn("w2"), cidx("w2", I(0)), assign("r", loade("w2", I(0))), ret(binop("iadd", load("r"), alen("w2")))])),
    # a fresh K moved into it, read back through another narrowing
    U("mvK(I)I", [("q", "I")], "I", [("s", S), ("x", A), ("t", K_), ("y", A), ("k2", K_), ("r", "I")],
      fromCall([assign("t", new("r.K")), exact("r.K#<init>()V", [load("t")]), nn("t"), store(fieldp("t", "r.K", "x"), load("q")), nn("x"), store(fieldp("x", "r.A", "k"), load("t")),
                narrow("y", "s"), nn("y"), assign("k2", loadf("y", "r.A", "k")), nn("k2"), assign("r", loadf("k2", "r.K", "x")), ret(load("r"))])),
    # the narrowing returned (the fresh object), and its array part returned
    U("retA(I)Lr/A;", [("q", "I")], A, [("s", S), ("x", A)],
      [assign("s", call(USE + "mkA()Lr/A;", [])), iff(isA("s"), [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("q")), ret(load("x"))],
                                                    [assign("x", call(USE + "mkA()Lr/A;", [])), ret(load("x"))])]),
    U("retW(I)[I", [("q", "I")], "[I", [("s", S), ("x", A), ("w", "[I")],
      [assign("s", call(USE + "mkA()Lr/A;", [])), iff(isA("s"), [narrow("x", "s"), nn("x"), assign("w", loadf("x", "r.A", "w")), ret(load("w"))],
                                                    [cnew(I(2)), assign("w", newarray("[I", I(2))), ret(load("w"))])]),
    # the narrowed variant passed to a callee that writes it: written back into its case
    U("wbA(I)I", [("q", "I")], "I", [("s", S), ("x", A), ("y", A), ("r", "I")],
      fromCall([nn("x"), call(USE + "bumpA(Lr/A;)V", [load("x")]), narrow("y", "s"), nn("y"), assign("r", loadf("y", "r.A", "n")), ret(load("r"))])),
    # a callee that writes its argument and returns the fresh A (the result's binder, then the conversion)
    U("wr(Lr/K;I)I", [("k", K_), ("q", "I")], "I", [("s", S), ("x", A), ("y", A), ("r", "I"), ("t", "I")],
      [assign("s", call(USE + "mkAk(Lr/K;)Lr/A;", [load("k")])), iff(isA("s"), [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("q")),
        narrow("y", "s"), nn("y"), assign("r", loadf("y", "r.A", "n")), nn("k"), assign("t", loadf("k", "r.K", "x")), ret(binop("iadd", load("r"), load("t")))], [ret(I(-1))])]),
    # a call result into the node local in a loop: a new object each pass
    U("lp(I)I", [("q", "I")], "I", [("s", S), ("x", A), ("i", "I"), ("r", "I"), ("v", "I")],
      [assign("i", I(0)), assign("r", I(0)),
       loop(0, [iff(cmp("icmpge", load("i"), load("q")), [brk(0)], []), assign("s", call(USE + "mkA()Lr/A;", [])),
                iff(isA("s"), [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("i")), assign("v", loadf("x", "r.A", "n")), assign("r", binop("iadd", load("r"), load("v")))], []),
                assign("i", binop("iadd", load("i"), I(1))), cont(0)]), ret(load("r"))]),
    # tests in other positions: an index, a stored value, a call argument, a switch selector, a shifted operand
    U("pos(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S), ("w", "[I"), ("r", "I"), ("u", "I")],
      [copy("s", "a"), cnew(I(2)), assign("w", newarray("[I", I(2))), nn("w"),
       cidx("w", test("r.A", load("s"))), store(elemp("w", test("r.A", load("s"))), test("r.M", load("s"))),
       assign("u", call(USE + "idI(I)I", [test("r.B", load("s"))])),
       switch(test("r.A", load("s")), [([1], [nn("w"), cidx("w", I(1)), assign("r", loade("w", I(1)))])], [assign("r", I(-5))]),
       ret(binop("iadd", binop("iadd", load("r"), load("u")), binop("ishl", test("r.S", load("s")), I(4))))]),
    # a node local: check.nonnull, a test in a loop's exit, a nullcmp, a narrowing and a write in an outline
    U("forms(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S), ("i", "I"), ("x", A), ("r", "I")],
      [copy("s", "a"), nn("s"), assign("i", I(0)),
       loop(0, [iff(cmp("icmpeq", test("r.A", load("s")), I(0)), [brk(0)], []), assign("i", binop("iadd", load("i"), I(1))), iff(cmp("icmpge", load("i"), load("k")), [brk(0)], []), cont(0)]),
       iff(nullcmp("isnull", load("s")), [ret(I(-9))], []), iff(isA("s"), [outlined(0)], []), ret(I(-1))],
      outlines=[(0, [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("i")), assign("r", loadf("x", "r.A", "n")), ret(load("r"))])]),
]
# the inner tree i: A {n, b : B}, B {m, c : K} (B owned, below S), a variant field of a variant, two levels under the node-typed root
IA, IB, IS, IK = "Li/A;", "Li/B;", "Li/S;", "Li/K;"
itree = [rec("i.A", "final", "i.M", [field("n", "I"), field("b", IB)]), rec("i.B", "final", "i.S", [field("m", "I"), field("c", IK)]),
         rec("i.K", "final", "java.lang.Object", [field("x", "I")]), rec("i.M", "abstract", "i.S", [], ["i.A"]), rec("i.S", "abstract", "java.lang.Object", [], ["i.M", "i.B"])]
iuse = "i.Use#"
ihelp = [method("i.K#<init>()V", [("this", IK)], "V", [], [ret()]),
         method("i.B#<init>(I)V", [("this", IB), ("v", "I")], "V", [("t", IK)],
                [nn("this"), store(fieldp("this", "i.B", "m"), load("v")), assign("t", new("i.K")), exact("i.K#<init>()V", [load("t")]), store(fieldp("this", "i.B", "c"), load("t")), ret()]),
         method("i.A#<init>()V", [("this", IA)], "V", [("t", IB)],
                [assign("t", new("i.B")), exact("i.B#<init>(I)V", [load("t"), I(6)]), nn("this"), store(fieldp("this", "i.A", "b"), load("t")), ret()]),
         method(iuse + "mkA()Li/A;", [], IA, [("x", IA)], [assign("x", new("i.A")), exact("i.A#<init>()V", [load("x")]), ret(load("x"))])]
def iA(s, cls="i.A"): return cmp("icmpne", test(cls, load(s)), I(0))
inner = [
    # the B part read into a node local, narrowed, written; read again through the other narrowings
    method(iuse + "inner(I)I", [("q", "I")], "I", [("s", IS), ("x", IA), ("s2", IS), ("y", IB), ("x2", IA), ("s3", IS), ("y2", IB), ("r", "I")],
      [assign("s", call(iuse + "mkA()Li/A;", [])), iff(iA("s"), [narrow("x", "s"), nn("x"), assign("s2", loadf("x", "i.A", "b")),
        iff(iA("s2", "i.B"), [narrow("y", "s2"), nn("y"), store(fieldp("y", "i.B", "m"), load("q")), narrow("x2", "s"), nn("x2"), assign("s3", loadf("x2", "i.A", "b")),
           iff(iA("s3", "i.B"), [narrow("y2", "s3"), nn("y2"), assign("r", loadf("y2", "i.B", "m")), ret(load("r"))], [ret(I(-3))])], [ret(I(-2))])], [ret(I(-1))])]),
    # two levels: the K of the B of the A under the node-typed root, written through a K local
    method(iuse + "deep2(I)I", [("q", "I")], "I", [("s", IS), ("x", IA), ("bb", IB), ("cc", IK), ("x2", IA), ("b2", IB), ("c2", IK), ("r", "I")],
      [assign("s", call(iuse + "mkA()Li/A;", [])), iff(iA("s"), [narrow("x", "s"), nn("x"), assign("bb", loadf("x", "i.A", "b")), nn("bb"), assign("cc", loadf("bb", "i.B", "c")),
        nn("cc"), store(fieldp("cc", "i.K", "x"), load("q")), narrow("x2", "s"), nn("x2"), assign("b2", loadf("x2", "i.A", "b")), nn("b2"), assign("c2", loadf("b2", "i.B", "c")),
        nn("c2"), assign("r", loadf("c2", "i.K", "x")), ret(load("r"))], [ret(I(-1))])]),
]
# the mixed tree x of b08 (A a value under M, B owned under S): an owned node narrowed to a value node and injected back
XA, XS, XM = "Lx/A;", "Lx/S;", "Lx/M;"
xtree = [rec("x.A", "final", "x.M", [field("n", "I", True)]), rec("x.B", "final", "x.S", [field("m", "I")]),
         rec("x.M", "abstract", "x.S", [], ["x.A"]), rec("x.S", "abstract", "java.lang.Object", [], ["x.M", "x.B"])]
mixed = [method("x.Use#mixed(Lx/A;)I", [("a", XA)], "I", [("s", XS), ("mm", XM), ("s2", XS), ("y", XA), ("r", "I")],
      [copy("s", "a"), iff(cmp("icmpne", test("x.M", load("s")), I(0)), [narrow("mm", "s"), copy("s2", "mm"),
        iff(cmp("icmpne", test("x.A", load("s2")), I(0)), [narrow("y", "s2"), nn("y"), assign("r", loadf("y", "x.A", "n")), ret(load("r"))], [ret(I(-2))])], [ret(I(-1))])])]
# the when tree w: two empty variants (distinct cases), kotlinc's exhaustive chain with its library default throw (ir-spec 4.1, naming)
WA, WB, WS = "Lw/A;", "Lw/B;", "Lw/S;"
NWB = "kotlin.NoWhenBranchMatchedException"
wtree = [rec("w.A", "final", "w.M", []), rec("w.B", "final", "w.S", []), rec("w.M", "abstract", "w.S", [], ["w.A"]), rec("w.S", "abstract", "java.lang.Object", [], ["w.M", "w.B"]),
         rec(NWB, "class", "java.lang.RuntimeException", [])]
def wchain(): return [iff(cmp("icmpne", test("w.A", load("s")), I(0)), [ret(I(1))], [iff(cmp("icmpne", test("w.B", load("s")), I(0)), [ret(I(2))], [throw(NWB)])])]
when = [method("w.Use#whenA(Lw/A;)I", [("a", WA)], "I", [("s", WS)], [copy("s", "a")] + wchain()),
        method("w.Use#whenB(Lw/B;)I", [("b", WB)], "I", [("s", WS)], [copy("s", "b")] + wchain()),
        method("w.Use#whenNull()I", [], "I", [("s", WS)], [assign("s", null(WS))] + wchain()),
        method("w.Use#empty(Lw/A;Lw/B;)I", [("a", WA), ("b", WB)], "I", [("s", WS), ("t", WS)],
               [copy("s", "a"), copy("t", "b"), ret(binop("ior", binop("ior", test("w.A", load("s")), binop("ishl", test("w.B", load("s")), I(1))),
                                                       binop("ior", binop("ishl", test("w.A", load("t")), I(2)), binop("ishl", test("w.B", load("t")), I(3)))))])]
D("c02-roots", doc(HELPERS + [BUMP_A, MK_AK, ID_I] + roots + ihelp + inner + mixed + when, rtree() + itree + xtree + wtree), V(),
  *HELPERS_OK, ACC(USE + "bumpA(Lr/A;)V", reads="a", writes="a", cw="no"), ACC(USE + "mkAk(Lr/K;)Lr/A;", writes="k", cw="no"), ACC(USE + "idI(I)I", cw="no"),
  ACC(USE + "callNode(I)I"), ACC(USE + "stK(I)I"), ACC(USE + "stW(I)I"), ACC(USE + "mvK(I)I"), ACC(USE + "retA(I)Lr/A;"), ACC(USE + "retW(I)[I"),
  ACC(USE + "wbA(I)I"), ACC(USE + "wr(Lr/K;I)I", reads="k", writes="k"), ACC(USE + "lp(I)I"), ACC(USE + "pos(Lr/A;I)I"), ACC(USE + "forms(Lr/A;I)I", reads="a", writes="a"),
  ACC("i.K#<init>()V", cw="no"), ACC("i.B#<init>(I)V", cw="no"), ACC("i.A#<init>()V", cw="no"), ACC(iuse + "mkA()Li/A;", cw="no"),
  ACC(iuse + "inner(I)I"), ACC(iuse + "deep2(I)I"), ACC("x.Use#mixed(Lx/A;)I", reads="a"),
  ACC("w.Use#whenA(Lw/A;)I"), ACC("w.Use#whenB(Lw/B;)I"), ACC("w.Use#whenNull()I"), ACC("w.Use#empty(Lw/A;Lw/B;)I"))
for q, want in ((7, 7), (-2147483648, -2147483648)): mrun("c02-roots", USE + "callNode(I)I", [q], ok(want))
mrun("c02-roots", USE + "stK(I)I", [5], ok(5))
mrun("c02-roots", USE + "stW(I)I", [4], ok(5))
mrun("c02-roots", USE + "mvK(I)I", [8], ok(8))
mrun("c02-roots", USE + "retA(I)Lr/A;", [9], ok({"n": 9, "k": {"x": 0}, "w": [0]}))
mrun("c02-roots", USE + "retW(I)[I", [1], ok([0]))
mrun("c02-roots", USE + "wbA(I)I", [3], ok(1))
mrun("c02-roots", USE + "wr(Lr/K;I)I", [{"x": 1}, 4], ok(9, [{"x": 5}]))
mrun("c02-roots", USE + "lp(I)I", [4], ok(6))
mrun("c02-roots", USE + "lp(I)I", [0], ok(0))
mrun("c02-roots", USE + "pos(Lr/A;I)I", [{"n": 1, "k": {"x": 2}, "w": [3]}, 0], ok(17))
mrun("c02-roots", USE + "forms(Lr/A;I)I", [{"n": 1, "k": {"x": 2}, "w": [3]}, 3], ok(3, [{"n": 3, "k": {"x": 2}, "w": [3]}]))
mrun("c02-roots", iuse + "inner(I)I", [3], ok(3))
mrun("c02-roots", iuse + "deep2(I)I", [12], ok(12))
mrun("c02-roots", "x.Use#mixed(Lx/A;)I", [{"n": 7}], ok(7))
mrun("c02-roots", "w.Use#whenA(Lw/A;)I", [{}], ok(1))
mrun("c02-roots", "w.Use#whenB(Lw/B;)I", [{}], ok(2))
mrun("c02-roots", "w.Use#whenNull()I", [], f'"throw":"{NWB}"')
mrun("c02-roots", "w.Use#empty(Lw/A;Lw/B;)I", [{}, {}], ok(9))
# F3: the node-typed fresh root moved into a field of the variant's type through its narrowing (the moved value must be the A)
D("c03-move", doc(HELPERS + [U("moveNode(Lr/H;)I", [("h", H_)], "I", [("s", S), ("x", A)],
    [assign("s", call(USE + "mkA()Lr/A;", [])), iff(isA("s"), [narrow("x", "s"), nn("h"), store(fieldp("h", "r.H", "a"), load("x")), ret(I(1))], [ret(I(0))])])],
    rtree([rec("r.H", "final", "java.lang.Object", [field("a", A)])])),
  V(), *HELPERS_OK, ACC(USE + "moveNode(Lr/H;)I", writes="h"))
mrun("c03-move", USE + "moveNode(Lr/H;)I", [{"a": {"n": 4, "k": {"x": 1}, "w": [2]}}], ok(1, [{"a": FRESH_A}]))
# F4: a call that writes through a local of another type (K, an int array) under the node-typed root, written back
D("c04-wb-field", doc(HELPERS + [BUMP_K, U("wbK()I", [], "I", [("s", S), ("x", A), ("kk", K_), ("y", A), ("k2", K_), ("r", "I")],
    fromCall([nn("x"), assign("kk", loadf("x", "r.A", "k")), nn("kk"), call(USE + "bumpK(Lr/K;)V", [load("kk")]),
              narrow("y", "s"), nn("y"), assign("k2", loadf("y", "r.A", "k")), nn("k2"), assign("r", loadf("k2", "r.K", "x")), ret(load("r"))]))], rtree()),
  V(), *HELPERS_OK, ACC(USE + "bumpK(Lr/K;)V", reads="k", writes="k", cw="no"), ACC(USE + "wbK()I"))
mrun("c04-wb-field", USE + "wbK()I", [], ok(1))
def wbw(callee, args):
    return fromCall([nn("x"), assign("w", loadf("x", "r.A", "w")), nn("w"), call(callee, args),
                     narrow("y", "s"), nn("y"), assign("w2", loadf("y", "r.A", "w")), nn("w2"), cidx("w2", I(0)), assign("r", loade("w2", I(0))), ret(load("r"))])
WBW_L = [("s", S), ("x", A), ("w", "[I"), ("y", A), ("w2", "[I"), ("r", "I")]
D("c05-wb-array", doc(HELPERS + [FILL, U("wbW(I)I", [("q", "I")], "I", WBW_L, wbw(USE + "fill([II)V", [load("w"), load("q")]))], rtree()),
  V(), *HELPERS_OK, ACC(USE + "fill([II)V", reads="w", writes="w", cw="no"), ACC(USE + "wbW(I)I"))
mrun("c05-wb-array", USE + "wbW(I)I", [6], ok(6))
D("c06-wb-jdk", doc(HELPERS + [U("jfill(I)I", [("q", "I")], "I", WBW_L, wbw("java.util.Arrays#fill([II)V", [load("w"), load("q")]))], rtree()),
  V(), *HELPERS_OK, ACC(USE + "jfill(I)I"))
mrun("c06-wb-jdk", USE + "jfill(I)I", [-6], ok(-6))

# ---- F. round 2: the repairs' new answers built and run, and the dead sibling arm two steps down (naming, "Projection") ------------
# c07: what F1 and F2's repairs now accept, and F3's root typing in other shapes, each built and run (part E's check 5): tests of a
# maybe-null and of a two-path local (b01, b02), a test in a loop over a two-path local followed by a narrowing (a44), a test after
# the variant was moved into a field, b20's join written and read, a value variant returned into a node local (the mixed tree x),
# a call result into the intermediate node M, and a writing callee's fresh result moved into a field.
H_REC = rec("r.H", "final", "java.lang.Object", [field("a", A)])
JA, JB, JS = "Lj/A;", "Lj/B;", "Lj/S;"
jtree = [rec("j.A", "final", "j.M", [field("n", "I"), field("w", "[I", True)]), rec("j.B", "final", "j.S", [field("w", "[I", True)]),
         rec("j.M", "abstract", "j.S", [], ["j.A"]), rec("j.S", "abstract", "java.lang.Object", [], ["j.M", "j.B"])]
def jA(s, cls="j.A"): return cmp("icmpne", test(cls, load(s)), I(0))
XB = "Lx/B;"
c07 = [
    U("tm(Lr/A;I)I", [("a", A), ("k", "I")], "I", [("s", S)],
      [iff(cmp("icmpne", load("k"), I(0)), [copy("s", "a")], [assign("s", null(S))]), ret(binop("ior", test("r.A", load("s")), binop("ishl", test("r.S", load("s")), I(1))))]),
    U("t2(Lr/A;Lr/B;I)I", [("a", A), ("b", B), ("k", "I")], "I", [("s", S)],
      [iff(cmp("icmpne", load("k"), I(0)), [copy("s", "a")], [copy("s", "b")]), ret(binop("ior", test("r.A", load("s")), binop("ishl", test("r.B", load("s")), I(1))))]),
    U("loopTwo(Lr/A;Lr/B;)I", [("a", A), ("b", B)], "I", [("s", S), ("x", A)],
      [copy("s", "a"), loop(0, [iff(isA("s"), [brk(0)], []), copy("s", "b"), cont(0)]), narrow("x", "s"), ret(I(1))]),
    U("tmv(Lr/H;)I", [("h", H_)], "I", [("x", A), ("s", S)],
      [assign("x", new("r.A")), exact("r.A#<init>()V", [load("x")]), copy("s", "x"), nn("h"), store(fieldp("h", "r.H", "a"), load("x")),
       ret(binop("ior", test("r.A", load("s")), binop("ishl", test("r.B", load("s")), I(1))))]),
    U("viaM(I)I", [("q", "I")], "I", [("m", M), ("s", S), ("x", A), ("y", A), ("r", "I")],
      [assign("m", call(USE + "mkA()Lr/A;", [])), copy("s", "m"),
       iff(isA("s"), [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("q")),
                      iff(isA("m"), [narrow("y", "m"), nn("y"), assign("r", loadf("y", "r.A", "n")), ret(load("r"))], [ret(I(-2))])], [ret(I(-1))])]),
    U("mvWr(Lr/H;Lr/K;I)I", [("h", H_), ("k", K_), ("q", "I")], "I", [("s", S), ("x", A), ("t", A), ("r", "I")],
      [assign("s", call(USE + "mkAk(Lr/K;)Lr/A;", [load("k")])),
       iff(isA("s"), [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("q")), nn("h"), store(fieldp("h", "r.H", "a"), load("x")),
                      assign("t", loadf("h", "r.H", "a")), nn("t"), assign("r", loadf("t", "r.A", "n")), ret(load("r"))], [ret(I(-1))])]),
    method("j.Use#join(Lj/A;)I", [("a", JA)], "I", [("s", JS), ("x", JA), ("y", JB), ("w", "[I"), ("r", "I")],
      [copy("s", "a"), iff(jA("s"), [narrow("x", "s"), nn("x"), assign("w", loadf("x", "j.A", "w"))],
                           [iff(jA("s", "j.B"), [narrow("y", "s"), nn("y"), assign("w", loadf("y", "j.B", "w"))], [ret(I(0))])]),
       nn("w"), cidx("w", I(0)), store(elemp("w", I(0)), I(6)), assign("r", alen("w")), ret(load("r"))]),
    method("x.A#<init>(I)V", [("this", XA), ("v", "I")], "V", [], [nn("this"), store(fieldp("this", "x.A", "n"), load("v")), ret()]),
    method("x.Use#mkA(I)Lx/A;", [("v", "I")], XA, [("x", XA)], [assign("x", new("x.A")), exact("x.A#<init>(I)V", [load("x"), load("v")]), ret(load("x"))]),
    method("x.Use#val(I)I", [("q", "I")], "I", [("s", XS), ("y", XA), ("b", XB), ("r", "I")],
      [assign("s", call("x.Use#mkA(I)Lx/A;", [load("q")])),
       iff(cmp("icmpne", test("x.A", load("s")), I(0)), [narrow("y", "s"), nn("y"), assign("r", loadf("y", "x.A", "n")), ret(load("r"))],
           [iff(cmp("icmpne", test("x.B", load("s")), I(0)), [narrow("b", "s"), nn("b"), store(fieldp("b", "x.B", "m"), I(1)), ret(I(-1))], [ret(I(-2))])])]),
]
D("c07-repairs", doc(HELPERS + [MK_AK] + c07, rtree([H_REC]) + jtree + xtree), V(),
  *HELPERS_OK, ACC(USE + "mkAk(Lr/K;)Lr/A;", writes="k", cw="no"),
  ACC(USE + "tm(Lr/A;I)I"), ACC(USE + "t2(Lr/A;Lr/B;I)I"), ACC(USE + "loopTwo(Lr/A;Lr/B;)I"), ACC(USE + "tmv(Lr/H;)I", writes="h"), ACC(USE + "viaM(I)I"),
  ACC(USE + "mvWr(Lr/H;Lr/K;I)I", reads="h", writes="h,k"), ACC("j.Use#join(Lj/A;)I", reads="a", writes="a"),
  ACC("x.A#<init>(I)V", cw="no"), ACC("x.Use#mkA(I)Lx/A;", cw="no"), ACC("x.Use#val(I)I"))
A0 = {"n": 2, "k": {"x": 3}, "w": [4]}
for k, want in ((1, 3), (0, 0)): mrun("c07-repairs", USE + "tm(Lr/A;I)I", [A0, k], ok(want))
for k, want in ((1, 1), (0, 2)): mrun("c07-repairs", USE + "t2(Lr/A;Lr/B;I)I", [A0, {"m": 5}, k], ok(want))
mrun("c07-repairs", USE + "loopTwo(Lr/A;Lr/B;)I", [A0, {"m": 5}], ok(1))
mrun("c07-repairs", USE + "tmv(Lr/H;)I", [{"a": A0}], ok(1, [{"a": FRESH_A}]))
mrun("c07-repairs", USE + "viaM(I)I", [11], ok(11))
mrun("c07-repairs", USE + "mvWr(Lr/H;Lr/K;I)I", [{"a": A0}, {"x": 0}, 8], ok(8, [{"a": {"n": 8, "k": {"x": 0}, "w": [0]}}, {"x": 5}]))
mrun("c07-repairs", "j.Use#join(Lj/A;)I", [{"n": 1, "w": [1, 2, 3]}], ok(3, [{"n": 1, "w": [6, 2, 3]}]))
mrun("c07-repairs", "x.Use#val(I)I", [-3], ok(-3))
# F5 (round 2): the dead sibling arm, two steps down. The root is an A (a variant parameter, a field of a parameter, or a call's result,
# which the repair of F3 types by the callee's return); the arm narrows to B, which the proved test makes dead on every execution, and
# reads or writes through a field that only B declares. Naming's "Projection" gives the arm's narrowing none ("that final none is ...
# never used on an execution"), so every outcome is the live arm's; the package must build. f01's methods each name a field that A lacks;
# f02's names one that A declares with another type. Recorded in expected/emit-findings.txt.
KX = rec("r.K", "final", "java.lang.Object", [field("x", "I")])
ftree = [rec("r.A", "final", "r.M", [field("n", "I"), field("k", K_), field("w", "[I", True)]), rec("r.B", "final", "r.S", [field("bk", K_), field("bw", "[I", True)]),
         rec("r.M", "abstract", "r.S", [], ["r.A"]), rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"]), KX, H_REC]
def deadB(arm, live=None): return [copy("s", "a"), iff(isA("s", "r.B"), [narrow("y", "s"), nn("y")] + arm, live or [ret(I(0))])]
f01 = [
    BUMP_K,
    # a write: y.bk.x := 7
    U("deadK(Lr/A;)I", [("a", A)], "I", [("s", S), ("y", B), ("kk", K_)],
      deadB([assign("kk", loadf("y", "r.B", "bk")), nn("kk"), store(fieldp("kk", "r.K", "x"), I(7)), ret(I(7))])),
    # a read: y.bk.x
    U("deadR(Lr/A;)I", [("a", A)], "I", [("s", S), ("y", B), ("kk", K_), ("r", "I")],
      deadB([assign("kk", loadf("y", "r.B", "bk")), nn("kk"), assign("r", loadf("kk", "r.K", "x")), ret(load("r"))])),
    # an element store through B's array field
    U("deadEl(Lr/A;)I", [("a", A)], "I", [("s", S), ("y", B), ("w", "[I")],
      deadB([assign("w", loadf("y", "r.B", "bw")), nn("w"), cidx("w", I(0)), store(elemp("w", I(0)), I(9)), ret(I(1))])),
    # a call's write-back through B's K field (F4's write-back, in the dead arm)
    U("deadWb(Lr/A;)I", [("a", A)], "I", [("s", S), ("y", B), ("kk", K_)],
      deadB([assign("kk", loadf("y", "r.B", "bk")), call(USE + "bumpK(Lr/K;)V", [load("kk")]), ret(I(1))])),
    # the root is a field of a parameter: s := h.a, the live arm reads a.n, the dead arm y.bk.x
    U("deadH(Lr/H;)I", [("h", H_)], "I", [("s", S), ("x", A), ("y", B), ("kk", K_), ("r", "I")],
      [nn("h"), assign("s", loadf("h", "r.H", "a")),
       iff(isA("s"), [narrow("x", "s"), nn("x"), assign("r", loadf("x", "r.A", "n")), ret(load("r"))],
           [iff(isA("s", "r.B"), [narrow("y", "s"), nn("y"), assign("kk", loadf("y", "r.B", "bk")), nn("kk"), assign("r", loadf("kk", "r.K", "x")), ret(load("r"))], [ret(I(-1))])])]),
    # kotlinc's `val s: S = mkA(); when (s) { is A -> { s.n = q; s.n }; is B -> s.bk.x }`: the root is the call's (typed A by F3's repair)
    U("whenCall(I)I", [("q", "I")], "I", [("s", S), ("x", A), ("y", B), ("kk", K_), ("r", "I")],
      [assign("s", call(USE + "mkA()Lr/A;", [])),
       iff(isA("s"), [narrow("x", "s"), nn("x"), store(fieldp("x", "r.A", "n"), load("q")), assign("r", loadf("x", "r.A", "n")), ret(load("r"))],
           [iff(isA("s", "r.B"), [narrow("y", "s"), nn("y"), assign("kk", loadf("y", "r.B", "bk")), nn("kk"), assign("r", loadf("kk", "r.K", "x")), ret(load("r"))],
                [throw("java.lang.IllegalStateException")])])]),
]
# M6-T4b-f1 (ownership 4, "Typed junctions"): in each dead arm the first place, field(y, r.B, bk) or field(y, r.B, bw), is a junction at
# P(0), whose class is r.A only; r.B is not a class of it, so the read forms no path and is not made, and y is Ref with reference classes
# on both sides, so the state after it is bottom: nothing below it is read or written. deadK, deadR, deadEl and deadWb have no reads or
# writes (until then reads=[a], and writes=[a] but for deadR), and the runs of deadK, deadEl and deadWb have post [] (value-format:
# post holds the written parameters; until then [A0]). deadH's dead arm is left out the same way, but deadH reads h at s := h.a
# before it, and whenCall's root is a call's result, so their lines do not move.
D("f01-dead-arms", doc(HELPERS + f01, ftree), V(), *HELPERS_OK, ACC(USE + "bumpK(Lr/K;)V", reads="k", writes="k", cw="no"),
  ACC(USE + "deadK(Lr/A;)I"), ACC(USE + "deadR(Lr/A;)I"), ACC(USE + "deadEl(Lr/A;)I"),
  ACC(USE + "deadWb(Lr/A;)I"), ACC(USE + "deadH(Lr/H;)I", reads="h"), ACC(USE + "whenCall(I)I"))
for id_ in ("deadK", "deadEl", "deadWb"): mrun("f01-dead-arms", USE + id_ + "(Lr/A;)I", [A0], ok(0))
mrun("f01-dead-arms", USE + "deadR(Lr/A;)I", [A0], ok(0))
mrun("f01-dead-arms", USE + "deadH(Lr/H;)I", [{"a": A0}], ok(2))
mrun("f01-dead-arms", USE + "whenCall(I)I", [5], ok(5))
# f02: A.k is an int array, B.k a K; the dead arm writes y.k.x
f2tree = [rec("r.A", "final", "r.M", [field("n", "I"), field("k", "[I", True)]), rec("r.B", "final", "r.S", [field("k", K_)]),
          rec("r.M", "abstract", "r.S", [], ["r.A"]), rec("r.S", "abstract", "java.lang.Object", [], ["r.M", "r.B"]), KX]
# M6-T4b-f1: field(y, r.B, k) is typed at P(0) only if r.B is a class of P(0), whatever the name: A's k does not type it (ownership 4,
# "Typed junctions": "typed at p when C is a class of p"). The read is not made and the state after it is bottom, as in f01: no reads
# or writes (until then reads=[a] writes=[a]), and the run's post is [] (until then the parameter).
D("f02-dead-same-name", one("deadSame(Lr/A;)I", [("a", A)], "I", [("s", S), ("y", B), ("kk", K_)],
    deadB([assign("kk", loadf("y", "r.B", "k")), nn("kk"), store(fieldp("kk", "r.K", "x"), I(7)), ret(I(7))]), f2tree),
  V(), ACC(USE + "deadSame(Lr/A;)I"))
mrun("f02-dead-same-name", USE + "deadSame(Lr/A;)I", [{"n": 3, "k": [1]}], ok(0))

# ---- G. round 3: F3's move in a dead sibling arm (finding F6) ---------------------------------------------------------------------
# The fresh root is an A (a call's result, typed by the callee's return since F3's repair, or a new A); the arm narrows it to B (or to M
# and then A from a fresh B), which the proved test makes dead on every execution, and moves it into a field of the narrowed type.
# Ownership 3.1: "A narrowing copies the same reference and uses the earlier copy/reborrow/move rules", so the checker accepts the move
# (writes=[h]). Naming's "Projection": the arm's narrowing is none, "never used on an execution", and "Injection and projection preserve
# the checker's root/path and variant identity": the stored value is the narrowed local's (none here), never the root at its own type.
# Every outcome is the live arm's, h unchanged; the package must build. javac's `S s = mkA(); if (s instanceof B b) h.b = b;`.
# Recorded in expected/emit-findings.txt.
HB_ = "Lr/HB;"
HB_REC = rec("r.HB", "final", "java.lang.Object", [field("b", B)])
CTOR_B0 = method("r.B#<init>()V", [("this", B)], "V", [], [ret()])
MK_B = U("mkB()Lr/B;", [], B, [("x", B)], [assign("x", new("r.B")), exact("r.B#<init>()V", [load("x")]), ret(load("x"))])
g01 = [
    # the call's fresh A, moved through the dead B narrowing into a B field
    U("dmv(Lr/HB;)I", [("h", HB_)], "I", [("s", S), ("y", B)],
      [assign("s", call(USE + "mkA()Lr/A;", [])), iff(isA("s", "r.B"), [narrow("y", "s"), nn("h"), store(fieldp("h", "r.HB", "b"), load("y")), ret(I(1))], [ret(I(0))])]),
    # the same from a new A
    U("dmvNew(Lr/HB;)I", [("h", HB_)], "I", [("x", A), ("s", S), ("y", B)],
      [assign("x", new("r.A")), exact("r.A#<init>()V", [load("x")]), copy("s", "x"),
       iff(isA("s", "r.B"), [narrow("y", "s"), nn("h"), store(fieldp("h", "r.HB", "b"), load("y")), ret(I(1))], [ret(I(0))])]),
    # a fresh B narrowed to M and then to A (both dead), moved into an A field
    U("dmvM(Lr/H;)I", [("h", H_)], "I", [("s", S), ("m", M), ("x", A)],
      [assign("s", call(USE + "mkB()Lr/B;", [])),
       iff(isA("s", "r.M"), [narrow("m", "s"), iff(isA("m"), [narrow("x", "m"), nn("h"), store(fieldp("h", "r.H", "a"), load("x")), ret(I(1))], [ret(I(2))])], [ret(I(0))])]),
]
D("g01-dead-move", doc(HELPERS + [CTOR_B0, MK_B] + g01, rtree([H_REC, HB_REC])), V(),
  *HELPERS_OK, ACC("r.B#<init>()V", cw="no"), ACC(USE + "mkB()Lr/B;", cw="no"),
  ACC(USE + "dmv(Lr/HB;)I", writes="h"), ACC(USE + "dmvNew(Lr/HB;)I", writes="h"), ACC(USE + "dmvM(Lr/H;)I", writes="h"))
for id_ in ("dmv", "dmvNew"): mrun("g01-dead-move", USE + id_ + "(Lr/HB;)I", [{"b": {"m": 3}}], ok(0, [{"b": {"m": 3}}]))
mrun("g01-dead-move", USE + "dmvM(Lr/H;)I", [{"a": A0}], ok(0, [{"a": A0}]))

# ---- H. round 4: F6's repair in other forms (no finding; each fails lake build with the repair undone) ---------------------------
# The same reading as part G: a dead arm's move stores the narrowed local's value (none), never the root at its own type, and every
# outcome is the live arm's. The forms: a copy of the narrowing moved; the move in an outline (the narrowing inside it, and outside);
# a write and a read through the slot's path after the move; kotlinc's `when` whose live arm moves the root into h.a and whose dead arm
# into hb.b; a dead arm that falls through to a test after the join; the root's own local read after the move (rebound to h.b, a B,
# so A has no view there); two narrowings of one binding, the second moved; on the mixed tree x, the value variant moved through a dead
# narrowing to the owned x.B (from a call and a `new`), and the dead and live copies of the owned x.B narrowed to the value variant
# x.A (the copy row, which the repair does not touch). `pLive` and `vLive` are the live controls.
def h_s(callee): return assign("s", call(USE + callee, []))
def h_dead(arm, slot=("h", "r.HB", "b"), local="y"): return arm + [nn(slot[0]), store(fieldp(*slot), load(local))]
isX = lambda s, c: cmp("icmpne", test(c, load(s)), I(0))
HA_X, HB_X = "Lx/HA;", "Lx/HB;"
h01 = [
    U("pCopy(Lr/HB;)I", [("h", HB_)], "I", [("s", S), ("y", B), ("z", B)],
      [h_s("mkA()Lr/A;"), iff(isA("s", "r.B"), h_dead([narrow("y", "s"), copy("z", "y")], local="z") + [ret(I(1))], [ret(I(0))])]),
    U("pOut(Lr/HB;)I", [("h", HB_)], "I", [("s", S), ("y", B)],
      [h_s("mkA()Lr/A;"), iff(isA("s", "r.B"), [outlined(0)], []), ret(I(0))], [(0, h_dead([narrow("y", "s")]) + [ret(I(1))])]),
    U("pOut2(Lr/HB;)I", [("h", HB_)], "I", [("s", S), ("y", B)],
      [h_s("mkA()Lr/A;"), iff(isA("s", "r.B"), [narrow("y", "s"), outlined(0)], []), ret(I(0))], [(0, h_dead([]) + [ret(I(1))])]),
    U("pAfter(Lr/HB;)I", [("h", HB_)], "I", [("s", S), ("y", B), ("r", "I")],
      [h_s("mkA()Lr/A;"), iff(isA("s", "r.B"), h_dead([narrow("y", "s"), nn("y")]) + [store(fieldp("y", "r.B", "m"), I(4)), assign("r", loadf("y", "r.B", "m")), ret(load("r"))],
                              [ret(I(0))])]),
    U("pWhen(Lr/H;Lr/HB;)I", [("h", H_), ("hb", HB_)], "I", [("s", S), ("x", A), ("y", B)],
      [h_s("mkA()Lr/A;"), iff(isA("s"), h_dead([narrow("x", "s")], ("h", "r.H", "a"), "x") + [ret(I(1))],
                              [iff(isA("s", "r.B"), h_dead([narrow("y", "s")], ("hb", "r.HB", "b")) + [ret(I(2))], [throw("java.lang.IllegalStateException")])])]),
    U("pFall(Lr/HB;)I", [("h", HB_)], "I", [("s", S), ("y", B), ("r", "I")],
      [h_s("mkA()Lr/A;"), iff(isA("s", "r.B"), h_dead([narrow("y", "s")]), []), assign("r", test("r.A", load("s"))), ret(load("r"))]),
    U("pLive(Lr/HB;)I", [("h", HB_)], "I", [("s", S), ("y", B)],
      [h_s("mkB()Lr/B;"), iff(isA("s", "r.B"), h_dead([narrow("y", "s")]) + [ret(I(1))], [ret(I(0))])]),
    U("pOwn(Lr/HB;)I", [("h", HB_)], "I", [("x", A), ("s", S), ("y", B), ("r", "I")],
      [assign("x", new("r.A")), exact("r.A#<init>()V", [load("x")]), copy("s", "x"),
       iff(isA("s", "r.B"), h_dead([narrow("y", "s")]) + [nn("x"), assign("r", loadf("x", "r.A", "n")), ret(load("r"))],
           [nn("x"), store(fieldp("x", "r.A", "n"), I(6)), assign("r", loadf("x", "r.A", "n")), ret(load("r"))])]),
    U("pTwo(Lr/HB;)I", [("h", HB_)], "I", [("s", S), ("y", B), ("z", B)],
      [h_s("mkA()Lr/A;"), iff(isA("s", "r.B"), h_dead([narrow("y", "s"), narrow("z", "s")], local="z") + [ret(I(1))], [ret(I(0))])]),
    method("x.A#<init>(I)V", [("this", XA), ("v", "I")], "V", [], [nn("this"), store(fieldp("this", "x.A", "n"), load("v")), ret()]),
    method("x.Use#mkA(I)Lx/A;", [("v", "I")], XA, [("x", XA)], [assign("x", new("x.A")), exact("x.A#<init>(I)V", [load("x"), load("v")]), ret(load("x"))]),
    method("x.B#<init>()V", [("this", XB)], "V", [], [ret()]),
    method("x.Use#mkB()Lx/B;", [], XB, [("x", XB)], [assign("x", new("x.B")), exact("x.B#<init>()V", [load("x")]), ret(load("x"))]),
    method("x.Use#vDead(Lx/HA;)I", [("h", HA_X)], "I", [("s", XS), ("y", XA)],
      [assign("s", call("x.Use#mkB()Lx/B;", [])), iff(isX("s", "x.A"), h_dead([narrow("y", "s")], ("h", "x.HA", "a")) + [ret(I(1))], [ret(I(0))])]),
    method("x.Use#vLive(Lx/HA;I)I", [("h", HA_X), ("q", "I")], "I", [("s", XS), ("y", XA)],
      [assign("s", call("x.Use#mkA(I)Lx/A;", [load("q")])), iff(isX("s", "x.A"), h_dead([narrow("y", "s")], ("h", "x.HA", "a")) + [ret(I(1))], [ret(I(0))])]),
    method("x.Use#oDead(Lx/HB;I)I", [("h", HB_X), ("q", "I")], "I", [("s", XS), ("y", XB)],
      [assign("s", call("x.Use#mkA(I)Lx/A;", [load("q")])), iff(isX("s", "x.B"), h_dead([narrow("y", "s")], ("h", "x.HB", "b")) + [ret(I(1))], [ret(I(0))])]),
    method("x.Use#oDeadNew(Lx/HB;)I", [("h", HB_X)], "I", [("a", XA), ("s", XS), ("y", XB)],
      [assign("a", new("x.A")), exact("x.A#<init>(I)V", [load("a"), I(3)]), copy("s", "a"),
       iff(isX("s", "x.B"), h_dead([narrow("y", "s")], ("h", "x.HB", "b")) + [ret(I(1))], [ret(I(0))])]),
]
# M6-T4b-f1 (ownership 4, "Typed junctions", and the write rule's "A move whose value is not typed at its slot"): each dead arm's
# store of y into h.b is typed at P(0) (r.HB is h's class), so its write is made (writes=[h], as on main: g01 and F1), and the move of y,
# bound to A(s) of class r.A, into a slot of class r.B is not typed: its rewrite is left out, and the state after it is bottom. pAfter's
# store and read through y and pOwn's read through x come after it, so they read nothing: reads=[] (until then reads=[h]). The others
# read nothing after the move (oDead and oDeadNew the same, on the x tree), and vDead's and vLive's stores are copies of a value
# (x.A), not junctions, so their lines do not move.
D("h01-dead-moves", doc(HELPERS + [CTOR_B0, MK_B] + h01, rtree([H_REC, HB_REC]) + xtree
                        + [rec("x.HA", "final", "java.lang.Object", [field("a", XA)]), rec("x.HB", "final", "java.lang.Object", [field("b", XB)])]), V(),
  *HELPERS_OK, ACC("r.B#<init>()V", cw="no"), ACC(USE + "mkB()Lr/B;", cw="no"),
  *[ACC(USE + n, writes="h") for n in ("pCopy(Lr/HB;)I", "pOut(Lr/HB;)I", "pOut2(Lr/HB;)I", "pFall(Lr/HB;)I", "pLive(Lr/HB;)I", "pTwo(Lr/HB;)I")],
  ACC(USE + "pAfter(Lr/HB;)I", writes="h"), ACC(USE + "pOwn(Lr/HB;)I", writes="h"), ACC(USE + "pWhen(Lr/H;Lr/HB;)I", writes="h,hb"),
  ACC("x.A#<init>(I)V", cw="no"), ACC("x.Use#mkA(I)Lx/A;", cw="no"), ACC("x.B#<init>()V", cw="no"), ACC("x.Use#mkB()Lx/B;", cw="no"),
  *[ACC("x.Use#" + n, writes="h") for n in ("vDead(Lx/HA;)I", "vLive(Lx/HA;I)I", "oDead(Lx/HB;I)I", "oDeadNew(Lx/HB;)I")])
HB3, HA9, HBX = {"b": {"m": 3}}, {"a": {"n": 9}}, {"b": {"m": 3}}
for n, want in (("pCopy", 0), ("pOut", 0), ("pOut2", 0), ("pAfter", 0), ("pFall", 1), ("pTwo", 0)): mrun("h01-dead-moves", USE + n + "(Lr/HB;)I", [HB3], ok(want, [HB3]))
mrun("h01-dead-moves", USE + "pWhen(Lr/H;Lr/HB;)I", [{"a": A0}, HB3], ok(1, [{"a": FRESH_A}, HB3]))
mrun("h01-dead-moves", USE + "pLive(Lr/HB;)I", [HB3], ok(1, [{"b": {"m": 0}}]))
mrun("h01-dead-moves", USE + "pOwn(Lr/HB;)I", [HB3], ok(6, [HB3]))
mrun("h01-dead-moves", "x.Use#vDead(Lx/HA;)I", [HA9], ok(0, [HA9]))
mrun("h01-dead-moves", "x.Use#vLive(Lx/HA;I)I", [HA9, 5], ok(1, [{"a": {"n": 5}}]))
mrun("h01-dead-moves", "x.Use#oDead(Lx/HB;I)I", [HBX, 5], ok(0, [HBX]))
mrun("h01-dead-moves", "x.Use#oDeadNew(Lx/HB;)I", [HBX], ok(0, [HBX]))

# ---- I. M6-T4b-f1's reviewer step on the sets: O1, a dead arm's write through a value variant (docs/reviews/M6-T4b-f1.md) ----------
# The tree v.S {v.V0 (owned: a mutable n), v.V1 (a value class: a final k)}; javac's `S s = p; if (s instanceof V0 v) { v.n = 1; }
# return 0;` for p : V1. The root P(0) has the class v.V1 only, and both classes are reference types (ownership 3: an owned type or a
# value class), so the first place that needs v.V0 is a junction that is not typed at P(0), at a Ref operand: it forms no path, its
# read, write or effect is not made, and the state after it is bottom (ownership 4, "Typed junctions"; the write rule: a usable base not
# typed at its place forms no slot and writes nothing; 5.1 rule 4: an argument not typed at its parameter has no effect). vwrite, vread
# and vcall are each accepted, read and write nothing, and list closed_world for their test. Until M6-T4b-f1 the dead write put (0, .n) in the summary of a
# value-class parameter and `achates check` ended with an IllegalStateException (OwnChecker.entry), no manifest (the review's O1).
# vlive and vliveV1 are the live controls: V0's parameter written through the narrowing, V1's field read through it.
VT = [rec("v.S", "abstract", "java.lang.Object", [], ["v.V0", "v.V1"]), rec("v.V0", "final", "v.S", [field("n", "I")]),
      rec("v.V1", "final", "v.S", [field("k", "I", True)])]
VS_, V0_, V1_ = "Lv/S;", "Lv/V0;", "Lv/V1;"
def isV(s, cls): return cmp("icmpne", test(cls, load(s)), I(0))
def vdead(arm): return [copy("s", "p"), iff(isV("s", "v.V0"), [narrow("v", "s"), nn("v")] + arm, []), ret(I(0))]
i01 = [
    # O1's form
    method("v.Use#vwrite(Lv/V1;)I", [("p", V1_)], "I", [("s", VS_), ("v", V0_)], vdead([store(fieldp("v", "v.V0", "n"), I(1))])),
    method("v.Use#setN(Lv/V0;)V", [("x", V0_)], "V", [], [nn("x"), store(fieldp("x", "v.V0", "n"), I(1)), ret()]),
    # the dead arm's read, and its call of a writer
    method("v.Use#vread(Lv/V1;)I", [("p", V1_)], "I", [("s", VS_), ("v", V0_), ("r", "I")], vdead([assign("r", loadf("v", "v.V0", "n")), ret(load("r"))])),
    method("v.Use#vcall(Lv/V1;)I", [("p", V1_)], "I", [("s", VS_), ("v", V0_)], vdead([call("v.Use#setN(Lv/V0;)V", [load("v")])])),
    # the live controls
    method("v.Use#vlive(Lv/V0;I)I", [("p", V0_), ("q", "I")], "I", [("s", VS_), ("v", V0_)],
           [copy("s", "p"), iff(isV("s", "v.V0"), [narrow("v", "s"), nn("v"), store(fieldp("v", "v.V0", "n"), load("q"))], []), ret(I(0))]),
    method("v.Use#vliveV1(Lv/V1;)I", [("p", V1_)], "I", [("s", VS_), ("w", V1_), ("r", "I")],
           [copy("s", "p"), iff(isV("s", "v.V1"), [narrow("w", "s"), nn("w"), assign("r", loadf("w", "v.V1", "k")), ret(load("r"))], []), ret(I(-1))]),
]
# One document, so that check 5 builds one package for part I.
D("i01-vwrite", doc(i01, VT), V(), ACC("v.Use#vwrite(Lv/V1;)I"), ACC("v.Use#setN(Lv/V0;)V", writes="x", cw="no"), ACC("v.Use#vread(Lv/V1;)I"),
  ACC("v.Use#vcall(Lv/V1;)I"), ACC("v.Use#vlive(Lv/V0;I)I", writes="p"), ACC("v.Use#vliveV1(Lv/V1;)I", reads="p"))
mrun("i01-vwrite", "v.Use#setN(Lv/V0;)V", [{"n": 2}], ok(None, [{"n": 1}]))
for n in ("vwrite", "vread", "vcall"): mrun("i01-vwrite", "v.Use#" + n + "(Lv/V1;)I", [{"k": 5}], ok(0))
mrun("i01-vwrite", "v.Use#vlive(Lv/V0;I)I", [{"n": 2}, 7], ok(0, [{"n": 7}]))
mrun("i01-vwrite", "v.Use#vliveV1(Lv/V1;)I", [{"k": 5}], ok(5))

def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    for name, d in DOCS.items():
        with open(os.path.join(out, name + ".ir.json"), "w") as f:
            json.dump(d, f, indent=1)
            f.write("\n")
    with open(os.path.join(out, "expect.txt"), "w") as f:
        f.write("\n".join(EXPECT) + "\n")
    with open(os.path.join(out, "model.txt"), "w") as f:
        f.write("\n".join(MODEL) + "\n")
    with open(os.path.join(out, "models.txt"), "w") as f:
        f.write("\n".join(MODELS) + "\n")
    print(f"{len(DOCS)} documents, {len(EXPECT)} expectations, {len(MODEL)} + {len(MODELS)} model runs")

if __name__ == "__main__":
    main()
