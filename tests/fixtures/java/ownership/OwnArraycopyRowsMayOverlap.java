// achates-fixture
// source: ownership-rule
// feature: OwnArraycopyRowsMayOverlap
// compilers: javac, ecj
// milestone: M6
// covers: rule:call-sites
// method: rowsVar([[IIII)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArraycopyRowsMayOverlapDriver#run
// method: rowsLocal([[IIII)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArraycopyRowsMayOverlapDriver#run
// method: rowsConst([[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: twoParams([I[II)V
// verdict: ACCEPT
// evidence: diff+monitor

package ownership;

// A direct `System.arraycopy` between two different paths of one parameter (docs/ownership.md 5.2, "The equal-path arraycopy
// exception": "For different paths, apply 5.1's independence test unchanged. Paths that may overlap without being equal are
// `ALIAS_ARGS`; a runtime equality speculation is never enough"). `rowsVar` copies row `i` into row `j` of `m`, shifted by one:
// the paths `m[i]` and `m[j]` are not equal and may be one array, so the call is refused although a run with `i != j` shows
// nothing. `rowsLocal` is the same call through two locals bound to those rows. `rowsConst` copies between the constant slots 0
// and 1, which 5.1's independence test keeps apart, and `twoParams` between two parameters, which the manifest's `disjoint` word
// keeps apart: both accepted.
//
// What the evidence needs (fixture-format 6.2; the checklist's (a)). Check (5) is opened at the JDK call and compares the cells
// of an object reachable from two arguments at return. The witness makes the two paths one object through the indices, with
// `i == j` over a `m` whose rows are two arrays (a forest at the method's entry), and the copy shifts by one, so that the shared
// row differs at return: a copy onto the same position would show nothing. It does not use constant distinct slots (accepted by
// 5.1), and it does not make two rows one object before the call (no forest at entry, so no finding would be credited).
//
// The two rejects hold no copy of 5.2's equal-path row (`arraycopy(x, ., x, .)`) and call no method that holds one, directly or
// through others: the only call in each is the rejected one, so the only source of a finding credited to its activation is the
// rejected site, aliased by the witness. The equal-path copies are `OwnExternalArraycopyAlias`'s.
public final class OwnArraycopyRowsMayOverlap {
    static void rowsVar(int[][] m, int i, int j, int n) { System.arraycopy(m[i], 0, m[j], 1, n); }

    static void rowsLocal(int[][] m, int i, int j, int n) {
        int[] s = m[i];
        int[] d = m[j];
        System.arraycopy(s, 0, d, 1, n);
    }

    static void rowsConst(int[][] m, int n) { System.arraycopy(m[0], 0, m[1], 1, n); }

    static void twoParams(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 1, n); }
}

final class OwnArraycopyRowsMayOverlapDriver {
    static void run() {
        int[][] m = { { 1, 2, 3, 4 }, { 5, 6, 7, 8 } };
        OwnArraycopyRowsMayOverlap.rowsVar(m, 1, 1, 3);
        if (m[1][0] != 5 || m[1][1] != 5 || m[1][2] != 6 || m[1][3] != 7) { throw new IllegalStateException("rowsVar"); }
        if (m[0][0] != 1 || m[0][1] != 2 || m[0][2] != 3 || m[0][3] != 4) { throw new IllegalStateException("rowsVar other row"); }
        int[][] k = { { 1, 2, 3, 4 }, { 5, 6, 7, 8 } };
        OwnArraycopyRowsMayOverlap.rowsLocal(k, 0, 0, 3);
        if (k[0][0] != 1 || k[0][1] != 1 || k[0][2] != 2 || k[0][3] != 3) { throw new IllegalStateException("rowsLocal"); }
        if (k[1][0] != 5 || k[1][1] != 6 || k[1][2] != 7 || k[1][3] != 8) { throw new IllegalStateException("rowsLocal other row"); }
    }
}
