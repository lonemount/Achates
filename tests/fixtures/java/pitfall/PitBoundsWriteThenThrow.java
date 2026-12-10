// achates-fixture
// source: pitfall
// feature: PitBoundsWriteThenThrow
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks

package pitfall;

// Pitfall: a loop that writes until it meets a bad index leaves the array half written and then throws. The comparison takes
// the exception (its class, ArrayIndexOutOfBoundsException) and ignores the array, since the state after a throw is unspecified
// (`docs/promise/same-behavior.md` 3.2); a model that did not stop at the bad index, or threw the wrong exception, is the
// mismatch. `fillUpTo(a, n)` writes `n` elements and throws when `n` is more than the length, after writing all of them;
// `writeForever` has no exit but the exception (it ends at the length, or at once for a negative or a too large `from`).
// `copyInto` writes the first elements of `src` into `dst` and throws when `src` is the longer. `incrementAll` counts the
// elements it changed, and its count is lost with the throw.
public final class PitBoundsWriteThenThrow {
    static void fillUpTo(int[] a, int n) {
        for (int i = 0; i < n; i++) { a[i] = i + 1; }
    }
    static int writeThenRead(int[] a, int n) {
        for (int i = 0; i < n; i++) { a[i] = i; }
        return a[n];
    }
    static int copyInto(int[] dst, int[] src) {
        for (int i = 0; i < src.length; i++) { dst[i] = src[i]; }
        return dst.length;
    }
    static void writeForever(byte[] a, int from) {
        for (int i = from; ; i++) { a[i] = 0; }
    }
    static int sumToBadIndex(int[] a, int n) {
        int s = 0;
        for (int i = 0; i < n; i++) { s += a[i]; }
        return s;
    }
    static void swapThenRead(int[] a, int i, int j) {
        int t = a[i];
        a[i] = a[j];
        a[j] = t;
    }
    static int incrementAll(int[] a, int n) {
        int done = 0;
        for (int i = 0; i < n; i++) { a[i]++; done++; }
        return done;
    }
}
