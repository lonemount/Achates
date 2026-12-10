#!/usr/bin/env python3
"""M4-T4b review, round 1: the IR document of java/k2 (javac --release 21 -g), written by hand from docs/ir-spec.md (L30 to L35, the shapes
of the m4-* examples of section 11) with review/M4-T4a's document DSL (tools/mkdocs.py). The constructors of the builder's F2 fix in the
shapes the first fixture (java/k) did not reach: two written declared parameters (an array, then an object), arguments at paths with a
field step, with an element step, and two below one root (a field then an element, a field then a field), `this(…)` whose arguments are the caller's parameters permuted, a write in a loop, a write on one arm
of an `if` with no `else` (a join), a `return` from inside a loop after a write of the second parameter, a body that is an
outlined block, and a construction whose object is dropped.

    tools/ctorwrites2.py <out file>
"""
import json, os, sys

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', 'M4-T4a', 'tools'))
from mkdocs import (T, document, method, cls, field, nn, idx, store, fld, elem, ld, assign, ldp, new, call, ret, bin, c, loop,  # noqa: E402
                    iff, cmp, brk, conv, alen)

B, H, P, D = T("k2.Box"), T("k2.Holder"), T("k2.Pair"), T("k2.Deep")
A = "k2.Pair#<init>([ILk2/Box;I)V"
CH = "k2.Pair#<init>(Lk2/Box;[I)V"
LP = "k2.Pair#<init>(Lk2/Box;II)V"
JN = "k2.Pair#<init>(Lk2/Box;Z)V"
EA = "k2.Pair#<init>([ILk2/Box;)V"
OU = "k2.Pair#<init>(Lk2/Box;)V"
def add(*xs):
    e = xs[0]
    for x in xs[1:]:
        e = bin("iadd", e, x)
    return e
doc = document([
    # Pair(int[] arr, Box box, int n) { arr[0] = n; box.v = n + 1; this.a = n + 2; }
    method(A, [("this", P), ("arr", "[I"), ("box", B), ("n", "I")], "V", [], [
        nn("arr", 6), idx("arr", c(0), 6), store(elem("arr", c(0)), ld("n"), 6),
        nn("box", 6), store(fld("box", "k2.Box", "v"), add(ld("n"), c(1)), 6),
        nn("this", 6), store(fld("this", "k2.Pair", "a"), add(ld("n"), c(2)), 6), ret(line=6)]),
    # Pair(Box box, int[] arr) { this(arr, box, 5); box.v = box.v + 10; }
    method(CH, [("this", P), ("box", B), ("arr", "[I")], "V", [("t1", "I")], [
        call(A, [ld("this"), ld("arr"), ld("box"), c(5)], "exact", 7),
        nn("box", 7), assign("t1", ldp(fld("box", "k2.Box", "v")), 7), store(fld("box", "k2.Box", "v"), add(ld("t1"), c(10)), 7), ret(line=7)]),
    # Pair(Box box, int n, int m) { for (int i = 0; i < n; i++) { box.v = box.v + m; } this.a = box.v; }
    method(LP, [("this", P), ("box", B), ("n", "I"), ("m", "I")], "V", [("i", "I"), ("t1", "I"), ("t2", "I")], [
        assign("i", c(0), 8),
        loop(0, [iff(cmp("icmpge", ld("i"), ld("n")), [brk(0)], [], 8),
                 nn("box", 8), assign("t1", ldp(fld("box", "k2.Box", "v")), 8), store(fld("box", "k2.Box", "v"), add(ld("t1"), ld("m")), 8),
                 assign("i", add(ld("i"), c(1)), 8)]),
        nn("box", 8), assign("t2", ldp(fld("box", "k2.Box", "v")), 8), nn("this", 8), store(fld("this", "k2.Pair", "a"), ld("t2"), 8), ret(line=8)]),
    # Pair(Box box, boolean f) { if (f) { box.v = 1; } this.a = 3; }
    method(JN, [("this", P), ("box", B), ("f", "Z")], "V", [("s0", "I")], [
        assign("s0", conv("ofBool", ld("f")), 9),
        iff(cmp("icmpne", ld("s0"), c(0)), [nn("box", 9), store(fld("box", "k2.Box", "v"), c(1), 9)], [], 9),
        nn("this", 9), store(fld("this", "k2.Pair", "a"), c(3), 9), ret(line=9)]),
    # Pair(int[] arr, Box box) { for (int i = 0; i < arr.length; i++) { if (arr[i] < 0) { box.v = i; return; } arr[i] = arr[i] + 1; } this.a = arr.length; }
    method(EA, [("this", P), ("arr", "[I"), ("box", B)], "V", [("i", "I"), ("t1", "I"), ("t2", "I"), ("t3", "I"), ("t4", "I")], [
        assign("i", c(0), 10),
        loop(0, [nn("arr", 10), assign("t1", alen("arr"), 10), iff(cmp("icmpge", ld("i"), ld("t1")), [brk(0)], [], 10),
                 nn("arr", 10), idx("arr", ld("i"), 10), assign("t2", ldp(elem("arr", ld("i"))), 10),
                 iff(cmp("icmplt", ld("t2"), c(0)), [nn("box", 10), store(fld("box", "k2.Box", "v"), ld("i"), 10), ret(line=10)], [], 10),
                 nn("arr", 10), idx("arr", ld("i"), 10), assign("t3", ldp(elem("arr", ld("i"))), 10),
                 store(elem("arr", ld("i")), add(ld("t3"), c(1)), 10), assign("i", add(ld("i"), c(1)), 10)]),
        nn("arr", 10), assign("t4", alen("arr"), 10), nn("this", 10), store(fld("this", "k2.Pair", "a"), ld("t4"), 10), ret(line=10)]),
    # Pair(Box box) { int t = box.v; box.v = t * 2; this.a = t; }, its body an outlined block whose only exit is the return
    method(OU, [("this", P), ("box", B)], "V", [("t", "I")], [{"k": "outlined", "outline": 0}], outlines=[{"id": 0, "body": [
        nn("box", 11), assign("t", ldp(fld("box", "k2.Box", "v")), 11), store(fld("box", "k2.Box", "v"), bin("imul", ld("t"), c(2)), 11),
        nn("this", 11), store(fld("this", "k2.Pair", "a"), ld("t"), 11), ret(line=11)]}]),
    # static int early(int[] x, Box b) { Pair p = new Pair(x, b); return p.a * 100 + b.v + x.length; }
    method("k2.Pair#early([ILk2/Box;)I", [("x", "[I"), ("b", B)], "I", [("t1", P), ("p", P), ("t2", "I"), ("t3", "I"), ("t4", "I")], [
        assign("t1", new("k2.Pair"), 12), call(EA, [ld("t1"), ld("x"), ld("b")], "exact", 12), assign("p", ld("t1"), 12),
        nn("p", 12), assign("t2", ldp(fld("p", "k2.Pair", "a")), 12), nn("b", 12), assign("t3", ldp(fld("b", "k2.Box", "v")), 12),
        nn("x", 12), assign("t4", alen("x"), 12), ret(add(bin("imul", ld("t2"), c(100)), ld("t3"), ld("t4")), 12)]),
    # static int outl(Box b) { Pair p = new Pair(b); return p.a + b.v; }
    method("k2.Pair#outl(Lk2/Box;)I", [("b", B)], "I", [("t1", P), ("p", P), ("t2", "I"), ("t3", "I")], [
        assign("t1", new("k2.Pair"), 13), call(OU, [ld("t1"), ld("b")], "exact", 13), assign("p", ld("t1"), 13),
        nn("p", 13), assign("t2", ldp(fld("p", "k2.Pair", "a")), 13), nn("b", 13), assign("t3", ldp(fld("b", "k2.Box", "v")), 13),
        ret(add(ld("t2"), ld("t3")), 13)]),
    # static int chain(Box b, int[] x) { Pair p = new Pair(b, x); return b.v + x[0] + p.a; }
    method("k2.Pair#chain(Lk2/Box;[I)I", [("b", B), ("x", "[I")], "I", [("t1", P), ("p", P), ("t2", "I"), ("t3", "I"), ("t4", "I")], [
        assign("t1", new("k2.Pair"), 12), call(CH, [ld("t1"), ld("b"), ld("x")], "exact", 12), assign("p", ld("t1"), 12),
        nn("b", 12), assign("t2", ldp(fld("b", "k2.Box", "v")), 12), nn("x", 12), idx("x", c(0), 12), assign("t3", ldp(elem("x", c(0))), 12),
        nn("p", 12), assign("t4", ldp(fld("p", "k2.Pair", "a")), 12), ret(add(ld("t2"), ld("t3"), ld("t4")), 12)]),
    # static int dropped(Box b, int[] x) { new Pair(x, b, 9); return b.v + x[0]; }
    method("k2.Pair#dropped(Lk2/Box;[I)I", [("b", B), ("x", "[I")], "I", [("t1", P), ("t2", "I"), ("t3", "I")], [
        assign("t1", new("k2.Pair"), 13), call(A, [ld("t1"), ld("x"), ld("b"), c(9)], "exact", 13),
        nn("b", 13), assign("t2", ldp(fld("b", "k2.Box", "v")), 13), nn("x", 13), idx("x", c(0), 13), assign("t3", ldp(elem("x", c(0))), 13),
        ret(add(ld("t2"), ld("t3")), 13)]),
    # static int join(Box b, boolean f) { Pair p = new Pair(b, f); return b.v * 100 + p.a; }
    method("k2.Pair#join(Lk2/Box;Z)I", [("b", B), ("f", "Z")], "I", [("s0", "I"), ("t1", P), ("p", P), ("t2", "I"), ("t5", "I")], [
        assign("s0", conv("ofBool", ld("f")), 15),
        assign("t1", new("k2.Pair"), 15), call(JN, [ld("t1"), ld("b"), ld("s0")], "exact", 15), assign("p", ld("t1"), 15),
        nn("b", 15), assign("t2", ldp(fld("b", "k2.Box", "v")), 15),
        nn("p", 15), assign("t5", ldp(fld("p", "k2.Pair", "a")), 15), ret(add(bin("imul", ld("t2"), c(100)), ld("t5")), 15)]),
    # static int loop(Box b, int n) { Pair p = new Pair(b, n, 4); return p.a + b.v; }
    method("k2.Pair#loop(Lk2/Box;I)I", [("b", B), ("n", "I")], "I", [("t1", P), ("p", P), ("t2", "I"), ("t3", "I")], [
        assign("t1", new("k2.Pair"), 14), call(LP, [ld("t1"), ld("b"), ld("n"), c(4)], "exact", 14), assign("p", ld("t1"), 14),
        nn("p", 14), assign("t2", ldp(fld("p", "k2.Pair", "a")), 14), nn("b", 14), assign("t3", ldp(fld("b", "k2.Box", "v")), 14),
        ret(add(ld("t2"), ld("t3")), 14)]),
    # static int viaDeep(Deep d) { Pair p = new Pair(d.m[1], d.h.b, 2); return p.a + d.h.b.v + d.m[1][0]; }
    method("k2.Pair#viaDeep(Lk2/Deep;)I", [("d", D)], "I",
           [("t1", P), ("t2", "[[I"), ("t3", "[I"), ("t4", H), ("t5", B), ("p", P), ("t6", "I"), ("t7", H), ("t8", B), ("t9", "I"),
            ("t10", "[[I"), ("t11", "[I"), ("t12", "I")], [
        assign("t1", new("k2.Pair"), 14), nn("d", 14), assign("t2", ldp(fld("d", "k2.Deep", "m")), 14), nn("t2", 14), idx("t2", c(1), 14),
        assign("t3", ldp(elem("t2", c(1))), 14), nn("d", 14), assign("t4", ldp(fld("d", "k2.Deep", "h")), 14), nn("t4", 14),
        assign("t5", ldp(fld("t4", "k2.Holder", "b")), 14), call(A, [ld("t1"), ld("t3"), ld("t5"), c(2)], "exact", 14), assign("p", ld("t1"), 14),
        nn("p", 14), assign("t6", ldp(fld("p", "k2.Pair", "a")), 14),
        nn("d", 14), assign("t7", ldp(fld("d", "k2.Deep", "h")), 14), nn("t7", 14), assign("t8", ldp(fld("t7", "k2.Holder", "b")), 14),
        nn("t8", 14), assign("t9", ldp(fld("t8", "k2.Box", "v")), 14),
        nn("d", 14), assign("t10", ldp(fld("d", "k2.Deep", "m")), 14), nn("t10", 14), idx("t10", c(1), 14), assign("t11", ldp(elem("t10", c(1))), 14),
        nn("t11", 14), idx("t11", c(0), 14), assign("t12", ldp(elem("t11", c(0))), 14), ret(add(ld("t6"), ld("t9"), ld("t12")), 14)]),
    # static int viaPaths(Holder h) { Pair p = new Pair(h.xs, h.b, 7); return p.a + h.b.v + h.xs[0]; }
    method("k2.Pair#viaPaths(Lk2/Holder;)I", [("h", H)], "I",
           [("t1", P), ("t2", "[I"), ("t3", B), ("p", P), ("t4", "I"), ("t5", B), ("t6", "I"), ("t7", "[I"), ("t8", "I")], [
        assign("t1", new("k2.Pair"), 10), nn("h", 10), assign("t2", ldp(fld("h", "k2.Holder", "xs")), 10),
        nn("h", 10), assign("t3", ldp(fld("h", "k2.Holder", "b")), 10), call(A, [ld("t1"), ld("t2"), ld("t3"), c(7)], "exact", 10),
        assign("p", ld("t1"), 10), nn("p", 10), assign("t4", ldp(fld("p", "k2.Pair", "a")), 10),
        nn("h", 10), assign("t5", ldp(fld("h", "k2.Holder", "b")), 10), nn("t5", 10), assign("t6", ldp(fld("t5", "k2.Box", "v")), 10),
        nn("h", 10), assign("t7", ldp(fld("h", "k2.Holder", "xs")), 10), nn("t7", 10), idx("t7", c(0), 10), assign("t8", ldp(elem("t7", c(0))), 10),
        ret(add(ld("t4"), ld("t6"), ld("t8")), 10)]),
    # static int viaRows(int[][] m, Box b) { Pair p = new Pair(m[1], b, 3); return m[1][0] + b.v + p.a; }
    method("k2.Pair#viaRows([[ILk2/Box;)I", [("m", "[[I"), ("b", B)], "I",
           [("t1", P), ("t2", "[I"), ("p", P), ("t3", "[I"), ("t4", "I"), ("t5", "I"), ("t6", "I")], [
        assign("t1", new("k2.Pair"), 11), nn("m", 11), idx("m", c(1), 11), assign("t2", ldp(elem("m", c(1))), 11),
        call(A, [ld("t1"), ld("t2"), ld("b"), c(3)], "exact", 11), assign("p", ld("t1"), 11),
        nn("m", 11), idx("m", c(1), 11), assign("t3", ldp(elem("m", c(1))), 11), nn("t3", 11), idx("t3", c(0), 11), assign("t4", ldp(elem("t3", c(0))), 11),
        nn("b", 11), assign("t5", ldp(fld("b", "k2.Box", "v")), 11), nn("p", 11), assign("t6", ldp(fld("p", "k2.Pair", "a")), 11),
        ret(add(ld("t4"), ld("t5"), ld("t6")), 11)]),
], [cls("k2.Box", "final", [field("v", "I"), field("arr", "[I")]), cls("k2.Deep", "final", [field("h", H), field("m", "[[I")]), cls("k2.Holder", "final", [field("b", B), field("xs", "[I")]),
    cls("k2.Pair", "final", [field("a", "I")])])
json.dump(doc, open(sys.argv[1], 'w'), indent=1)
