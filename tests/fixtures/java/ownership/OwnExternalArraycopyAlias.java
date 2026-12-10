// achates-fixture
// source: ownership-rule
// feature: OwnExternalArraycopyAlias
// compilers: javac, ecj
// milestone: M5
// covers: rule:call-sites
// method: shiftUp([II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: shiftDown([II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: samePos([II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowShift([[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowVar([[III)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowLocal([[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: freshShift(II)[I
// verdict: ACCEPT
// evidence: diff+monitor
// method: freshRead(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: move([I[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: callDisjoint([I[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: callTwoRows([[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: callSame([II)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnExternalArraycopyAliasDriver#run
// method: callRows([[IIII)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnExternalArraycopyAliasDriver#run

package ownership;

// `System.arraycopy` with one array as source and destination (docs/ownership.md 5.2, "The equal-path arraycopy exception"). When
// the two bindings are the same path, the call is allowed through rule 3a, and the model copies a saved slice of the source into the
// destination once; the JVM's native copy behaves the same for an overlap in either direction and for equal positions. The array is
// a parameter (`shiftUp`: forward overlap, `shiftDown`: backward overlap, `samePos`: equal positions), a row of a parameter
// (`rowShift`: the constant slot `m[0]` twice; `rowVar`: `m[i]` twice is one path; `rowLocal`: a local bound to `m[1]`), and a fresh
// array (`freshShift` returns it, `freshRead` reads it back).
//
// The exception is for the JDK row alone. `move` is a method of this document and has the ordinary summary of 5.1 (reads `a`,
// `a[*]`, `b`; writes `b[*]`), so a call that passes one array for both parameters (`callSame`), or two rows that may be one
// (`callRows`: `m[i]` and `m[j]`), is `ALIAS_ARGS`: rule 3a, a path of the callee's writes may overlap a path it reads through the
// other parameter. `move` copies to position 1, so a shared array changes (fixture-format 6.2: a copy onto itself would show
// nothing). `callDisjoint` has two parameters (`disjoint`), and `callTwoRows` two different constant slots, so both are accepted.
public final class OwnExternalArraycopyAlias {
    static void shiftUp(int[] a, int n) { System.arraycopy(a, 0, a, 1, n); }

    static void shiftDown(int[] a, int n) { System.arraycopy(a, 1, a, 0, n); }

    static void samePos(int[] a, int n) { System.arraycopy(a, 2, a, 2, n); }

    static void rowShift(int[][] m, int n) { System.arraycopy(m[0], 0, m[0], 1, n); }

    static void rowVar(int[][] m, int i, int n) { System.arraycopy(m[i], 1, m[i], 0, n); }

    static void rowLocal(int[][] m, int n) {
        int[] r = m[1];
        System.arraycopy(r, 0, r, 2, n);
    }

    static int[] freshShift(int a, int b) {
        int[] t = new int[4];
        t[0] = a;
        t[1] = b;
        System.arraycopy(t, 0, t, 1, 3);
        return t;
    }

    static int freshRead(int a, int b) {
        int[] t = new int[4];
        t[0] = a;
        t[1] = b;
        System.arraycopy(t, 0, t, 1, 3);
        return t[1] * 3 + t[2];
    }

    static void move(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 1, n); }

    static void callDisjoint(int[] a, int[] b, int n) { move(a, b, n); }

    static void callTwoRows(int[][] m, int n) { move(m[0], m[1], n); }

    static void callSame(int[] a, int n) { move(a, a, n); }

    static void callRows(int[][] m, int i, int j, int n) { move(m[i], m[j], n); }
}

final class OwnExternalArraycopyAliasDriver {
    static void run() {
        int[] a = { 1, 2, 3, 4 };
        OwnExternalArraycopyAlias.callSame(a, 2);
        if (a[0] != 1 || a[1] != 1 || a[2] != 2 || a[3] != 4) { throw new IllegalStateException("callSame"); }
        int[][] m = { { 5, 6, 7, 8 }, { 9, 10, 11, 12 } };
        OwnExternalArraycopyAlias.callRows(m, 1, 1, 3);
        if (m[1][0] != 9 || m[1][1] != 9 || m[1][2] != 10 || m[1][3] != 11) { throw new IllegalStateException("callRows"); }
        if (m[0][1] != 6) { throw new IllegalStateException("callRows other row"); }
    }
}
