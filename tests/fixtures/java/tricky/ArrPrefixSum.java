// achates-fixture
// source: tricky-source
// feature: ArrPrefixSum
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:in-place-update, tricky:narrow-compound, pitfall:overflow@int, pitfall:overflow@long, pitfall:signed-bytes

package tricky;

// Prefix sums written in place: `a[i] += a[i - 1]` reads the element the previous pass has just updated, so each element
// becomes the running total. The sums wrap in the element's own width: `prefixBytes` and `prefixShorts` narrow every sum back
// (the compound assignment hides an i2b or i2s), `prefix` wraps at 32 bits, `prefixLong` at 64. `suffix` runs from the end,
// `difference` undoes `prefix` (it runs from the end so that a[i - 1] is still the old value), `prefixExclusive` keeps the
// running total in a local and stores the total *before* the element, and `prefixInto` fills a second array of another type
// (an int sum widened to long, no wrap). `prefixRows` runs the sum along each row of an `int[][]`. Nothing throws on arrays of
// any length: the loops start at 1 or stop before the end; `prefixInto` throws on a shorter `dst`.
public final class ArrPrefixSum {
    static void prefix(int[] a) { for (int i = 1; i < a.length; i++) { a[i] += a[i - 1]; } }
    static void prefixLong(long[] a) { for (int i = 1; i < a.length; i++) { a[i] += a[i - 1]; } }
    static void prefixBytes(byte[] a) { for (int i = 1; i < a.length; i++) { a[i] += a[i - 1]; } }
    static void prefixShorts(short[] a) { for (int i = 1; i < a.length; i++) { a[i] += a[i - 1]; } }
    static void prefixChars(char[] a) { for (int i = 1; i < a.length; i++) { a[i] += a[i - 1]; } }
    static void suffix(int[] a) { for (int i = a.length - 2; i >= 0; i--) { a[i] += a[i + 1]; } }
    static void difference(int[] a) { for (int i = a.length - 1; i > 0; i--) { a[i] -= a[i - 1]; } }
    static int prefixExclusive(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { int t = a[i]; a[i] = s; s += t; }
        return s;
    }
    static void prefixInto(int[] src, long[] dst) {
        long s = 0;
        for (int i = 0; i < src.length; i++) { s += src[i]; dst[i] = s; }
    }
    static void prefixRows(int[][] m) {
        for (int r = 0; r < m.length; r++) {
            for (int c = 1; c < m[r].length; c++) { m[r][c] += m[r][c - 1]; }
        }
    }
}
