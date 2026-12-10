// review probe of tests/fixtures/review/C1-S4-f1/step0: not a fixture here; probe.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-C1-S4-f1
// feature: Shared
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: SharedDriver#run
// covers: rule:call-sites

package probe;

// The forest condition at the activation's entry (docs/notes/evidence.md, "Check 5 at fixture calls"), on the shape the sixth
// case of C1-S4 needs. `rows(m, i, j, n)` is the fixture-call analogue of a direct `arraycopy(m[i], 0, m[j], 1, n)`. The witness
// makes the two rows one object before the call (m[0] == m[1]) and passes i = 0, j = 1: the inputs are no forest at entry, so no
// check (5) finding is credited, today at a fixture call and under the form at a JDK call alike. A witness for the sixth case
// must therefore alias by the indices (Rows.direct), not by the rows.
public final class Shared {
    static void move(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 1, n); }

    static void rows(int[][] m, int i, int j, int n) { move(m[i], m[j], n); }
}

final class SharedDriver {
    static void run() {
        int[] r = { 1, 2, 3, 4 };
        int[][] m = { r, r };
        Shared.rows(m, 0, 1, 2);
        if (r[1] != 1 || r[2] != 2 || r[3] != 4) { throw new IllegalStateException("rows"); }
    }
}
