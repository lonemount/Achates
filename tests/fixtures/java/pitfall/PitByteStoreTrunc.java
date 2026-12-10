// achates-fixture
// source: pitfall
// feature: PitByteStoreTrunc
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast, pitfall:signed-bytes

package pitfall;

// Pitfall: what a byte[] holds is the low 8 bits of what was stored. The compiler's `(byte)` is an i2b before the bastore, so
// `a[i] = (byte) 300` leaves 44, and reading it back (`roundTrip300`) gives 44, not 300. A constant that fits the byte
// (`a[i] = 100`, `a[i] = -128`) is stored as it is, with no i2b. `fillWrap` stores a value that grows by 100 per slot, so the
// stored bytes wrap and their sum (`sumAfterFill`) is the sum of the wrapped signed values.
public final class PitByteStoreTrunc {
    static void storeInt(byte[] a, int i, int v) { a[i] = (byte) v; }
    static void store300(byte[] a, int i) { a[i] = (byte) 300; }
    static int roundTrip300(byte[] a, int i) { a[i] = (byte) 300; return a[i]; }
    static int storeAndLoad(byte[] a, int i, int v) { a[i] = (byte) v; return a[i]; }
    static void storeHigh(byte[] a, int i, int v) { a[i] = (byte) (v >> 8); }
    static void storeLong(byte[] a, int i, long v) { a[i] = (byte) v; }
    static void storeLiteral(byte[] a, int i) { a[i] = 100; }
    static void storeLiteralNeg(byte[] a, int i) { a[i] = -128; }
    static void fillWrap(byte[] a, int v) {
        for (int i = 0; i < a.length; i++) { a[i] = (byte) (v + i * 100); }
    }
    static int sumAfterFill(byte[] a, int v) {
        for (int i = 0; i < a.length; i++) { a[i] = (byte) (v + i * 100); }
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
}
