// achates-fixture
// source: ownership-rule
// feature: OwnSummaryMutualWrite
// compilers: javac, ecj
// milestone: M4
// covers: rule:summaries, rule:call-sites
// method: evenPair
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// method: oddPair
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// method: callEvenSame
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnSummaryMutualWriteDriver#run

package ownership;

// Mutual recursion where only one member writes: `evenPair` has no write in its own body, but it calls `oddPair`, which writes
// `a[0]`, and the two form one strongly connected component whose summaries both hold that write when the rounds end. So
// `evenPair(a, a, 3)` passes one array twice to a writer of the first (docs/ownership.md section 5.1, "Strongly connected
// components"; section 11 example 16: `evenPair`, `oddPair`, `callEvenSame`). Each member is accepted by itself. `oddPair` stores `b[0] + 1`, so the one array passed twice changes (a plain copy of a cell onto itself would not,
// and check (5) would see nothing).
public final class OwnSummaryMutualWrite {
    static void evenPair(int[] a, int[] b, int n) {
        if (n <= 0) { return; }
        oddPair(a, b, n - 1);
    }

    static void oddPair(int[] a, int[] b, int n) {
        if (n <= 0) { return; }
        a[0] = b[0] + 1;
        evenPair(a, b, n - 1);
    }

    static void callEvenSame(int[] a) { evenPair(a, a, 3); }
}

final class OwnSummaryMutualWriteDriver {
    static void run() {
        int[] a = new int[3];
        a[0] = 4;
        OwnSummaryMutualWrite.callEvenSame(a);
        if (a[0] != 5) { throw new IllegalStateException("callEvenSame"); }
    }
}
