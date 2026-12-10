// achates-fixture
// source: jvm-spec
// feature: JdkArraycopyRows
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowToRow
// method: rowToRowTwice
// method: rowToFresh
// bound: n in -3..40
// method: freshToRow
// bound: n in -3..40
// method: viaWrapperConstRows
// method: shiftInto
// method: copyRefs
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: viaWrapperRowsOfParams
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: JdkArraycopyRowsDriver#run
// covers: rule:call-sites

package spec;

// `System.arraycopy` over the rows of a two-dimensional array (docs/ir-spec.md 7.2 E2 item 3; docs/ownership.md 5.2 and 5.1 rule 3).
// Each row is a `[I`, so the call links when its two operands are rows (a load of a row is a path `m[k]`, section 4):
// - `rowToRow` copies row 0 into row 1 and `rowToRowTwice` copies row 0 into row 1 and row 1 into row 2: the constant indices
//   differ, so the two paths cannot overlap ("Covering": two constant index steps with different values are different slots) and
//   the destination write `m[1][*]` does not meet the source read `m[0]`. Accepted. `rowToFresh` and `freshToRow` pair a row with
//   an array of the caller's own, which is a root of its own.
// - `viaWrapperConstRows` calls a method of this file that wraps the copy (`shiftInto`, accepted and judged itself: it writes `d[*]` and reads `s[*]`; docs/fixture-format.md 6.2 opens check (5) at a fixture call, and a JDK call is not one, which is why the rejected case goes through the wrapper) with
//   rows 0 and 1. A lifted wrapper has its ordinary summary (5.2: "It grants no alias permission to ... a lifted wrapper's callers").
// - `viaWrapperRowsOfParams` calls the same wrapper with `m[i]` and `m[j]`: the indices are two parameters, so the rows may be one
//   array, the callee writes through one and reads through the other (rule 3a), and the call is `ALIAS_ARGS`. The wrapper shifts
//   by one, so the witness that calls it with `i == j` over a forest (the monitor needs no sharing at the entry of the activation,
//   docs/notes/evidence.md "Check 5") passes one row twice, and sees that array change at return, check (5) of the monitor.
// - `copyRefs` copies the outer array: its operands are `[[I`, nested arrays, which E2 does not link (docs/ir-spec.md 7.2), and the
//   copy of rows themselves would share them: the call has no model, `UNKNOWN_EXTERNAL`.
public final class JdkArraycopyRows {
    static void shiftInto(int[] s, int[] d, int n) { System.arraycopy(s, 0, d, 1, n); }
    static void rowToRow(int[][] m, int n) { System.arraycopy(m[0], 0, m[1], 0, n); }
    static void rowToRowTwice(int[][] m, int n) {
        System.arraycopy(m[0], 0, m[1], 0, n);
        System.arraycopy(m[1], 1, m[2], 0, n);
    }
    static void rowToFresh(int[][] m, int n) {
        int[] t = new int[n];
        System.arraycopy(m[0], 0, t, 0, n);
        m[1][0] = t.length;
    }
    static void freshToRow(int[][] m, int n) {
        int[] t = new int[n];
        for (int i = 0; i < n; i++) { t[i] = i + 5; }
        System.arraycopy(t, 0, m[0], 0, n);
    }
    static void viaWrapperConstRows(int[][] m, int n) { shiftInto(m[0], m[1], n); }
    static void viaWrapperRowsOfParams(int[][] m, int i, int j, int n) { shiftInto(m[i], m[j], n); }
    static void copyRefs(int[][] a, int[][] b, int n) { System.arraycopy(a, 0, b, 0, n); }
}

final class JdkArraycopyRowsDriver {
    static void run() {
        int[][] m = new int[2][];
        m[0] = new int[4];
        m[1] = new int[] {1, 2, 3, 4};
        JdkArraycopyRows.viaWrapperRowsOfParams(m, 1, 1, 3);
        if (m[1][1] != 1 || m[1][3] != 3) { throw new IllegalStateException("viaWrapperRowsOfParams"); }
    }
}
