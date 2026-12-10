// achates-fixture
// source: ownership-rule
// feature: OwnFreshFilledReturn
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations
// method: squares
// bound: n in -3..40
// method: prefixSums
// bound: n in -3..40

package ownership;

// Allocate, fill in a loop, return: every store is a scalar store into the root A(s), and the local still names it at the
// `return`, which no parameter's tree holds.
public final class OwnFreshFilledReturn {
    static int[] squares(int n) {
        int[] r = new int[n];
        for (int i = 0; i < r.length; i++) { r[i] = i * i; }
        return r;
    }
    static long[] prefixSums(int n) {
        long[] r = new long[n];
        long s = 0;
        for (int i = 0; i < r.length; i++) {
            s += i;
            r[i] = s;
        }
        return r;
    }
}
