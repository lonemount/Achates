// achates-fixture
// source: ownership-rule
// feature: OwnSummaryTransitive
// compilers: javac, ecj
// milestone: M4
// covers: rule:summaries, rule:call-sites
// method: copy
// verdict: ACCEPT
// evidence: diff+monitor
// method: wrapCopy
// verdict: ACCEPT
// evidence: diff+monitor
// method: callWrapSame
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnSummaryTransitiveDriver#run

package ownership;

// A callee that writes through a second callee: `wrapCopy` has no write of its own, but its summary holds the write that `copy`
// makes through its arguments, so a caller that passes one array twice to `wrapCopy` is refused (docs/ownership.md section 5.1,
// "Summaries", section 11 example 16: `wrapCopy`, `callWrapSame`). `copy` stores the second cell plus one so that the one array passed
// twice changes (a cell copied onto itself would leave check (5) nothing to see).
public final class OwnSummaryTransitive {
    static void copy(int[] a, int[] b, int i) { a[i] = b[i] + 1; }

    static void wrapCopy(int[] x, int[] y, int i) { copy(x, y, i); }

    static void callWrapSame(int[] a, int i) { wrapCopy(a, a, i); }
}

final class OwnSummaryTransitiveDriver {
    static void run() {
        int[] a = new int[4];
        a[1] = 5;
        OwnSummaryTransitive.callWrapSame(a, 1);
        if (a[1] != 6) { throw new IllegalStateException("callWrapSame"); }
    }
}
