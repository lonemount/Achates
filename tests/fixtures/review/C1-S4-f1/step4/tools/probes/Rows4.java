// review probe of tests/fixtures/review/C1-S4-f1/step4: not a fixture here; rows.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-C1-S4-f1
// feature: Rows4
// compilers: javac, ecj
// milestone: M6
// verdict: REJECT
// covers: rule:call-sites
// method: same([[IIII)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Rows4Driver#same
// method: local([[IIII)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Rows4Driver#local
// method: apart([[IIII)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Rows4Driver#apart
// method: entry([[IIII)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Rows4Driver#entry
// method: still([[IIII)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Rows4Driver#still
// method: both([[IIII)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Rows4Driver#both
// method: via([[IIII)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Rows4Driver#via

package probe;

// C1-S4-f1, step 4: OwnArraycopyRowsMayOverlap's rejected call, `System.arraycopy(m[i], 0, m[j], 1, n)`, under witnesses that
// keep or break the step 0's O2 and O1 one at a time. `same` and `local` are the fixture's two rejects with its witness (the paths
// made one row by the indices, a forest at entry, a shift of one). `apart` aliases nothing, `entry` aliases the rows before the
// call (no forest at entry), `still` copies onto the same positions (no cell changes): each must fail. `both` adds 5.2's
// equal-path copy to the method, `via` reaches one through a callee, and both witnesses alias nothing at the rejected site: each
// passes on the equal-path copy's token alone, credited to the activation (O1, design note section 8), which is why the
// fixture's method holds no such copy and calls no method that does (section 11).
public final class Rows4 {
    static void same(int[][] m, int i, int j, int n) { System.arraycopy(m[i], 0, m[j], 1, n); }
    static void local(int[][] m, int i, int j, int n) { int[] s = m[i]; int[] d = m[j]; System.arraycopy(s, 0, d, 1, n); }
    static void apart(int[][] m, int i, int j, int n) { System.arraycopy(m[i], 0, m[j], 1, n); }
    static void entry(int[][] m, int i, int j, int n) { System.arraycopy(m[i], 0, m[j], 1, n); }
    static void still(int[][] m, int i, int j, int n) { System.arraycopy(m[i], 0, m[j], 0, n); }
    static void both(int[][] m, int i, int j, int n) { System.arraycopy(m[0], 0, m[0], 1, 1); System.arraycopy(m[i], 0, m[j], 1, n); }
    static void via(int[][] m, int i, int j, int n) { Rows4Shift.shift(m[0]); System.arraycopy(m[i], 0, m[j], 1, n); }
}
final class Rows4Shift {
    static void shift(int[] r) { System.arraycopy(r, 0, r, 1, 1); }
}
final class Rows4Driver {
    static int[][] rows() { return new int[][] {{1, 2, 3, 4}, {5, 6, 7, 8}}; }
    static void check(int[] r, int a, int b, int c, int d, String what) {
        if (r[0] != a || r[1] != b || r[2] != c || r[3] != d) throw new IllegalStateException(what + " " + java.util.Arrays.toString(r));
    }
    static void same() { int[][] m = rows(); Rows4.same(m, 1, 1, 3); check(m[1], 5, 5, 6, 7, "same"); }
    static void local() { int[][] m = rows(); Rows4.local(m, 0, 0, 3); check(m[0], 1, 1, 2, 3, "local"); }
    static void apart() { int[][] m = rows(); Rows4.apart(m, 0, 1, 3); check(m[1], 5, 1, 2, 3, "apart"); }
    static void entry() { int[] r = {1, 2, 3, 4}; int[][] m = {r, r}; Rows4.entry(m, 0, 1, 3); check(r, 1, 1, 2, 3, "entry"); }
    static void still() { int[][] m = rows(); Rows4.still(m, 1, 1, 3); check(m[1], 5, 6, 7, 8, "still"); }
    static void both() { int[][] m = rows(); Rows4.both(m, 0, 1, 3); check(m[1], 5, 1, 1, 3, "both"); }
    static void via() { int[][] m = rows(); Rows4.via(m, 0, 1, 3); check(m[1], 5, 1, 1, 3, "via"); }
}
