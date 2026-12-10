// achates-fixture
// source: jvm-spec
// feature: TvNearAliasPair
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-near-miss, rule:params-borrowed
// method: through
// method: throughTwo

package spec;

// Near-miss (M12-F1): two array parameters that may be one object in a caller, one written and the other read. The verdict assumes
// `disjoint(a, b)` (docs/promise/assumptions.md), so the method is accepted and the differential run never passes one array twice; the
// semantics gives the aliased run a meaning all the same (the write is seen through the other name), and the theorem's `A` excludes it.
public final class TvNearAliasPair {
    static int through(int[] a, int[] b) {
        a[0] = 5;
        return b[0];
    }
    static int throughTwo(int[] a, int[] b, int i) {
        b[i] = 9;
        a[i] = a[i] + 1;
        return b[i] + a[0];
    }
}
