// achates-fixture
// source: jvm-spec
// feature: ArrInt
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

package spec;

// newarray int, iaload, iastore. A new array is zero-filled (`zeroInit` ORs every element: 0, then adds the length); a
// negative size and an index outside 0..length-1 throw (the exception class is all that is compared). Reads and writes go
// through the parameter's array in place.
public final class ArrInt {
    static int zeroInit(int n) {
        int[] a = new int[n];
        int s = 0;
        for (int i = 0; i < a.length; i++) { s |= a[i]; }
        return s + a.length;
    }
    static int[] fill(int n, int v) {
        int[] a = new int[n];
        for (int i = 0; i < n; i++) { a[i] = v + i; }
        return a;
    }
    static int load(int[] a, int i) { return a[i]; }
    static void store(int[] a, int i, int v) { a[i] = v; }
    static int storeLoad(int[] a, int i, int v) { a[i] = v; return a[i]; }
    static int sum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static void swap(int[] a, int i, int j) { int t = a[i]; a[i] = a[j]; a[j] = t; }
}
