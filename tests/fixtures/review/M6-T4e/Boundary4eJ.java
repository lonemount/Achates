// achates-fixture
// source: promoted:review-M6-T4e
// feature: Boundary4eJ
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: tag(Lreview4e/JS;)I
// method: mid(Lreview4e/JS;)I
// method: empty(Lreview4e/JS;)I
// method: same(Lreview4e/JS;)Lreview4e/JS;
// method: up(Lreview4e/JA;)Lreview4e/JS;
// method: unbox(Lreview4e/JH;)I
// method: bump(Lreview4e/JQ;)I
// method: JW#g()I
// method: retNode(Z)Lreview4e/JS;
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: fieldTwice(Lreview4e/JH;)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
package review4e;

// Reviewer fixture (M6-T4e, the reviewer step before round 1; group B's review set): Boundary4e.kt's forms under javac and ECJ, each
// verdict M6-T4e's text's (docs/ownership.md 3.1, "The boundary (promise v4)"; docs/value-format.md 15; docs/fixture-format.md 9.1).
// `fieldTwice` is N14's Java form: a test and a cast of two reads of one final field, which "This extension does not identify ... as one
// local" (3.1, "Repeated property reads (N14)"), so the cast is no proved narrowing (UNSUPPORTED_INSN:checkcast, docs/ir-spec.md 7.3).
// Each class that the default builder makes has a constructor with no parameters (9.1).
public final class Boundary4eJ {
    static int tag(JS s) { if (s instanceof JA a) return a.x; if (s instanceof JC c) return c.y; return s instanceof JB ? -1 : -2; }
    static int mid(JS s) { return s instanceof JM ? (s instanceof JD ? 2 : 1) : 0; }
    static int empty(JS s) { int r = 0; if (s instanceof JB) r = 1; if (s instanceof JD) r = 2; return r; }
    static JS same(JS s) { return s; }
    static JS up(JA a) { return a; }
    static int unbox(JH h) { JS t = h.s; if (t instanceof JA a) return a.x; return t instanceof JD ? -4 : -3; }
    static int bump(JQ q) { if (q instanceof JCnt c) { c.n = c.n + 1; return c.n; } return 0; }
    static JS retNode(boolean c) { return c ? new JA(1) : new JB(); }
    static int fieldTwice(JH h) { return h.s instanceof JA ? ((JA) h.s).x : 0; }
}

abstract sealed class JS permits JA, JB, JM { }
final class JA extends JS { final int x; JA() { this(0); } JA(int x) { this.x = x; } }
final class JB extends JS { }
abstract sealed class JM extends JS permits JC, JD { }
final class JC extends JM { final int y; JC() { this(0); } JC(int y) { this.y = y; } }
final class JD extends JM { }

final class JH { final JS s; JH() { this(new JB()); } JH(JS s) { this.s = s; } }

abstract sealed class JQ permits JCnt, JFix { }
final class JCnt extends JQ { int n; }
final class JFix extends JQ { final int k; JFix() { this(0); } JFix(int k) { this.k = k; } }

abstract sealed class JW permits JWA, JWB { int g() { return this instanceof JWB b ? b.b : 7; } }
final class JWA extends JW { }
final class JWB extends JW { final int b; JWB() { this(0); } JWB(int b) { this.b = b; } }
