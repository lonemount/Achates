// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: StaticShapes
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:statics
// method: restore()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#restore
// method: outside()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#outside
// method: field()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#field
// method: helper()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#helper
// method: sameText()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#sameText
// method: share()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#share
// method: deep(I)V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#deep
// method: throwing()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#throwing
// method: clinitOnly()I
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#clinitOnly
// method: inst()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#inst
// method: superField()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#superField
// method: <init>(I)V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticShapesDriver#ctor

package probe;

public final class StaticShapes {
    static int n;
    static long w;
    static String s = "ab";
    static int[] a = {1, 2};
    static int[] b = {1, 2};
    static Cell cell = new Cell();
    static final Pt ORIGIN = new Pt(0, 0);
    static final Sub SUB = new Sub();
    int k;

    StaticShapes() { }
    StaticShapes(int k) { this.k = k; n += k; }

    static void restore() { n++; n--; }                              // back to the entry value: no change
    static void outside() { }                                        // the witness writes, outside the activation
    static void field() { cell.v++; }                                // a field of a fixture object a static reaches
    static void helper() { Other.t[0]++; }                           // an array static of another class of the file
    static void sameText() { s = new String("ab"); a = new int[] {1, 2}; } // equal values, new identities: by value, no change
    static void share() { b = a; }                                   // two equal arrays become one: the sharing is part of the value
    static void deep(int d) { if (d > 0) { deep(d - 1); n++; } else n--; }  // net change d - 1 over one activation (d = 1: none)
    static void throwing() { w++; throw new IllegalStateException(); }
    static int clinitOnly() { return Lazy.z; }                       // reads only: Lazy's <clinit> ran before the snapshots
    static void superField() { SUB.x++; }                            // a field that a class of the fixture inherits from another
    void inst() { n += k; }                                          // an instance method; the witness's object has k = 3
}
final class Cell { int v; }
record Pt(int x, int y) { }
class Base { int x; }
final class Sub extends Base { int y; }
final class Other { static final int[] t = {7}; }
final class Lazy { static int z; static { z = 5; StaticShapes.n = 40; } }
final class StaticShapesDriver {
    static void restore() { StaticShapes.restore(); }
    static void outside() { StaticShapes.n++; StaticShapes.outside(); StaticShapes.n++; }
    static void field() { StaticShapes.field(); }
    static void helper() { StaticShapes.helper(); }
    static void sameText() { StaticShapes.sameText(); }
    static void share() { StaticShapes.share(); }
    static void deep() { StaticShapes.deep(1); }
    static void throwing() { try { StaticShapes.throwing(); } catch (IllegalStateException e) { } }
    static void clinitOnly() { StaticShapes.clinitOnly(); }
    static void superField() { StaticShapes.superField(); }
    static void inst() { StaticShapes o = new StaticShapes(); o.k = 3; o.inst(); }
    static void ctor() { new StaticShapes(2); }
}
