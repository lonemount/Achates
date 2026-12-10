// achates-fixture
// source: promoted:review-M6-T4c
// feature: SlotJoin
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: ifElse(I)I
// method: varThenIf(I)I
// method: loopBack(I)I
// bound: k in -3..6
// method: loopFirst(I)I
// bound: k in -3..6
package review;

// Reviewer fixture (M6-T4c, round 1, F1): a local slot that holds one variant on one path and the other variant on another. The
// stores write the variant (the value's own class), and at the join the slot is the node (docs/ir-spec.md 6.1, L30's join: "Two
// class types of the same tree join at their nearest common node ... causes ordinary flows to use the injection of ownership 3.1").
// Each flow is an ordinary flow of a variant into a node-typed local (docs/ownership.md 3.1, "Flow and narrowing"), and the tests
// read the tag alone, so the texts give a lifted method and an accepted model that agrees with the JVM. No rule of section 7 or
// 7.3 refuses these, and no tool stop of 7.3 is about them: an extraction that stops ("a load of slot 1 as N, which no parameter or
// store gave that type") writes no document for any entry of the run.
public final class SlotJoin {
    public abstract static sealed class N permits V1, V2 {}

    public static final class V1 extends N {
        public final int a;
        public V1(int a) { this.a = a; }
    }

    public static final class V2 extends N {
        public final int b;
        public V2(int b) { this.b = b; }
    }

    /** if/else assignment: V1 on one arm, V2 on the other; N at the join. */
    public static int ifElse(int k) {
        N x;
        if (k > 0) x = new V1(k); else x = new V2(k);
        return x instanceof V1 ? 1 : 0;
    }

    /** declared with V1, reassigned with V2 on one arm. */
    public static int varThenIf(int k) {
        N x = new V1(k);
        if (k > 5) x = new V2(k);
        return x instanceof V1 ? 1 : 0;
    }

    /** the loop's back edge brings V2 into a slot that entered the loop with V1. */
    public static int loopBack(int k) {
        N x = new V1(k);
        int s = 0;
        for (int i = 0; i < k; i++) {
            if (x instanceof V1) s += 1;
            x = new V2(i);
        }
        return s;
    }

    /** the back edge's store is of the node (a joined value), but the first pass reaches the test through the V1 store. */
    public static int loopFirst(int k) {
        N x = new V1(k);
        int s = 0;
        for (int i = 0; i < k; i++) {
            if (x instanceof V1) s += 1;
            x = i >= 0 ? new V2(i) : x;
        }
        return s;
    }
}
