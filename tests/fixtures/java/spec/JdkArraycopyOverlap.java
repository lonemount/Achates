// achates-fixture
// source: jvm-spec
// feature: JdkArraycopyOverlap
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: shiftRight
// method: shiftLeft
// method: shiftBy
// method: selfEqual
// method: shiftRightLong
// method: shiftLeftByte
// method: insertAt
// method: removeAt
// method: rowShift
// method: freshShift
// bound: n in -3..40
// method: freshShiftLeft
// bound: n in -3..40

package spec;

// `System.arraycopy` with one array as both source and destination, overlapping. The API says the copy behaves as if the source
// range were first copied to a temporary array, so a copy to a higher position (`shiftRight`) does not smear the first element, and a
// copy to a lower position (`shiftLeft`) does not either. Equal positions (`selfEqual`) change nothing. The model reads the source
// slice before it writes (docs/ownership.md 5.2, "The equal-path arraycopy exception"; docs/naming.md), and the call is accepted
// because the two array arguments are one path: a parameter (`shiftRight` ...), a row of a parameter (`rowShift`, the same index
// expression in both operands), or a fresh array (`freshShift`). `insertAt` and `removeAt` are the usual uses. The `long` and
// `byte` variants carry the same copy at two other element types. The arrays are written, so the harness compares the updated
// parameter against the JVM's.
public final class JdkArraycopyOverlap {
    static void shiftRight(int[] a, int n) { System.arraycopy(a, 0, a, 1, n); }
    static void shiftLeft(int[] a, int n) { System.arraycopy(a, 1, a, 0, n); }
    static void shiftBy(int[] a, int sp, int dp, int n) { System.arraycopy(a, sp, a, dp, n); }
    static void selfEqual(int[] a, int p, int n) { System.arraycopy(a, p, a, p, n); }
    static void shiftRightLong(long[] a, int n) { System.arraycopy(a, 0, a, 2, n); }
    static void shiftLeftByte(byte[] a, int n) { System.arraycopy(a, 2, a, 0, n); }
    static void insertAt(int[] a, int i) { System.arraycopy(a, i, a, i + 1, a.length - i - 1); }
    static void removeAt(int[] a, int i) { System.arraycopy(a, i + 1, a, i, a.length - i - 1); }
    static void rowShift(int[][] m, int i, int n) { System.arraycopy(m[i], 0, m[i], 1, n); }
    static int[] freshShift(int n) {
        int[] t = new int[n];
        for (int i = 0; i < n; i++) { t[i] = i + 1; }
        System.arraycopy(t, 0, t, 1, n - 1);
        return t;
    }
    static int[] freshShiftLeft(int n) {
        int[] t = new int[n];
        for (int i = 0; i < n; i++) { t[i] = i + 1; }
        System.arraycopy(t, 1, t, 0, n - 1);
        return t;
    }
}
