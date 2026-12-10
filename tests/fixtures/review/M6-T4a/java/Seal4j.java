package review;

// Probes of review M6-T4a, step 0 (docs/reviews/M6-T4a.md): sealed hierarchies that javac and ECJ write, read against KS1 to KS6
// of plan/M6-tasks.md. tools/Seal4a.java compiles this file with both compilers, prints the shapes and runs the methods on the JVM.
// Not a judged fixture (no marker); the design's verdict for each is the reviewer's reading, expected/reading.md.

sealed interface R permits P, Q {}
record P(int x) implements R, R2 {}
final class Q implements R {}
sealed interface R2 permits P, Z {}                 // a leaf of two hierarchies (P implements R and R2)
final class Z implements R2 {}

sealed class Conc permits Leaf { int n() { return 5; } }   // a concrete root: `new Conc()` is an instance of the root itself
final class Leaf extends Conc {}

sealed interface R3 permits E {}
enum E implements R3 { X, Y }                      // a leaf whose superclass is java.lang.Enum

sealed interface R4 permits NS {}
non-sealed class NS implements R4 {}               // a permitted subclass that is neither final nor sealed
final class NS2 extends NS {}

sealed interface R5 permits Ext {}
final class Ext extends java.util.ArrayList<Object> implements R5 {}   // a final leaf whose superclass is outside

sealed abstract class RL extends java.util.ArrayList<Object> permits AL {}   // a root whose own superclass is outside
final class AL extends RL {}

sealed interface R6 permits Mid6 {}
sealed interface Mid6 extends R6 permits L6 {}     // nested roots through interfaces
final class L6 implements Mid6 {}

sealed interface RV permits VA, VB { default int f() { return 1; } }
final class VA implements RV {}
final class VB implements RV { public int f() { return 2; } }

sealed abstract class SF permits SFA { int fld; }  // a node that declares an instance field (KS1 (c))
final class SFA extends SF {}
sealed abstract class SC permits SCA { SC(int n) {} }   // a node whose constructor takes an argument (KS1 (c))
final class SCA extends SC { SCA() { super(1); } }
sealed abstract class SM permits SMA { SM() { this(0); } private SM(int n) {} }   // a node constructor through another of its own
final class SMA extends SM {}

// ---- Round 2 (the redesign, decision "M6-T4a-r1"): a Java class root with a chain of tests (the set had interface roots only),
// the note's constructor forms J2 and J3, a private node constructor with nested leaves (nestmates), and an enum with bodies.
sealed abstract class SR permits SA, SB {}
final class SA extends SR { final int x; SA(int x) { this.x = x; } }
final class SB extends SR {}
sealed abstract class JN permits JN.NA, JN.NB {        // javac's nested form: a private constructor, called by nestmates
  private JN() {}
  static final class NA extends JN { final int x; NA(int x) { this.x = x; } }
  static final class NB extends JN {}
}
sealed abstract class JM permits JM.Mid {                // a private root constructor reached through an intermediate node
  private JM() {}
  static sealed abstract class Mid extends JM permits JM.Leaf { Mid() { super(); } }
  static final class Leaf extends Mid {}
}
sealed abstract class J2 permits J2a { J2(int x) { this(x, 0L); } J2(int x, long y) {} }
final class J2a extends J2 { J2a() { super(5); } }
sealed abstract class J3 permits J3a { J3() { int k = 1; } }
final class J3a extends J3 {}
enum EB { X { int f() { return 1; } }, Y { int f() { return 2; } }; abstract int f(); }   // implicitly sealed (JLS 8.9)

class Seal4j {
  static int pat(R r) { if (r instanceof P p) return p.x(); return 0; }
  static int patNeg(R r) { if (!(r instanceof P p)) return 0; return p.x(); }
  static int sw(R r) { return switch (r) { case P p -> p.x(); case Q q -> 0; }; }
  static int cast(R r) { return ((P) r).x(); }
  static int handler(R r) { try { if (!(r instanceof P)) throw new IllegalStateException(); return ((P) r).x(); } catch (IllegalStateException e) { return ((P) r).x(); } }
  static int castElse(R r) { if (r instanceof P) return 1; return ((P) r).x(); }
  static int conc(Conc c) { return c instanceof Leaf ? 1 : c.n(); }
  static int dispV(RV v) { return v.f(); }
  static int diamond(R r) { return r instanceof R2 ? 1 : 0; }           // a test of a node of another hierarchy
  static int diamondCast(R r) { return ((R2) r) == null ? 0 : 1; }      // a cast to a node of another hierarchy
  static int enumIs(R3 r) { return r instanceof E ? 1 : 0; }
  static int nsIs(R4 r) { return r instanceof NS2 ? 2 : r instanceof NS ? 1 : 0; }
  static int extIs(R5 r) { return r instanceof Ext e ? e.size() : 0; }
  static int alIs(RL r) { return r instanceof AL ? 1 : 0; }
  static int l6(R6 r) { return r instanceof Mid6 ? (r instanceof L6 ? 2 : 1) : 0; }
  static int sfa(SF s) { return s instanceof SFA ? s.fld : 0; }
  static int sma(SM s) { return s instanceof SMA ? 1 : 0; }
  static R mkP() { return new P(3); }
  static Conc mkConc() { return new Conc(); }
  // Round 2: KS7's first form, a node as the type of a local that a join of two leaves gives.
  static int jpat(boolean c, int x) { SR r = c ? new SA(x) : new SB(); if (r instanceof SA a) return a.x; return 0; }
  static int jand(boolean c, int x) { SR r = c ? new SA(x) : new SB(); if (r instanceof SA a && a.x > 0) return a.x; return 0; }
  static int jsw(boolean c, int x) { SR r = c ? new SA(x) : new SB(); return switch (r) { case SA a -> a.x; case SB b -> 0; }; }
  static int jcast(boolean c, int x) { SR r = c ? new SA(x) : new SB(); return ((SA) r).x; }
  static int jreuse(boolean c, int x) { SR r = c ? new SA(x) : new SB(); SR u = c ? new SB() : new SA(x); if (r instanceof SA) { SA a = (SA) r; if (a.x > 0) return 1; } SR b = u; return ((SA) b).x; }
  static int jn(boolean c, int x) { JN k = c ? new JN.NA(x) : new JN.NB(); return k instanceof JN.NA a ? a.x : -1; }
  static int jm() { JM m = new JM.Leaf(); return m instanceof JM.Leaf ? 1 : 0; }
  static int eb(boolean c) { EB e = c ? EB.X : EB.Y; return e.f(); }
}

// ---- Round 3 (the second redesign, decision "M6-T4a-r2"): F4's class on javac's and ECJ's forms: an outer class as the nest
// host (r2, section 1), and three levels of private constructors through one nest.
class Outer {
  static sealed abstract class S permits S.A, S.B {
    private S() {}
    static final class A extends S { final int x; A(int x) { this.x = x; } }
    static final class B extends S {}
  }
  static int f(boolean c, int x) { S s = c ? new S.A(x) : new S.B(); return s instanceof S.A a ? a.x : -1; }
}
sealed abstract class JD permits JD.M2 {
  private JD() {}
  static sealed abstract class M2 extends JD permits JD.M2.L3 {
    private M2() {}
    static final class L3 extends M2 { private L3() {} static L3 make() { return new L3(); } }
  }
  static int jd(boolean c) { JD d = JD.M2.L3.make(); return d instanceof JD.M2 ? (c ? 2 : 1) : 0; }
}
