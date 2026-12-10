#!/usr/bin/env python3
"""M4-T4b review, finding F2: the IR document of java/k (javac --release 21 -g), written by hand from docs/ir-spec.md (L30 to L35, the shapes
of the m4-* examples of section 11, the structurer's loop of section 13) with review/M4-T4a's document DSL (tools/mkdocs.py).

    tools/ctorwrites.py <out file>
"""
import json, os, sys

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', 'M4-T4a', 'tools'))
from mkdocs import T, document, method, cls, field, nn, store, fld, ld, assign, ldp, new, call, ret, bin, c, loop, iff, cmp, brk  # noqa: E402

W, P, Q = T("k.Wrap"), T("k.Pt"), T("k.Q")
doc = document([
    # Pt(Wrap w, int v) { w.n = v; this.x = v; }
    method("k.Pt#<init>(Lk/Wrap;I)V", [("this", P), ("w", W), ("v", "I")], "V", [], [
        nn("w", 6), store(fld("w", "k.Wrap", "n"), ld("v"), 6), nn("this", 6), store(fld("this", "k.Pt", "x"), ld("v"), 6), ret(line=6)]),
    # static int use(Wrap w, int v) { Pt p = new Pt(w, v); return w.n * 100 + p.x; }
    method("k.Pt#use(Lk/Wrap;I)I", [("w", W), ("v", "I")], "I", [("t1", P), ("p", P), ("t2", "I"), ("t3", "I")], [
        assign("t1", new("k.Pt"), 7), call("k.Pt#<init>(Lk/Wrap;I)V", [ld("t1"), ld("w"), ld("v")], "exact", 7), assign("p", ld("t1"), 7),
        nn("w", 7), assign("t2", ldp(fld("w", "k.Wrap", "n")), 7), nn("p", 7), assign("t3", ldp(fld("p", "k.Pt", "x")), 7),
        ret(bin("iadd", bin("imul", ld("t2"), c(100)), ld("t3")), 7)]),
    # Q(Wrap w, int n) { for (int i = 0; i < n; i++) { w.n = i; } this.x = w.n; }
    method("k.Q#<init>(Lk/Wrap;I)V", [("this", Q), ("w", W), ("n", "I")], "V", [("i", "I"), ("t1", "I")], [
        assign("i", c(0), 6),
        loop(0, [iff(cmp("icmpge", ld("i"), ld("n")), [brk(0)], [], 6),
                 nn("w", 6), store(fld("w", "k.Wrap", "n"), ld("i"), 6), assign("i", bin("iadd", ld("i"), c(1)), 6)]),
        nn("w", 6), assign("t1", ldp(fld("w", "k.Wrap", "n")), 6), nn("this", 6), store(fld("this", "k.Q", "x"), ld("t1"), 6), ret(line=6)]),
    # static int q(Wrap w, int n) { Q t = new Q(w, n); return t.x; }
    method("k.Q#q(Lk/Wrap;I)I", [("w", W), ("n", "I")], "I", [("t1", Q), ("t", Q), ("t2", "I")], [
        assign("t1", new("k.Q"), 7), call("k.Q#<init>(Lk/Wrap;I)V", [ld("t1"), ld("w"), ld("n")], "exact", 7), assign("t", ld("t1"), 7),
        nn("t", 7), assign("t2", ldp(fld("t", "k.Q", "x")), 7), ret(ld("t2"), 7)]),
], [cls("k.Pt", "final", [field("x", "I", True)]), cls("k.Q", "final", [field("x", "I", True)]), cls("k.Wrap", "final", [field("n", "I")])])
json.dump(doc, open(sys.argv[1], 'w'), indent=1)
