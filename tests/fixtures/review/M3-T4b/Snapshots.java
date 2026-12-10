// achates-fixture
// source: promoted:review-M3-T4b
// feature: Snapshots
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths, rule:null-elements, rule:fresh-allocations
// method: copyLenAfterWrite([I)I
// method: rowLenAfterWrite([[I)I
// method: lenInIndex([[I[I)I
// method: aliasTwoLocals([[I)I
// method: nullLocalTested([II)I
// method: paramNullTest([II)I
// method: checkOrder([III)I
// method: lenOfFreshAfterMove([[I)I
// method: moveThenWriteViaSlot([[II)I
// method: rowOfFreshRead(I)I
// bound: n in -2..6
// method: copyOfCopy([[II)I
// method: rebindLenJoin([I[II)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: maybeNullUse([II)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// method: storeNullRow([[I)V
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: snapshotOfMovedRow([[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none

package review;

// Reviewer fixture (M3-T4b: the snapshot rule of docs/naming.md "Roots and snapshots"). A reference local holds the reference as it was
// assigned; the emitter reads it for nullness and length only, and the contents through the root along the resolution's path. So a copy
// of a parameter read after a write through the parameter (copyLenAfterWrite), a row read after a write through the matrix
// (rowLenAfterWrite), a length used in the index of a path (lenInIndex), two locals bound to one path (aliasTwoLocals), a copy of a copy
// (copyOfCopy) and a fresh array that is moved and then read through its old local (lenOfFreshAfterMove, moveThenWriteViaSlot: the
// resolution rebinds it to the slot) must all see the writes. A null local tested (nullLocalTested) and a parameter tested against null
// (paramNullTest) have a dead arm; the order of the checks (checkOrder: two index checks, then the divisor) decides which exception is
// thrown. The rejects are the text's (M6-T1a's): a local that is one of two parameters at a join and then read (rebindLenJoin: AMBIGUOUS_PATH),
// a null stored into a slot (storeNullRow), and a row's snapshot read after a move replaced the row (snapshotOfMovedRow: the path ended at
// the move, event 2 of section 4); a maybe-null local used (maybeNullUse) is refined by its check.nonnull before the alen and accepted.
public class Snapshots {
    static int copyLenAfterWrite(int[] a) { int[] r = a; a[0] = 5; return r.length * 100 + r[0]; }
    static int rowLenAfterWrite(int[][] m) { int[] r = m[0]; m[0][0] = 3; return r.length * 100 + r[0]; }
    static int lenInIndex(int[][] m, int[] a) { m[a.length & 1][0] = 1; return m[a.length & 1][0] + m[a.length & 1].length; }
    static int aliasTwoLocals(int[][] m) { int[] x = m[0]; int[] y = m[0]; x[0] = 1; y[1] = x[0] + 1; return y[0] * 10 + x[1] + x.length; }
    static int nullLocalTested(int[] a, int c) { int[] t = null; if (c > 0) { return t == null ? 1 : 0; } return a.length; }
    static int paramNullTest(int[] a, int c) { if (a == null) { return -1; } return a[0] + c; }
    static int checkOrder(int[] a, int i, int j) { return a[i] / (a[j] - a[i]) + a[j]; }
    static int lenOfFreshAfterMove(int[][] m) { int[] t = new int[3]; t[0] = 4; m[0] = t; t[1] = 5; return t.length * 100 + t[0] * 10 + m[0][1]; }
    static int moveThenWriteViaSlot(int[][] m, int i) { int[] t = new int[2]; t[0] = 1; m[i] = t; m[i][1] = 2; return t[0] * 10 + t[1]; }
    static int rowOfFreshRead(int n) { int[][] g = new int[n][3]; int[] r = g[0]; r[1] = 5; g[0][2] = r[1] + 1; return g[0][1] * 10 + r[2]; }
    static int copyOfCopy(int[][] m, int i) { int[] x = m[i]; int[] y = x; int[] z = y; z[0] = i; x[1] = z[0] + 1; return y[0] * 10 + m[i][1]; }
    static int rebindLenJoin(int[] a, int[] b, int c) { int[] x = a; if (c > 0) { x = b; } return x.length; }
    static int maybeNullUse(int[] a, int c) { int[] t = c > 0 ? a : null; return t.length; }
    static void storeNullRow(int[][] m) { m[0] = null; }
    static int snapshotOfMovedRow(int[][] m) { int[] r = m[0]; int[] t = new int[2]; m[0] = t; return r.length; }
}
