// achates-fixture
// source: pitfall
// feature: PitBoundsEmpty
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks
// method: emptyLocal
// method: emptyLength
// method: first
// method: sum
// method: minOf
// method: fillAndEnds
// bound: n in -3..30
// method: emptyBytes
// method: clear
// method: atAny
// method: storeAny

package pitfall;

// Pitfall: an empty array has no valid index, and every loop over `a.length` runs zero times. `emptyLocal(i)` indexes a local
// `new int[0]` and throws for every i; `first`, `atAny` and `storeAny` throw when the array parameter is empty (the differential
// run builds arrays of length 0). `sum` of an empty array is 0 and `minOf` of one is Integer.MAX_VALUE: the loop never
// reads. `fillAndEnds(n)` makes an array of n elements: n = 0 is the empty one, and n < 0 throws NegativeArraySizeException.
public final class PitBoundsEmpty {
    static int emptyLocal(int i) { int[] a = new int[0]; return a[i]; }
    static int emptyLength() { return new int[0].length; }
    static int first(int[] a) { return a[0]; }
    static int sum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int minOf(int[] a) {
        int m = Integer.MAX_VALUE;
        for (int i = 0; i < a.length; i++) { if (a[i] < m) { m = a[i]; } }
        return m;
    }
    static int fillAndEnds(int n) {
        int[] a = new int[n];
        for (int i = 0; i < n; i++) { a[i] = i + 1; }
        return a.length == 0 ? 0 : a[0] + a[n - 1];
    }
    static int emptyBytes(int i) { return new byte[0].length + i; }
    static void clear(int[] a) {
        for (int i = 0; i < a.length; i++) { a[i] = 0; }
    }
    static int atAny(int[] a, int i) { return a[i]; }
    static void storeAny(int[] a, int i) { a[i] = 7; }
}
