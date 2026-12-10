// achates-fixture
// source: tricky-source
// feature: ArrCopyLoop
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:two-index-loop, pitfall:bounds-checks

package tricky;

// Copying and reversing with indices that move together or toward each other. `copy` writes `dst[i] = src[i]` for every index of
// `src` and throws ArrayIndexOutOfBoundsException when `dst` is shorter, after it has written the elements before (the array
// after a throw is not compared, only the exception class); `copyBounded` stops at the shorter one. `reverseInPlace` swaps from
// both ends with `i < j` as the test, so the middle element of an odd length stays and an empty array never enters the loop.
// `copyForward` and `copyBackward` copy inside one array, forward and backward, so that an overlap reads values the loop has
// already written (`copyForward(a, k)` with `k = 1` fills the array with `a[0]`). `copyOf` and `reversed` return a fresh array.
public final class ArrCopyLoop {
    static void copy(int[] src, int[] dst) { for (int i = 0; i < src.length; i++) { dst[i] = src[i]; } }
    static void copyBounded(int[] src, int[] dst) {
        int n = src.length < dst.length ? src.length : dst.length;
        for (int i = 0; i < n; i++) { dst[i] = src[i]; }
    }
    static void copyBytes(byte[] src, byte[] dst) { for (int i = 0; i < src.length; i++) { dst[i] = src[i]; } }
    static void copyWiden(byte[] src, int[] dst) { for (int i = 0; i < src.length; i++) { dst[i] = src[i]; } }
    static void copyNarrow(int[] src, byte[] dst) { for (int i = 0; i < src.length; i++) { dst[i] = (byte) src[i]; } }
    static void reverseInPlace(int[] a) {
        for (int i = 0, j = a.length - 1; i < j; i++, j--) { int t = a[i]; a[i] = a[j]; a[j] = t; }
    }
    static void reverseBytes(byte[] a) {
        for (int i = 0, j = a.length - 1; i < j; i++, j--) { byte t = a[i]; a[i] = a[j]; a[j] = t; }
    }
    static void reverseChars(char[] a) {
        for (int i = 0, j = a.length - 1; i < j; i++, j--) { char t = a[i]; a[i] = a[j]; a[j] = t; }
    }
    static void reverseInto(int[] src, int[] dst) {
        int n = src.length;
        for (int i = 0; i < n; i++) { dst[n - 1 - i] = src[i]; }
    }
    static void rotateLeft(int[] a) {
        if (a.length < 2) { return; }
        int first = a[0];
        for (int i = 0; i < a.length - 1; i++) { a[i] = a[i + 1]; }
        a[a.length - 1] = first;
    }
    static void copyForward(int[] a, int k) { for (int i = k; i < a.length; i++) { a[i] = a[i - k]; } }
    static void copyBackward(int[] a, int k) { for (int i = a.length - 1; i >= k; i--) { a[i] = a[i - k]; } }
    static int[] copyOf(int[] a) {
        int[] r = new int[a.length];
        for (int i = 0; i < a.length; i++) { r[i] = a[i]; }
        return r;
    }
    static int[] reversed(int[] a) {
        int[] r = new int[a.length];
        for (int i = 0, j = a.length - 1; j >= 0; i++, j--) { r[i] = a[j]; }
        return r;
    }
    static long[] copyLongs(long[] a) {
        long[] r = new long[a.length];
        for (int i = 0; i < a.length; i++) { r[i] = a[i]; }
        return r;
    }
}
