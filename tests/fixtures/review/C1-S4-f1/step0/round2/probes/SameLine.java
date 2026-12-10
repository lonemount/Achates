// review probe of tests/fixtures/review/C1-S4-f1/step0/round2: not a fixture here; probe2.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-C1-S4-f1
// feature: SameLine
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: SameLineDriver#run
// covers: rule:call-sites

package probe;

// M6-G6 (O1's sharper form: "a token at a JDK call only at a site that a manifest's ALIAS_ARGS reason names"), read against
// the checker's reasons, which name a line and never an instruction (docs/ownership.md: "The checker never sets `at`").
//   two: the allowed equal-path copy (5.2) and the rejected two-path copy on one line; the witness does not alias the
//        rejected copy (i != j), so any check (5) finding is the allowed copy's.
//   b/c: two methods on one line; c is the allowed equal-path copy, b calls c and then makes the rejected copy; the witness
//        does not alias b's rejected copy.
// Every part is headed REJECT ALIAS_ARGS so that each is judged; c's ACCEPTED is printed as a contradiction, the record wanted.
public final class SameLine {
    static void two(int[][] m, int i, int j, int n) { System.arraycopy(m[i], 0, m[i], 1, n); System.arraycopy(m[i], 0, m[j], 1, n); }

    static void b(int[][] m, int i, int j, int n) { c(m, i, n); System.arraycopy(m[i], 0, m[j], 1, n); } static void c(int[][] m, int i, int n) { System.arraycopy(m[i], 0, m[i], 1, n); }
}

final class SameLineDriver {
    static void run() {
        int[][] m = { { 1, 2, 3, 4 }, { 5, 6, 7, 8 } };
        SameLine.two(m, 0, 1, 2);
        if (m[0][1] != 1 || m[0][2] != 2 || m[1][1] != 1 || m[1][2] != 1) { throw new IllegalStateException("two"); }
        int[][] k = { { 1, 2, 3, 4 }, { 5, 6, 7, 8 } };
        SameLine.b(k, 0, 1, 2);
        if (k[0][1] != 1 || k[0][2] != 2 || k[1][1] != 1 || k[1][2] != 1) { throw new IllegalStateException("b"); }
    }
}
