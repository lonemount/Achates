#!/usr/bin/env python3
"""Reviewer set for M6-T4b-f1 (docs/reviews/M6-T4b-f1.md, round 1): hand-written IR documents against the typed junctions, in review/M6-T4b's DSL
(tools/docs4b.py of that set, imported by path). Usage: docs4bf1.py <out dir>: writes <name>.ir.json, expect.txt (C lines as docs4b.py) and
models.txt (doc, method, input, outcome: the model runs of check 2, each outcome derived by hand from the text).
Each expectation is read from docs/ownership.md section 4 "Typed junctions", the write rule and 5.1 rule 4 (expect.txt: C lines as docs4b.py)."""
import importlib.util, json, os, sys
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", "..", "..", ".."))
spec = importlib.util.spec_from_file_location("docs4b", os.path.join(ROOT, "tests/fixtures/review/M6-T4b/tools/docs4b.py"))
g = importlib.util.module_from_spec(spec); spec.loader.exec_module(g)
local, load, I, test, cmp, loadf, fieldp, assign, narrow, copy, store, nn, ret, call, iff, loop, brk, cont, block, switch, outlined, new = (
    g.local, g.load, g.I, g.test, g.cmp, g.loadf, g.fieldp, g.assign, g.narrow, g.copy, g.store, g.nn, g.ret, g.call, g.iff, g.loop, g.brk, g.cont, g.block, g.switch, g.outlined, g.new)
method, field, rec, doc = g.method, g.field, g.rec, g.doc
S, V1, V2, H = "Lr/S;", "Lr/V1;", "Lr/V2;", "Lr/H;"
def stree(extra=(), h=True):
    return ([rec("r.S", "abstract", "java.lang.Object", [], ["r.V1", "r.V2"]), rec("r.V1", "final", "r.S", [field("n", "I")]),
            rec("r.V2", "final", "r.S", [field("x", V1, True)])] + ([rec("r.H", "final", "java.lang.Object", [field("c", "I"), field("v", V1)])] if h else []) + list(extra))
VS, VV0, VV1 = "Lv/S;", "Lv/V0;", "Lv/V1;"
vtree = [rec("v.S", "abstract", "java.lang.Object", [], ["v.V0", "v.V1"]), rec("v.V0", "final", "v.S", [field("n", "I")]),
         rec("v.V1", "final", "v.S", [field("k", "I", True)])]
def isv(s, cls="r.V2"): return cmp("icmpne", test(cls, load(s)), I(0))
U = "r.Use#"
DOCS, EXPECT = {}, []
def D(name, d, *exp):
    DOCS[name] = d; EXPECT.extend(f"C {name} {e}" for e in exp)
def ACC(id_, reads="", writes=""): return f"{id_} ACCEPT reads=[{reads}] writes=[{writes}] cw=yes"
def ACCn(id_, reads="", writes=""): return f"{id_} ACCEPT reads=[{reads}] writes=[{writes}] cw=no"
def REJ(id_, reasons): return f"{id_} REJECT {reasons}"
dead = [narrow("v", "s"), nn("v"), assign("t", loadf("v", "r.V2", "x")), nn("t"), assign("k", loadf("t", "r.V1", "n"))]
DL = [("s", S), ("v", V2), ("t", V1), ("k", "I")]

# a01: the dead junction inside a loop body that continues; the live tail after the loop reads h. The head settles at s = Ref(P(0)).
D("a01-deadloop-tail", doc([method(U + "m(Lr/V1;Lr/H;)I", [("p", V1), ("h", H)], "I", [("s", S), ("v", V2), ("t", V1), ("r", "I")],
    [nn("h"), store(fieldp("h", "r.H", "c"), I(1)), copy("s", "p"),
     loop(0, [iff(isv("s"), [narrow("v", "s"), nn("v"), assign("t", loadf("v", "r.V2", "x")), copy("s", "t"), cont(0)], [brk(0)])]),
     nn("h"), assign("r", loadf("h", "r.H", "c")), ret(load("r"))])], stree()),
  ACC(U + "m(Lr/V1;Lr/H;)I", "h", "h"))
# a02: the dead arm's statements in an outline; the write after the if is live.
D("a02-deadoutline", doc([method(U + "m(Lr/V1;Lr/H;)I", [("p", V1), ("h", H)], "I", DL,
    [copy("s", "p"), iff(isv("s"), [outlined(0)], []), nn("h"), store(fieldp("h", "r.H", "c"), I(1)), ret(I(0))], outlines=[(0, dead)])], stree()),
  ACC(U + "m(Lr/V1;Lr/H;)I", "", "h"))
# a03: the dead arm in a switch case; the other cases are live and the store after the switch is live.
D("a03-deadswitch", doc([method(U + "m(Lr/V1;Lr/H;I)I", [("p", V1), ("h", H), ("z", "I")], "I", DL + [("q", "I")],
    [copy("s", "p"), switch(load("z"), [([0], [iff(isv("s"), dead + [copy("q", "k")], [assign("q", I(2))])]), ([1], [nn("h"), assign("q", loadf("h", "r.H", "c"))])], [assign("q", I(0))]),
     nn("h"), store(fieldp("h", "r.H", "c"), load("q")), ret(I(0))])], stree()),
  ACC(U + "m(Lr/V1;Lr/H;I)I", "h", "h"))
DOCS["a03-deadswitch"]["methods"][0]["locals"] = [{"name": n, "type": t} for n, t in DL + [("q", "I")]]
# a04: the dead arm breaks out of a block after its junction; the block's tail and the statement after the block are live.
D("a04-deadblock", doc([method(U + "m(Lr/V1;Lr/H;)I", [("p", V1), ("h", H)], "I", DL + [("r", "I")],
    [copy("s", "p"), block(0, [iff(isv("s"), dead + [brk(0)], []), nn("h"), store(fieldp("h", "r.H", "c"), I(1))]),
     nn("h"), assign("r", loadf("h", "r.H", "c")), ret(load("r"))])], stree()),
  ACC(U + "m(Lr/V1;Lr/H;)I", "h", "h"))
# a05: a write to g before the arm's first junction is made (the arm is judged up to the junction); the write to h after it is not.
D("a05-prewrite", doc([method(U + "m(Lr/V1;Lr/H;Lr/H;)I", [("p", V1), ("h", H), ("g", H)], "I", DL,
    [copy("s", "p"), iff(isv("s"), [nn("g"), store(fieldp("g", "r.H", "c"), I(1))] + dead + [nn("h"), store(fieldp("h", "r.H", "c"), load("k"))], []), ret(I(0))])], stree()),
  ACC(U + "m(Lr/V1;Lr/H;Lr/H;)I", "", "g"))
# a06: TJ3: the narrowed local as an argument of a writer (dead), beside the live call.
take = method(U + "take(Lr/V2;)V", [("q", V2)], "V", [("t", V1)], [nn("q"), assign("t", loadf("q", "r.V2", "x")), nn("t"), store(fieldp("t", "r.V1", "n"), I(1)), ret()])
D("a06-argdead", doc([take,
    method(U + "m(Lr/V1;)I", [("p", V1)], "I", [("s", S), ("v", V2)], [copy("s", "p"), iff(isv("s"), [narrow("v", "s"), {"k": "call", "target": U + "take(Lr/V2;)V", "args": [load("v")]}], []), ret(I(0))]),
    method(U + "m2(Lr/V2;)I", [("p", V2)], "I", [], [{"k": "call", "target": U + "take(Lr/V2;)V", "args": [load("p")]}, ret(I(0))])], stree(h=False)),
  ACCn(U + "take(Lr/V2;)V", "q", "q"), ACC(U + "m(Lr/V1;)I", "", ""), ACCn(U + "m2(Lr/V2;)I", "p", "p"))
# a07: a value-class variant's dead arm (a reference type: in (b)'s scope); the live read of p after the join.
D("a07-valuevariant", doc([method("v.Use#m(Lv/V0;)I", [("p", VV0)], "I", [("s", VS), ("v", VV1), ("k", "I"), ("r", "I")],
    [copy("s", "p"), iff(cmp("icmpne", test("v.V1", load("s")), I(0)), [narrow("v", "s"), nn("v"), assign("k", loadf("v", "v.V1", "k"))], []),
     nn("p"), assign("r", loadf("p", "v.V0", "n")), ret(load("r"))])], vtree),
  ACC("v.Use#m(Lv/V0;)I", "p", ""))
# a08: the receiver of a variant's instance method as the untyped argument (dead), the callee itself live.
get = method("r.V2#get()I", [("this", V2)], "I", [("t", V1), ("r", "I")], [nn("this"), assign("t", loadf("this", "r.V2", "x")), nn("t"), assign("r", loadf("t", "r.V1", "n")), ret(load("r"))])
D("a08-deadreceiver", doc([get, method(U + "m(Lr/V1;)I", [("p", V1)], "I", [("s", S), ("v", V2), ("r", "I")],
    [copy("s", "p"), iff(isv("s"), [narrow("v", "s"), nn("v"), assign("r", call("r.V2#get()I", [load("v")], "exact"))], [assign("r", I(0))]), ret(load("r"))])], stree(h=False)),
  ACCn("r.V2#get()I", "this", ""), ACC(U + "m(Lr/V1;)I", "", ""))
# a09: a live argument whose path has a field step from a sibling-typed field: typed, so the callee's write is made at p.
bump = method(U + "bump(Lr/V1;)V", [("q", V1)], "V", [], [nn("q"), store(fieldp("q", "r.V1", "n"), I(1)), ret()])
D("a09-livefieldarg", doc([bump, method(U + "m(Lr/V2;)I", [("p", V2)], "I", [("t", V1)],
    [nn("p"), assign("t", loadf("p", "r.V2", "x")), {"k": "call", "target": U + "bump(Lr/V1;)V", "args": [load("t")]}, ret(I(0))])], stree(h=False)),
  ACCn(U + "bump(Lr/V1;)V", "", "q"), ACCn(U + "m(Lr/V2;)I", "p", "p"))
# a10: a callee's shape through the sibling-typed field (0, .x, .n), on a plain and on a live narrowed argument.
deep = method(U + "deep(Lr/V2;)I", [("q", V2)], "I", [("t", V1), ("r", "I")], [nn("q"), assign("t", loadf("q", "r.V2", "x")), nn("t"), assign("r", loadf("t", "r.V1", "n")), ret(load("r"))])
D("a10-deepshape", doc([deep, method(U + "m(Lr/V2;)I", [("p", V2)], "I", [("r", "I")], [assign("r", call(U + "deep(Lr/V2;)I", [load("p")])), ret(load("r"))]),
    method(U + "m2(Lr/V2;)I", [("p", V2)], "I", [("s", S), ("v", V2), ("r", "I")],
           [copy("s", "p"), iff(isv("s"), [narrow("v", "s"), assign("r", call(U + "deep(Lr/V2;)I", [load("v")]))], [assign("r", I(0))]), ret(load("r"))])], stree(h=False)),
  ACCn(U + "deep(Lr/V2;)I", "q", ""), ACCn(U + "m(Lr/V2;)I", "p", ""), ACC(U + "m2(Lr/V2;)I", "p", ""))
# a11: a constructor: the dead arm's junction, then the receiver's fields assigned after the join (DA), a fresh V1 moved into this.v.
v1init = method("r.V1#<init>()V", [("this", V1)], "V", [], [ret()])
D("a11-ctor", doc([v1init, method("r.H#<init>(Lr/V1;)V", [("this", H), ("p", V1)], "V", DL + [("x", V1)],
    [nn("this"), copy("s", "p"), iff(isv("s"), dead + [nn("this"), store(fieldp("this", "r.H", "c"), load("k"))], []),
     store(fieldp("this", "r.H", "c"), I(1)), assign("x", new("r.V1")), {"k": "call", "target": "r.V1#<init>()V", "args": [load("x")], "dispatch": "exact"},
     store(fieldp("this", "r.H", "v"), load("x")), ret()])], stree()),
  ACCn("r.V1#<init>()V", "", ""), ACC("r.H#<init>(Lr/V1;)V", "", ""))

# Merge step (e), the limited round after M6-T1e (docs/reviews/M6-T4b-f1.md): 5.0's nullable boundary beside the junctions, and a copy
# group's held slot through a move. A nullable parameter needs kotlinc's flags (V-FLAG-1): kt() marks every method of the document
# kotlinc and flags the named parameters.
def kt(d, nullable=()):
    for m in d["methods"]:
        m["compiler"] = "kotlinc"
        for q in m["params"]:
            if (m["id"], q["name"]) in nullable: q["nullable"] = True
    return d
null, nullcmp = g.null, g.nullcmp
NT = [rec("r.S", "abstract", "java.lang.Object", [], ["r.V1", "r.V2"]), rec("r.V1", "final", "r.S", [field("n", "I")]),
      rec("r.V2", "final", "r.S", [field("m", "I")]), rec("r.H", "final", "java.lang.Object", [field("c", "I"), field("v", V1)])]
NT0 = NT[:3]  # V-CLS-2: a document names only the classes its methods reach
REC, RECW = U + "rec(Lr/V2;)I", U + "recw(Lr/V2;)I"
rec0 = method(REC, [("q", V2)], "I", [], [ret(I(0))])
recw = method(RECW, [("q", V2)], "I", [], [iff(nullcmp("isnull", load("q")), [ret(I(0))], []), nn("q"), store(fieldp("q", "r.V2", "m"), I(1)), ret(I(1))])
NULLQ = ((REC, "q"), (RECW, "q"))
def asq(name, callee):  # v = if (s is V2) s else null: M((P(0))), whose class is V1; the call at the nullable V2 parameter; the write to p
    return method(U + name + "(Lr/V1;)I", [("p", V1)], "I", [("s", S), ("v", V2), ("r", "I")],
        [copy("s", "p"), assign("v", null(V2)), iff(isv("s"), [narrow("v", "s")], []), assign("r", call(callee, [load("v")])),
         nn("p"), store(fieldp("p", "r.V1", "n"), I(5)), ret(load("r"))])
# b01: round 1's O17 (the note's section 10; 5.1 rule 4): an M argument that is not typed at its parameter has no effect, and the state
# goes on (only null reaches the call), so the write to p after it is made: writes [p] for both callees; recw's own write is [q].
D("b01-asq-maybe-arg", kt(doc([rec0, recw, asq("f", REC), asq("fw", RECW)], NT0), NULLQ),
  ACCn(REC, "", ""), ACCn(RECW, "", "q"), ACC(U + "f(Lr/V1;)I", "", "p"), ACC(U + "fw(Lr/V1;)I", "", "p"))
# b02: the Ref control: the narrowed local itself as the argument (Ref((P(0))), class V1, at V2: reference types on both sides), so the
# state after the call is bottom and the arm's store to h is not made; the else arm and the write to p after the join are live. m2: typed.
D("b02-asq-ref-arg", kt(doc([recw,
    method(U + "m(Lr/V1;Lr/H;)I", [("p", V1), ("h", H)], "I", [("s", S), ("v", V2), ("r", "I")],
        [copy("s", "p"), iff(isv("s"), [narrow("v", "s"), assign("r", call(RECW, [load("v")])), nn("h"), store(fieldp("h", "r.H", "c"), I(1))], [assign("r", I(0))]),
         nn("p"), store(fieldp("p", "r.V1", "n"), I(5)), ret(load("r"))]),
    method(U + "m2(Lr/V2;Lr/H;)I", [("p", V2), ("h", H)], "I", [("r", "I")],
        [assign("r", call(RECW, [load("p")])), nn("h"), store(fieldp("h", "r.H", "c"), I(1)), ret(load("r"))])], NT), NULLQ),
  ACCn(RECW, "", "q"), ACC(U + "m(Lr/V1;Lr/H;)I", "", "p"), ACCn(U + "m2(Lr/V2;Lr/H;)I", "", "p, h"))
# b03: an M argument typed at its parameter (p is a V2): the callee's write is formed through M(p) as through Ref(p): writes [p].
D("b03-asq-maybe-typed", kt(doc([recw, method(U + "m(Lr/V2;)I", [("p", V2)], "I", [("s", S), ("v", V2), ("r", "I")],
    [copy("s", "p"), assign("v", null(V2)), iff(isv("s"), [narrow("v", "s")], []), assign("r", call(RECW, [load("v")])), ret(load("r"))])], NT0), NULLQ),
  ACCn(RECW, "", "q"), ACC(U + "m(Lr/V2;)I", "", "p"))
# b04: a copy group's held slot through a typed move: {x, y} hold (A(0)); the move into h.v rewrites the group's binding and its held
# slot to (P(0), .v) together, and the write through y after it is at h: writes [h].
v2init = method("r.V2#<init>()V", [("this", V2)], "V", [], [ret()])
D("b04-group-slot-move", doc([v1init, method(U + "m(Lr/H;)I", [("h", H)], "I", [("x", V1), ("y", V1)],
    [assign("x", new("r.V1")), {"k": "call", "target": "r.V1#<init>()V", "args": [load("x")], "dispatch": "exact"}, copy("y", "x"),
     nn("h"), store(fieldp("h", "r.H", "v"), load("x")), nn("y"), store(fieldp("y", "r.V1", "n"), I(2)), ret(I(0))])], NT),
  ACCn("r.V1#<init>()V", "", ""), ACCn(U + "m(Lr/H;)I", "", "h"))
# b05: the group's move whose value is not typed at the slot (a fresh V2 narrowed to V1 on a dead arm, into h.v : V1): the slot's write
# is made (the write rule), the rewrite is left out, and the state after it is bottom (reference types); the write to p after the join is live.
D("b05-group-untyped-move", doc([v2init, method(U + "m(Lr/H;Lr/V2;)I", [("h", H), ("p", V2)], "I", [("x", V2), ("s", S), ("w", V1)],
    [assign("x", new("r.V2")), {"k": "call", "target": "r.V2#<init>()V", "args": [load("x")], "dispatch": "exact"}, copy("s", "x"),
     iff(cmp("icmpne", test("r.V1", load("s")), I(0)), [narrow("w", "s"), nn("h"), store(fieldp("h", "r.H", "v"), load("w"))], []),
     nn("p"), store(fieldp("p", "r.V2", "m"), I(3)), ret(I(0))])], NT),
  ACCn("r.V2#<init>()V", "", ""), ACC(U + "m(Lr/H;Lr/V2;)I", "", "h, p"))

# Check 2: the model documents (the four new control-flow shapes), each outcome from the text: `ok` is the returned value, `post` the
# written parameters after the call (docs/value-format.md), h with c as the live statements leave it; no dead arm's write reaches it.
V = '{"v":"achates-value/0.1","args":[%s]}'
MODELS = [
    ("a01-deadloop-tail", U + "m(Lr/V1;Lr/H;)I", V % '{"n":4},{"c":0,"v":{"n":2}}', '{"v":"achates-value/0.1","ok":1,"post":[{"c":1,"v":{"n":2}}]}'),
    ("a01-deadloop-tail", U + "m(Lr/V1;Lr/H;)I", V % '{"n":7},{"c":5,"v":{"n":9}}', '{"v":"achates-value/0.1","ok":1,"post":[{"c":1,"v":{"n":9}}]}'),
    ("a02-deadoutline", U + "m(Lr/V1;Lr/H;)I", V % '{"n":4},{"c":0,"v":{"n":2}}', '{"v":"achates-value/0.1","ok":0,"post":[{"c":1,"v":{"n":2}}]}'),
    ("a02-deadoutline", U + "m(Lr/V1;Lr/H;)I", V % '{"n":7},{"c":5,"v":{"n":9}}', '{"v":"achates-value/0.1","ok":0,"post":[{"c":1,"v":{"n":9}}]}'),
    ("a03-deadswitch", U + "m(Lr/V1;Lr/H;I)I", V % '{"n":4},{"c":0,"v":{"n":2}},0', '{"v":"achates-value/0.1","ok":0,"post":[{"c":2,"v":{"n":2}}]}'),
    ("a03-deadswitch", U + "m(Lr/V1;Lr/H;I)I", V % '{"n":4},{"c":5,"v":{"n":2}},1', '{"v":"achates-value/0.1","ok":0,"post":[{"c":5,"v":{"n":2}}]}'),
    ("a03-deadswitch", U + "m(Lr/V1;Lr/H;I)I", V % '{"n":4},{"c":5,"v":{"n":2}},2', '{"v":"achates-value/0.1","ok":0,"post":[{"c":0,"v":{"n":2}}]}'),
    ("a04-deadblock", U + "m(Lr/V1;Lr/H;)I", V % '{"n":4},{"c":0,"v":{"n":2}}', '{"v":"achates-value/0.1","ok":1,"post":[{"c":1,"v":{"n":2}}]}'),
    ("a04-deadblock", U + "m(Lr/V1;Lr/H;)I", V % '{"n":7},{"c":5,"v":{"n":9}}', '{"v":"achates-value/0.1","ok":1,"post":[{"c":1,"v":{"n":9}}]}'),
    # Merge step (e): the M argument's call goes on and the write to p after it is in the model (b01); the dead arm's call and store are not (b02).
    ("b01-asq-maybe-arg", U + "f(Lr/V1;)I", V % '{"n":4}', '{"v":"achates-value/0.1","ok":0,"post":[{"n":5}]}'),
    ("b01-asq-maybe-arg", U + "fw(Lr/V1;)I", V % '{"n":4}', '{"v":"achates-value/0.1","ok":0,"post":[{"n":5}]}'),
    ("b02-asq-ref-arg", U + "m(Lr/V1;Lr/H;)I", V % '{"n":4},{"c":0,"v":{"n":2}}', '{"v":"achates-value/0.1","ok":0,"post":[{"n":5}]}'),
]

out = sys.argv[1]; os.makedirs(out, exist_ok=True)
for n, d in DOCS.items():
    json.dump(d, open(os.path.join(out, n + ".ir.json"), "w"), indent=1)
open(os.path.join(out, "expect.txt"), "w").write("\n".join(EXPECT) + "\n")
open(os.path.join(out, "models.txt"), "w").write("".join("\t".join(m) + "\n" for m in MODELS))
print(len(DOCS), "documents")
