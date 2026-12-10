// achates-fixture
// source: jvm-spec
// feature: ArrShort
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes
// method: fresh
// bound: n in -3..40
// method: load
// method: loadUnsigned
// method: store
// method: storeConst
// method: roundTrip
// method: addTo
// method: sum

package spec;

// newarray short, saload, sastore. saload sign-extends from 16 bits (0xFFFF reads as -1, `& 0xFFFF` makes it 65535); sastore
// keeps the low 16 bits (`roundTrip`: 70000 comes back as 4464; `storeConst`: 40000 is stored as -25536).
public final class ArrShort {
    static short[] fresh(int n, int v) {
        short[] a = new short[n];
        for (int i = 0; i < n; i++) { a[i] = (short) (v + i); }
        return a;
    }
    static int load(short[] a, int i) { return a[i]; }
    static int loadUnsigned(short[] a, int i) { return a[i] & 0xFFFF; }
    static void store(short[] a, int i, int v) { a[i] = (short) v; }
    static void storeConst(short[] a, int i) { a[i] = (short) 40000; }
    static int roundTrip(short[] a, int i, int v) { a[i] = (short) v; return a[i]; }
    static void addTo(short[] a, int i, int x) { a[i] += x; }
    static int sum(short[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
}
