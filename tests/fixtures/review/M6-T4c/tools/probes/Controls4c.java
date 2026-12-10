package review.probe4c;

// Controls of review/M6-T4c (round 1, F1), no fixture: SlotJoin's and SlotStale's methods written so that every store into the slot
// already has the node's type (a stack join before the astore, which L15's flush writes with the successor's type). The lifter then
// injects at each flow (docs/ir-spec.md 6.1, L30) and these are the documents that the fixtures' verdicts ask for: the plain forms
// accepted, the cast after a store on one arm refused with UNSUPPORTED_INSN:checkcast, and the mixed form with the three rows. Pinned in
// expected/controls.txt; they pass on the branch, and show that the checker gives the fixtures' verdicts on the injected documents.
public final class Controls4c {
    public abstract static sealed class N permits V1, V2 {}

    public static final class V1 extends N {
        public final int a;
        public V1(int a) { this.a = a; }
    }

    public static final class V2 extends N {
        public final int b;
        public V2(int b) { this.b = b; }
    }

    public static int ifElseFixed(int k) {
        N x = k > 0 ? new V1(k) : new V2(k);
        return x instanceof V1 ? 1 : 0;
    }

    public static int varThenIfFixed(int k) {
        N x = k > 100 ? new V2(k) : new V1(k);
        x = k > 5 ? new V2(k) : x;
        return x instanceof V1 ? 1 : 0;
    }

    public static int loopBackFixed(int k) {
        N x = k > 100 ? new V2(k) : new V1(k);
        int s = 0;
        for (int i = 0; i < k; i++) {
            if (x instanceof V1) s += 1;
            x = i >= 0 ? new V2(i) : x;
        }
        return s;
    }

    public static int staleFixed(int k) {
        N x = k > 0 ? new V1(k) : new V2(k);
        x = k > 5 ? new V2(k) : x;
        return x instanceof V1 ? 1 : 0;
    }

    public static int staleCastFixed(int k) {
        N x = k > 0 ? new V1(k) : new V2(k);
        if (!(x instanceof V1)) return 0;
        x = k > 5 ? new V2(k) : x;
        V1 v = (V1) x;
        return 1;
    }

    public static int staleCastMixedFixed(int k) {
        N x = k > 0 ? new V1(k) : new V2(k);
        if (!(x instanceof V1)) return 0;
        x = k > 5 ? new V2(k) : x;
        Object other = k > 1 ? new int[1] : new long[1];
        if (other == null) return 2;
        V1 v = (V1) x;
        return 1;
    }
}
