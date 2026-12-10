// achates-fixture
// source: jvm-spec
// feature: NamesOverloadArray
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Overloads that differ in an array type: `sum([I)I`, `sum([J)I`, `sum([B)I`, `sum([C)I`, `sum([Z)I`, `sum([[I)I` and `sum([II)I`,
// and `twice([I)[I` beside `twice([J)[J`, whose returns are arrays. The suffix spells an array by its descriptor, with the `[`
// (`docs/naming.md`, "Names", "Overloads": `sum_[I_I`, written between guillemets by rule 2), so the names differ though each
// parameter has the same element count. `callAll` calls five of them, `callTwice` the two that return arrays.
public final class NamesOverloadArray {
    static int sum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int sum(long[] a) {
        long s = 0L;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return (int) s;
    }
    static int sum(byte[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int sum(char[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int sum(boolean[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) {
            if (a[i]) { s += 1; }
        }
        return s;
    }
    static int sum(int[][] m) {
        int s = 0;
        for (int i = 0; i < m.length; i++) {
            for (int j = 0; j < m[i].length; j++) { s += m[i][j]; }
        }
        return s;
    }
    static int sum(int[] a, int from) {
        int s = 0;
        for (int i = from; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int[] twice(int[] a) {
        int[] r = new int[a.length];
        for (int i = 0; i < a.length; i++) { r[i] = a[i] * 2; }
        return r;
    }
    static long[] twice(long[] a) {
        long[] r = new long[a.length];
        for (int i = 0; i < a.length; i++) { r[i] = a[i] * 2L; }
        return r;
    }
    static int callAll(int[] a, long[] b, byte[] c, int[][] m) { return sum(a) + sum(b) + sum(c) + sum(m) + sum(a, 1); }
    static int callTwice(int[] a, long[] b) { return twice(a).length + twice(b).length; }
}
