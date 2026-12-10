// achates-fixture
// source: ownership-rule
// feature: OwnSummaryMutualRead
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:summaries
// method: evenSum
// bound: n in -3..40
// method: oddSum
// bound: n in -3..40
// method: evenDot
// bound: n in -3..40
// method: oddDot
// bound: n in -3..40
// method: selfDot
// bound: n in -3..40

package ownership;

// Mutual recursion with reads only: each pair is one strongly connected component whose summaries, at the fixpoint, hold reads and
// no writes (docs/ownership.md section 5.1). `selfDot` passes one array twice to the pair `evenDot`/`oddDot`, which is accepted
// because neither member writes.
public final class OwnSummaryMutualRead {
    static int evenSum(int[] a, int n) {
        if (n <= 0) { return 0; }
        return a[0] + oddSum(a, n - 1);
    }

    static int oddSum(int[] a, int n) {
        if (n <= 0) { return 0; }
        return a[0] * 2 + evenSum(a, n - 1);
    }

    static int evenDot(int[] a, int[] b, int n) {
        if (n <= 0) { return 0; }
        return a[0] * b[0] + oddDot(a, b, n - 1);
    }

    static int oddDot(int[] a, int[] b, int n) {
        if (n <= 0) { return 0; }
        return a[0] - b[0] + evenDot(a, b, n - 1);
    }

    static int selfDot(int[] a, int n) { return evenDot(a, a, n); }
}
