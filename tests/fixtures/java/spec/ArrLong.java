// achates-fixture
// source: jvm-spec
// feature: ArrLong
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: zeroInit
// bound: n in -3..40
// method: fill
// bound: n in -3..40
// method: load
// method: store
// method: storeLoad
// method: sum
// method: swap
// method: lowWord

package spec;

// newarray long, laload, lastore. An element is two words on the stack and one value in the model; a long index computation
// narrows to an int before the access (`lowWord`).
public final class ArrLong {
    static long zeroInit(int n) {
        long[] a = new long[n];
        long s = 0L;
        for (int i = 0; i < a.length; i++) { s |= a[i]; }
        return s + a.length;
    }
    static long[] fill(int n, long v) {
        long[] a = new long[n];
        for (int i = 0; i < n; i++) { a[i] = v + i; }
        return a;
    }
    static long load(long[] a, int i) { return a[i]; }
    static void store(long[] a, int i, long v) { a[i] = v; }
    static long storeLoad(long[] a, int i, long v) { a[i] = v; return a[i]; }
    static long sum(long[] a) {
        long s = 0L;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static void swap(long[] a, int i, int j) { long t = a[i]; a[i] = a[j]; a[j] = t; }
    static long lowWord(long[] a, long x) { return a[(int) x]; }
}
