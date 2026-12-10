package review3t4a7f;

// M6-T4c reviewer step on F3's text: the three forms of docs/naming.md "Closed class trees" (the injection, the test and the projection,
// "Inline spelling") for check 7 of review/M3-T4a, documents/m6f/Forms.ir.json (achates extract --compiler javac --closure, the entries
// in Forms.entries). Not a fixture. One tree: S's list is [Bb, Mm], Mm's is [Zq2, Zq1], so S's cases are Bb, Zq2, Zq1 (the traversal,
// not the names' order) and Mm's are Zq2, Zq1: a rewrap from Mm into S and from S into Mm changes the constructor's number.
sealed abstract class S permits Bb, Mm { }
sealed abstract class Mm extends S permits Zq2, Zq1 { }
final class Bb extends S { int b; Bb(int b) { this.b = b; } }
final class Zq2 extends Mm { int v; Zq2(int v) { this.v = v; } }
final class Zq1 extends Mm { long w; Zq1(long w) { this.w = w; } }

public final class Forms {
    // the injection of a variant into a node (each arm of the conditional, a stack join into S), and the test of a node in a condition
    static int injectVariant(int k) {
        S s = k > 0 ? new Zq1(k) : new Bb(k);
        return s instanceof Bb ? 1 : 0;
    }
    // the injection of a node into an ancestor node: m is Mm at its join, then flows into S beside a Bb; the test of S as the node Mm
    static int injectNode(int k) {
        Mm m = k > 0 ? new Zq1(k) : new Zq2(k);
        S s = k > 5 ? m : new Bb(k);
        return s instanceof Mm ? 1 : 0;
    }
    // the test of a variant operand: a class above it gives 1, another class 0 (the upcast keeps a's class, L36)
    static int testVariant(int k) {
        Zq2 a = new Zq2(k);
        int r = 0;
        if (a instanceof Mm) r += 1;
        if (((S) a) instanceof Bb) r += 2;
        if (((S) a) instanceof Zq2) r += 4;
        return r;
    }
    // the test as a statement's value
    static int testValue(int k) {
        S s = k > 0 ? new Zq2(k) : new Bb(k);
        boolean t = s instanceof Zq2;
        int u = 0;
        if (t) u = 1;
        return u;
    }
    // the test as an argument (toBool), the sole result component
    static boolean testResult(int k) {
        S s = k > 0 ? new Zq2(k) : new Bb(k);
        return s instanceof Zq1;
    }
    // the same with a written parameter: one component of two
    static boolean testComponent(int[] a, int k) {
        a[0] = k;
        S s = k > 0 ? new Zq1(k) : new Bb(k);
        return s instanceof Mm;
    }
    // the projection to a variant after a proving test (the narrowed copy is not used: ownership 4)
    static int projectVariant(int k) {
        S s = k > 0 ? new Zq1(k) : new Bb(k);
        if (s instanceof Zq1) { Zq1 z = (Zq1) s; return 1; }
        return 0;
    }
    // the projection to a node, and a test of the projected node
    static int projectNode(int k) {
        S s = k > 0 ? new Zq1(k) : k < 0 ? new Zq2(k) : new Bb(k);
        if (s instanceof Mm) { Mm m = (Mm) s; return m instanceof Zq2 ? 2 : 1; }
        return 0;
    }
    // the projection from an intermediate node to a variant
    static int projectFromNode(int k) {
        Mm m = k > 0 ? new Zq1(k) : new Zq2(k);
        if (m instanceof Zq2) { Zq2 z = (Zq2) m; return 1; }
        return 0;
    }
}
