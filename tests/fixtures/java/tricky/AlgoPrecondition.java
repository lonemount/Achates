// achates-fixture
// source: tricky-source
// feature: AlgoPrecondition
// compilers: javac, ecj
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-precondition, pitfall:bounds-checks, corner:divide-by-zero@int, corner:negative-array-size, rule:fresh-allocations, rule:params-borrowed
// method: at([II)I
// method: lastOf([J)J
// method: ratio(II)I
// method: mean([I)I
// method: filled(II)[I
// bound: n in -5..300
// method: zeros(I)[J
// bound: n in -5..300
// method: window([III)I
// method: dotPrefix([I[I)I
// method: sliceSum([III)I

package tricky;

// Theorem targets for a method whose exception is reachable only outside a stated precondition (M8-F1). Each method ends
// normally exactly when its precondition holds, and otherwise throws the exception named here, which the model must match:
//  - `at(a, i)`: ArrayIndexOutOfBoundsException unless `0 <= i < a.length`;
//  - `lastOf(a)`: ArrayIndexOutOfBoundsException (index -1) unless `a.length > 0`;
//  - `ratio(a, b)`: ArithmeticException unless `b != 0` (`MIN_VALUE / -1` is fine);
//  - `mean(a)`: ArithmeticException unless `a.length > 0`;
//  - `filled(n, v)`, `zeros(n)`: NegativeArraySizeException unless `n >= 0`; the result is a fresh array of length `n`;
//  - `window(a, off, len)` sums `a[off .. off + len)` one element at a time: a precondition on two arguments jointly,
//    `0 <= off && 0 <= len && off + len <= a.length` stated in the integers (the sum `off + len` itself does not wrap in the
//    statement, and `off = MAX_VALUE, len = 1` fails it); with `len < 0` the loop does not run and nothing is thrown, so the
//    precondition is sufficient, and for `len >= 0` it is necessary;
//  - `dotPrefix(a, b)` multiplies `a[i] * b[i]` for `i < a.length`: it throws unless `a.length <= b.length`, joint on the two
//    arrays' lengths (the arrays are distinct objects);
//  - `sliceSum(a, from, to)` sums `a[from .. to)`: unless `0 <= from <= to <= a.length` it throws or sums nothing, as `window`.
public final class AlgoPrecondition {
    static int at(int[] a, int i) {
        return a[i];
    }
    static long lastOf(long[] a) {
        return a[a.length - 1];
    }
    static int ratio(int a, int b) {
        return a / b;
    }
    static int mean(int[] a) {
        long s = 0;
        for (int i = 0; i < a.length; i++) {
            s += a[i];
        }
        return (int) (s / a.length);
    }
    static int[] filled(int n, int v) {
        int[] r = new int[n];
        for (int i = 0; i < n; i++) {
            r[i] = v;
        }
        return r;
    }
    static long[] zeros(int n) {
        return new long[n];
    }
    static int window(int[] a, int off, int len) {
        int s = 0;
        for (int i = 0; i < len; i++) {
            s += a[off + i];
        }
        return s;
    }
    static int dotPrefix(int[] a, int[] b) {
        int s = 0;
        for (int i = 0; i < a.length; i++) {
            s += a[i] * b[i];
        }
        return s;
    }
    static int sliceSum(int[] a, int from, int to) {
        int s = 0;
        for (int i = from; i < to; i++) {
            s += a[i];
        }
        return s;
    }
}
