// achates-fixture
// source: promoted:review-M6-T4c
// feature: SlotStale
// compilers: javac, ecj
// milestone: M6
// method: stale(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: k in -8..8
// method: staleCast(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
// method: staleCastMixed(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload, UNSUPPORTED_INSN:checkcast
// evidence: none
package review;

// Reviewer fixture (M6-T4c, round 1, F1): the slot first holds the node (the store of a ternary's joined value), and one arm stores a
// variant into it. On the JVM the slot then holds the V2 object: stale(6) is 0, and staleCast(6) throws ClassCastException.
// - stale: by docs/ir-spec.md 6.1 (L30) the arm's store is an ordinary flow into the node-typed local (docs/ownership.md 3.1), and the
//   test reads the tag (3.2.4): an accepted model must give 0 at k = 6. A document whose test reads the value stored before the arm
//   gives 1 there.
// - staleCast: 6.1's must-analysis (KS3.3): "Any other assignment to y removes y from its old class, puts it alone and gives it no
//   fact", and at the meet "the facts intersect". The store on the arm kills the fact that the test proved, so the cast after the join
//   is not proved: "Every other cast in a tree is UNSUPPORTED_INSN:checkcast" (7.3: "A tree cast not proved by 6.1", a type row of step
//   3). A narrowing marked proved here is false on the JVM for k > 5.
// - staleCastMixed: staleCast with an `Object` local (the join of an int[] and a long[]), whose rows are UNSUPPORTED_INSN:astore and
//   :aload (docs/ir-spec.md L12's type rows, as for `Object[] o = c ? a : b`). Section 7's rows are independent, and 7.3: "An unproved
//   tree cast is a type row of step 3", so the reasons hold the cast's row too.
public final class SlotStale {
    public abstract static sealed class N permits V1, V2 {}

    public static final class V1 extends N {
        public final int a;
        public V1(int a) { this.a = a; }
    }

    public static final class V2 extends N {
        public final int b;
        public V2(int b) { this.b = b; }
    }

    public static int stale(int k) {
        N x = k > 0 ? new V1(k) : new V2(k);
        if (k > 5) x = new V2(k);
        return x instanceof V1 ? 1 : 0;
    }

    public static int staleCast(int k) {
        N x = k > 0 ? new V1(k) : new V2(k);
        if (!(x instanceof V1)) return 0;
        if (k > 5) x = new V2(k);
        V1 v = (V1) x;
        return 1;
    }

    public static int staleCastMixed(int k) {
        N x = k > 0 ? new V1(k) : new V2(k);
        if (!(x instanceof V1)) return 0;
        if (k > 5) x = new V2(k);
        Object other = k > 1 ? new int[1] : new long[1];
        if (other == null) return 2;
        V1 v = (V1) x;
        return 1;
    }
}
