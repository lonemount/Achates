// achates-fixture
// source: pitfall
// feature: PitBooleanArray
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:boolean-array
// method: primesUpTo
// bound: n in -3..120
// method: same
// method: markPositive
// method: orIn
// method: asInt
// method: countTrue
// method: toBits
// method: negateAll
// method: storeThenLoad
// method: storeFalseThenLoad
// method: fromComparison

package pitfall;

// Pitfall: a boolean[] is a byte array that holds 0 and 1 (JVMS 6.5: baload and bastore serve byte[] and boolean[] alike, and
// bastore into a boolean[] keeps only bit 0). The compiler stores a comparison or a constant as 0 or 1, and a test of an element
// is a branch on the byte. These methods use that: a sieve with a local `boolean[]` (`primesUpTo`: the array size is n + 1, so n of
// -1 gives an empty array and n of -2 or less a NegativeArraySizeException), a store of a comparison, `|=` and `!` on elements,
// and the element as the int 0 or 1.
public final class PitBooleanArray {
    static int primesUpTo(int n) {
        boolean[] composite = new boolean[n + 1];
        int count = 0;
        for (int i = 2; i <= n; i++) {
            if (!composite[i]) {
                count++;
                for (int j = i * 2; j <= n; j += i) { composite[j] = true; }
            }
        }
        return count;
    }
    static boolean same(boolean[] a, int i, int j) { return a[i] == a[j]; }
    static void markPositive(boolean[] a, int[] x, int i) { a[i] = x[i] > 0; }
    static void orIn(boolean[] a, int i, int x) { a[i] |= x > 0; }
    static int asInt(boolean[] a, int i) { return a[i] ? 1 : 0; }
    static int countTrue(boolean[] a) {
        int n = 0;
        for (int i = 0; i < a.length; i++) { n += a[i] ? 1 : 0; }
        return n;
    }
    static int toBits(boolean[] a) {
        int bits = 0;
        for (int i = 0; i < a.length && i < 32; i++) { bits |= (a[i] ? 1 : 0) << i; }
        return bits;
    }
    static void negateAll(boolean[] a) {
        for (int i = 0; i < a.length; i++) { a[i] = !a[i]; }
    }
    static boolean storeThenLoad(boolean[] a, int i) { a[i] = true; return a[i]; }
    static boolean storeFalseThenLoad(boolean[] a, int i) { a[i] = false; return a[i]; }
    static int fromComparison(boolean[] a, int i, int x, int y) { a[i] = x < y; return a[i] ? 1 : 0; }
}
