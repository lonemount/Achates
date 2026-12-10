// achates-fixture
// source: pitfall
// feature: PitBoundsLongIndex
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks, pitfall:narrow-cast

package pitfall;

// Pitfall: an array index is an int. A long index must be cast, and `(int) i` keeps the low 32 bits: 2^32 acts as 0, 2^32 + 1
// as 1, and -2^32 as 0, so a huge long can name a valid element, and Long.MAX_VALUE is -1 (it throws). `atHighHalf` uses
// the high half, `atComposed` builds the long from two ints and so reads element `lo`, whatever `hi` is. `guarded` compares the
// long with the length first (a negative long passes the test and still throws at the index).
public final class PitBoundsLongIndex {
    static int at(int[] a, long i) { return a[(int) i]; }
    static void store(int[] a, long i, int v) { a[(int) i] = v; }
    static int atMasked(int[] a, long i) { return a[(int) (i & 0x7fffffffL)]; }
    static int atHighHalf(int[] a, long i) { return a[(int) (i >>> 32)]; }
    static int atComposed(int[] a, int hi, int lo) {
        long i = ((long) hi << 32) | (lo & 0xffffffffL);
        return a[(int) i];
    }
    static int guarded(int[] a, long i) { return i < a.length ? a[(int) i] : -1; }
    static int viaLength(int[] a) { long n = a.length; return a[(int) n - 1]; }
    static long longAt(long[] a, long i) { return a[(int) i]; }
    static int byteAt(byte[] a, long i) { return a[(int) i]; }
}
