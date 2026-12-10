// achates-fixture
// source: pitfall
// feature: PitBoundsLastValid
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks

package pitfall;

// Pitfall: length - 1 is the last valid index, and the only one that is wrong only for an empty array: `last` and `setLast`
// work for every length from 1 and throw for 0. `lastOr` tests the length first and never throws. `firstPlusLast` reads index 0
// and then length - 1, so an empty array throws at the first read. `sumFromEnd` visits `a.length - 1 - i`, the whole range
// and nothing outside it. `a[a.length - 1]++` is a load, an add and a store at one index, tested twice.
public final class PitBoundsLastValid {
    static int last(int[] a) { return a[a.length - 1]; }
    static long lastLong(long[] a) { return a[a.length - 1]; }
    static void setLast(int[] a, int v) { a[a.length - 1] = v; }
    static void setLastByte(byte[] a, int v) { a[a.length - 1] = (byte) v; }
    static void incLast(int[] a) { a[a.length - 1]++; }
    static void copyFirstToLast(int[] a) { a[a.length - 1] = a[0]; }
    static int lastOr(int[] a, int d) { return a.length == 0 ? d : a[a.length - 1]; }
    static int sumFromEnd(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[a.length - 1 - i]; }
        return s;
    }
    static int firstPlusLast(int[] a) { return a[0] + a[a.length - 1]; }
    static int guardedLast(int[] a, int i) { return i == a.length - 1 ? a[i] : -1; }
}
