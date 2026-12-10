// achates-fixture
// source: jvm-spec
// feature: ArrByte
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:byte-array-load, pitfall:signed-bytes
// method: fresh
// bound: n in -3..40
// method: load
// method: loadUnsigned
// method: store
// method: storeConst
// method: roundTrip
// method: addTo
// method: sum
// method: sumUnsigned
// method: packSigned
// method: packUnsigned

package spec;

// newarray byte, baload, bastore. baload sign-extends: a byte 0xFF reads as -1 (`load`), and `& 0xFF` is what makes it 255
// (`loadUnsigned`). bastore keeps the low 8 bits (`roundTrip`: 300 comes back as 44; `storeConst`: 200 is stored as -56).
// `packSigned` is the usual mistake of building an int from bytes without the mask: a negative byte smears ones over the
// bytes above it.
public final class ArrByte {
    static byte[] fresh(int n, int v) {
        byte[] a = new byte[n];
        for (int i = 0; i < n; i++) { a[i] = (byte) (v + i); }
        return a;
    }
    static int load(byte[] a, int i) { return a[i]; }
    static int loadUnsigned(byte[] a, int i) { return a[i] & 0xFF; }
    static void store(byte[] a, int i, int v) { a[i] = (byte) v; }
    static void storeConst(byte[] a, int i) { a[i] = (byte) 200; }
    static int roundTrip(byte[] a, int i, int v) { a[i] = (byte) v; return a[i]; }
    static void addTo(byte[] a, int i, int x) { a[i] += x; }
    static int sum(byte[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int sumUnsigned(byte[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i] & 0xFF; }
        return s;
    }
    static int packSigned(byte[] a) { return (a[0] << 24) | (a[1] << 16) | (a[2] << 8) | a[3]; }
    static int packUnsigned(byte[] a) { return ((a[0] & 0xFF) << 24) | ((a[1] & 0xFF) << 16) | ((a[2] & 0xFF) << 8) | (a[3] & 0xFF); }
}
