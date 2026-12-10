// achates-fixture
// source: pitfall
// feature: PitBoundsMaxIndex
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks

package pitfall;

// Pitfall: the extreme indices. `a[Integer.MAX_VALUE]` and `a[Integer.MIN_VALUE]` throw for any array that fits in memory (no
// array has 2^31 - 1 elements here). An index that is computed can reach them through the int wraparound: `i + 1` of MAX_VALUE
// is MIN_VALUE (negative), `i - 1` of MIN_VALUE is MAX_VALUE, `i * 2` of 2^30 is MIN_VALUE, and `-i` of MIN_VALUE is still
// MIN_VALUE, so `negateIndex` does not make it positive. `maskedIndex` clears the sign bit, so it is never negative, but it can
// be out of range; `wrapIndex` is `(i + n) % n`, whose remainder keeps the sign of the dividend (negative for a very
// negative i), and throws ArithmeticException for an empty array before it indexes.
public final class PitBoundsMaxIndex {
    static int atMax(int[] a) { return a[Integer.MAX_VALUE]; }
    static int atMin(int[] a) { return a[Integer.MIN_VALUE]; }
    static void storeAtMax(int[] a) { a[Integer.MAX_VALUE] = 1; }
    static int atIndex(int[] a, int i) { return a[i]; }
    static int atIndexPlus(int[] a, int i) { return a[i + 1]; }
    static int atIndexMinus(int[] a, int i) { return a[i - 1]; }
    static int negateIndex(int[] a, int i) { return a[i < 0 ? -i : i]; }
    static int halfUnsigned(int[] a, int i) { return a[i >>> 1]; }
    static int maskedIndex(int[] a, int i) { return a[i & 0x7fffffff]; }
    static int wrapIndex(int[] a, int i) { return a[(i + a.length) % a.length]; }
    static int mulIndex(int[] a, int i) { return a[i * 2]; }
    static long longAtMax(long[] a) { return a[Integer.MAX_VALUE]; }
    static int byteAtIndex(byte[] a, int i) { return a[i]; }
}
