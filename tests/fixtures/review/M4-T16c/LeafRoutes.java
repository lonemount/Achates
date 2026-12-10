// achates-fixture
// source: promoted:review-M4-T16c
// feature: LeafRoutes
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:dispatch, rule:call-sites
// method: useCtr(Lreview/Ctr;)I
// method: setCtr(Lreview/Ctr;I)V
// method: tick(Lreview/Ctr;)I
// method: frameK(Lreview/Frame;)I
// method: outerZ(Lreview/Outer;)I
// method: segX(Lreview/Seg;)I
// method: holdK(Lreview/Hold;)I
// method: ctrSumNew(I)I
// method: callsInside(I)I
// method: callsDeep(I)I
// method: mutA(I)I
// bound: n in 0..6
// method: mutB(I)I
// bound: n in 0..6
// method: sumLPt(Lreview/LPt;)I
// method: retLPt(Lreview/LPt;)Lreview/LPt;
// method: scalar(I)I
// method: copyCtr(Lreview/Ctr;Lreview/Ctr;)V
// method: Ctr#<init>(I)V
// method: Ctr#next()I
// method: Ctr#plus(II)I
// method: LPt#<init>(II)V
// method: Frame#<init>(I)V
// method: Frame#getK()I
// method: Outer#<init>(I)V
// method: Seg#<init>(Lreview/LPt;)V
// method: Box#<init>(I)V
// method: Hold#<init>(I)V
package review;

// Reviewer fixture (M4-T16c, round 1): the routes by which an object of a leaf class reaches an activation, and the places
// that make the manifest list `closed_world` (docs/ownership.md section 8, item 7; section 12, "the routes"). `Ctr` and
// `LPt` are leaf classes (not final, super Object, no subclass in this file): `Ctr` is owned, `LPt` a value class.
// Every accepted method whose activation names one of them lists the word: a parameter (useCtr, setCtr, sumLPt), the
// receiver of a constructor (Ctr(int), LPt(int, int)) and of an instance method (Ctr.next), a result (retLPt), a `new`
// and a local (ctrSumNew), a callee's class, directly or not (callsInside, callsDeep, and the cycle mutA/mutB), the field
// of a final class at one or two levels (frameK, outerZ; Frame(int), Frame.getK, Outer(int)), the field of a final value
// class (segX, Seg(LPt)). Those that name none list it not: scalar, holdK (a final chain with no leaf class), Box(int),
// Hold(int), and Ctr.plus, a static method of the leaf class itself (the method's own class counts only for an instance
// method or a constructor). `tick` is a call that class-hierarchy analysis resolves (Ctr.next is neither private nor
// final, and no analysed class overrides it): the word is listed once. `copyCtr` writes a.n and reads b.n: a call of it
// with one object for both is ALIAS_ARGS, since a leaf class's object is in the footprint (docs/promise/assumptions.md
// section 1, "Why leaf classes are here"; the IR case `sameCtr` of tools/cases16.py). The header has no field for
// `assumes`: the manifest goldens of M4-T16e pin the word (docs/reviews/M4-T16c.md). The constructors with no parameters
// are the harness's default builders (docs/fixture-format.md 9.1); no part selects them, so they are not judged.
class Ctr {
    int n;
    int[] w;
    Ctr() { }
    Ctr(int n) { this.n = n; this.w = new int[2]; }
    int next() { n = n + 1; return n; }
    static int plus(int a, int b) { return a + b; }
}

class LPt {
    final int x;
    final int y;
    LPt() { this.x = 0; this.y = 0; }
    LPt(int x, int y) { this.x = x; this.y = y; }
}

final class Frame {
    Ctr c;
    int k;
    Frame() { }
    Frame(int n) { this.c = new Ctr(n); this.k = n; }
    int getK() { return k; }
}

final class Outer {
    Frame f;
    int z;
    Outer() { }
    Outer(int n) { this.f = new Frame(n); this.z = n; }
}

final class Seg {
    final LPt a;
    Seg() { this.a = null; }
    Seg(LPt a) { this.a = a; }
}

final class Box {
    int x;
    Box() { }
    Box(int x) { this.x = x; }
}

final class Hold {
    Box b;
    int k;
    Hold() { }
    Hold(int k) { this.b = new Box(k); this.k = k; }
}

public class LeafRoutes {
    static int useCtr(Ctr c) { return c.n; }
    static void setCtr(Ctr c, int v) { c.n = v; }
    static int tick(Ctr c) { return c.next(); }
    static int frameK(Frame f) { return f.k; }
    static int outerZ(Outer o) { return o.z; }
    static int segX(Seg s) { return s.a.x; }
    static int holdK(Hold h) { return h.k; }
    static int ctrSumNew(int n) { Ctr t = new Ctr(n); return t.n; }
    static int callsInside(int n) { return ctrSumNew(n); }
    static int callsDeep(int n) { return callsInside(n); }
    static int mutA(int n) { if (n > 0) { return mutB(n - 1); } return n; }
    static int mutB(int n) { Ctr t = new Ctr(n); return mutA(t.n); }
    static int sumLPt(LPt p) { return p.x + p.y; }
    static LPt retLPt(LPt p) { return p; }
    static int scalar(int n) { return n; }
    static void copyCtr(Ctr a, Ctr b) { a.n = b.n; }
}
