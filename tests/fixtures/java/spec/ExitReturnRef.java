// achates-fixture
// source: jvm-spec
// feature: ExitReturnRef
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: fresh
// bound: n in -3..40
// method: copy
// method: single
// method: bytesOf
// bound: n in -3..40
// method: grid
// bound: n in -2..6, m in -2..6
// method: earlyFresh
// bound: n in -3..40
// method: zeros
// method: reverseCopy

package spec;

// areturn of an array. The only array a method may return is one that it allocated and that no parameter's tree holds: a new
// array of any element type, a copy of a parameter's elements (a fresh array filled from the parameter), a new int[][]. Two
// returns of different allocations (`earlyFresh`) are fine: each is returned on its own path. The result shares nothing
// with an argument, so writing to it later changes no argument.
public final class ExitReturnRef {
    static int[] fresh(int n) { return new int[n]; }
    static int[] copy(int[] a) {
        int[] c = new int[a.length];
        for (int i = 0; i < a.length; i++) { c[i] = a[i]; }
        return c;
    }
    static int[] single(int x) { int[] r = new int[1]; r[0] = x; return r; }
    static byte[] bytesOf(int n) {
        byte[] r = new byte[n];
        for (int i = 0; i < n; i++) { r[i] = (byte) i; }
        return r;
    }
    static int[][] grid(int n, int m) { return new int[n][m]; }
    static int[] earlyFresh(int n) {
        if (n < 0) { return new int[0]; }
        int[] a = new int[n];
        for (int i = 0; i < n; i++) { a[i] = i * i; }
        return a;
    }
    static int[] zeros() { return new int[3]; }
    static int[] reverseCopy(int[] a) {
        int[] c = new int[a.length];
        for (int i = 0; i < a.length; i++) { c[a.length - 1 - i] = a[i]; }
        return c;
    }
}
