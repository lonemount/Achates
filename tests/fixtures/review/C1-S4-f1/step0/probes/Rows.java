// review probe of tests/fixtures/review/C1-S4-f1/step0: not a fixture here; probe.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-C1-S4-f1
// feature: Rows
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: RowsDriver#run
// covers: rule:call-sites

package probe;

// Shapes for check (5) at a JDK call (decision "C1-S5, second pass", item 2). Every part is headed REJECT ALIAS_ARGS so that the
// run judges `monitor` for each; where the checker accepts a method (move, shiftVar) the run prints the contradiction, which is the
// record wanted: the equal-path row `arraycopy(m[i], 0, m[i], 1, n)` is ACCEPTED (docs/ownership.md 5.2), the two-path row
// `arraycopy(m[i], 0, m[j], 1, n)` is REJECTED ALIAS_ARGS.
//   viaMove: the rejected site is a fixture call; the witness aliases it with a forest at entry (i == j): check (5) today.
//   direct:  the same, at the JDK call itself: no check (5) today (the gap C1-S4-f1 closes).
//   both:    an allowed equal-path arraycopy beside the rejected fixture call; the witness does not alias the rejected site (i != j).
//            Today: no finding. Under the form, the allowed site's token sees one array twice and its cells shifted (tools/Token5.java).
public final class Rows {
    static void move(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 1, n); }

    static void viaMove(int[][] m, int i, int j, int n) { move(m[i], m[j], n); }

    static void direct(int[][] m, int i, int j, int n) { System.arraycopy(m[i], 0, m[j], 1, n); }

    static void shiftVar(int[][] m, int i, int n) { System.arraycopy(m[i], 0, m[i], 1, n); }

    static void both(int[][] m, int i, int j, int n) {
        System.arraycopy(m[i], 0, m[i], 1, n);
        move(m[i], m[j], n);
    }
}

final class RowsDriver {
    static void run() {
        int[][] m = { { 1, 2, 3, 4 }, { 5, 6, 7, 8 } };
        Rows.viaMove(m, 1, 1, 2);
        if (m[1][1] != 5 || m[1][2] != 6 || m[1][3] != 8) { throw new IllegalStateException("viaMove"); }
        int[][] d = { { 1, 2, 3, 4 }, { 5, 6, 7, 8 } };
        Rows.direct(d, 0, 0, 2);
        if (d[0][1] != 1 || d[0][2] != 2 || d[0][3] != 4) { throw new IllegalStateException("direct"); }
        int[][] k = { { 1, 2, 3, 4 }, { 5, 6, 7, 8 } };
        Rows.both(k, 0, 1, 2);
        if (k[0][1] != 1 || k[0][2] != 2 || k[1][1] != 1 || k[1][2] != 1 || k[1][3] != 8) { throw new IllegalStateException("both"); }
    }
}
