// achates-fixture
// source: jvm-spec
// feature: JdkArraysCopyOf
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: growI
// bound: n in -3..40
// method: growJ
// bound: n in -3..40
// method: growB
// bound: n in -3..40
// method: growS
// bound: n in -3..40
// method: growC
// bound: n in -3..40
// method: growZ
// bound: n in -3..40
// method: lengthOf
// bound: n in -3..40
// method: growThenSet
// bound: n in -3..40
// method: independent
// bound: n in -3..40
// method: rowCopy
// bound: n in -3..40
// method: copyEqual
// method: copyEmpty
// method: copyNegative
// method: copyMinInt

package spec;

// `java.util.Arrays.copyOf(T[], int)` for the six primitive element types (docs/ir-spec.md 7.2 E1; docs/naming.md `copyOf_i` ...
// `copyOf_z`). A null array throws `NullPointerException` first, a negative length `NegativeArraySizeException`; otherwise the result is
// a new array of exactly the requested length whose first `min(old, new)` cells are copied and the rest are the element's zero
// (`false` for `boolean`). The result is always a new array, also at equal length and at length 0: nothing written through it reaches
// the source (`independent`, `copyEqual`, `copyEmpty`; docs/ownership.md 5.2, "Fresh copyOf results"). The requested length is bounded
// at 40 in the header because the harness would otherwise ask for an array of `MAX_VALUE` cells (an `OutOfMemoryError` that `no_oom`
// leaves outside the promise); the negative lengths stay inside the bound, and `copyNegative` and `copyMinInt` fix a negative length
// with no allocation. `rowCopy` copies a row of a two-dimensional parameter, which is a one-dimensional primitive array.
public final class JdkArraysCopyOf {
    static int[] growI(int[] a, int n) { return java.util.Arrays.copyOf(a, n); }
    static long[] growJ(long[] a, int n) { return java.util.Arrays.copyOf(a, n); }
    static byte[] growB(byte[] a, int n) { return java.util.Arrays.copyOf(a, n); }
    static short[] growS(short[] a, int n) { return java.util.Arrays.copyOf(a, n); }
    static char[] growC(char[] a, int n) { return java.util.Arrays.copyOf(a, n); }
    static boolean[] growZ(boolean[] a, int n) { return java.util.Arrays.copyOf(a, n); }
    static int lengthOf(int[] a, int n) { return java.util.Arrays.copyOf(a, n).length; }
    static int[] growThenSet(int[] a, int n) {
        int[] r = java.util.Arrays.copyOf(a, n);
        r[0] = 7;
        return r;
    }
    static int independent(int[] a, int n) {
        int[] r = java.util.Arrays.copyOf(a, n);
        if (r.length > 0 && a.length > 0) { r[0] = a[0] + 1; }
        return a.length > 0 ? a[0] : -1;
    }
    static int[] rowCopy(int[][] m, int n) { return java.util.Arrays.copyOf(m[0], n); }
    static int[] copyEqual(int[] a) {
        int[] r = java.util.Arrays.copyOf(a, a.length);
        if (r.length > 0) { r[0] = r[0] + 1; }
        return r;
    }
    static int[] copyEmpty(int[] a) { return java.util.Arrays.copyOf(a, 0); }
    static int[] copyNegative(int[] a) { return java.util.Arrays.copyOf(a, -1); }
    static long[] copyMinInt(long[] a) { return java.util.Arrays.copyOf(a, Integer.MIN_VALUE); }
}
