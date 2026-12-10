// achates-fixture
// source: promoted:review-M6-T4e
// feature: Round4eJ
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: JS#k(I)I
// method: viaArr(Lreview4erj/JH;)I
// method: deepM(Lreview4erj/JHM;)I
// method: callTwo(Lreview4erj/JW;)I
// method: callChain(Lreview4erj/JW;)I
// method: JW#a()I
// method: JW#b()I
// method: wr([I)V
// method: JS#<init>()V
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview4erj/JS;
// evidence: none
// method: callOne(Lreview4erj/JOne;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview4erj/JOneA;
// evidence: none
package review4erj;

// Reviewer fixture (M6-T4e, round 1; docs/reviews/M6-T4e.md, "Round 1"): calls at a node's boundary under javac and ECJ, each verdict
// M6-T4e's text's (docs/ownership.md 3.1, "The boundary (promise v4)" and "Dispatch"; section 8, item 7):
// - `JS#k`: a static method declared on a node is judged like any static method (only a node's constructor is refused: "a document
//   that presents one as an entry is UNSUPPORTED_TYPE:<node descriptor>", `JS#<init>`); its manifest has no closed_world ("a static
//   declaring class alone does not" name the node);
// - `viaArr`: a callee writes an int[] of a variant reached through a node field (the write-back reconstructs JH.s's variant);
// - `deepM`: an intermediate node's field (JHM.m : JM), two narrowings, a node of another tree, written;
// - `callTwo`, `callChain`, `JW#a`, `JW#b`: a node's method calling another of its own methods on `this` (one selected target);
// - `callOne`: the one target that class-hierarchy analysis selects for a node-typed receiver is a variant's method (JOneA.f), so the
//   receiver flows from the node down to a variant: an ordinary unequal-class flow, UNSUPPORTED_TYPE of the destination (3.1, "Flow and
//   narrowing"; section 3, "Class flow").
// Each class that the default builder makes has a constructor with no parameters (docs/fixture-format.md 9.1).
public final class Round4eJ {
    static int callOne(JOne o) { return o.f(); }
    static int callTwo(JW w) { return w.a(); }
    static int callChain(JW w) { return w.b() + 1; }
    static void wr(int[] a) { a[0] = a[0] + 1; }
    static int viaArr(JH h) { JS s = h.s; if (s instanceof JA a) { wr(a.w); return a.w[0]; } return -1; }
    static int deepM(JHM h) { JM m = h.m; if (m instanceof JC c) { JT t = c.t; if (t instanceof JTC tc) { tc.n = tc.n - 1; return tc.n; } } return 0; }
}

abstract sealed class JS permits JA, JB, JM { static int k(int x) { return x + 1; } }
final class JA extends JS { int x; int[] w; JA() { w = new int[1]; } }
final class JB extends JS { }
abstract sealed class JM extends JS permits JC, JD { }
final class JC extends JM { JT t; JC() { t = new JTE(); } }
final class JD extends JM { }

abstract sealed class JT permits JTC, JTE { }
final class JTC extends JT { int n; }
final class JTE extends JT { }

final class JH { JS s; JH() { s = new JB(); } }
final class JHM { JM m; JHM() { m = new JD(); } }

abstract sealed class JOne permits JOneA { abstract int f(); }
final class JOneA extends JOne { int v; int f() { return v + 3; } }

abstract sealed class JW permits JWA, JWB {
    int a() { return b() * 2; }
    int b() { return this instanceof JWB x ? x.q : 7; }
}
final class JWA extends JW { }
final class JWB extends JW { int q; }
