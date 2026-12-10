// achates-fixture
// source: ownership-rule
// feature: OwnSummaryReadOnlyChain
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:summaries, rule:call-sites
// method: sum
// method: wrapSum
// method: callWrapSame

package ownership;

// Reads only, through two levels: the summaries of `sum` and `wrapSum` have reads and no writes, so the same array passed twice at
// the top is fine (docs/ownership.md section 5.1; section 11 example 15: `callSumSame`).
public final class OwnSummaryReadOnlyChain {
    static int sum(int[] a, int[] b, int i) { return a[i] + b[i]; }

    static int wrapSum(int[] x, int[] y, int i) { return sum(x, y, i); }

    static int callWrapSame(int[] a, int i) { return wrapSum(a, a, i); }
}
