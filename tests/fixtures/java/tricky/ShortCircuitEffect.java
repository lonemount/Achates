// achates-fixture
// source: tricky-source
// feature: ShortCircuitEffect
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:short-circuit-and, tricky:short-circuit-or, tricky:short-circuit-effect, pitfall:bounds-checks

package tricky;

// The right operand of `&&` and `||` runs only when the left one has not decided the result (JLS 15.23, 15.24), so an array
// write in it happens on one side of the test only, and a division or an index in it that would throw is skipped on the other.
// The array parameter is compared after the call, so a write that should not have happened shows (`andWrite`, `orWrite`,
// `nested`). `guardedDivide` and the index guards never throw; `unguarded` throws ArithmeticException only for x > 0 and
// d == 0; `wrongOrder` tests the index after it is used and throws ArrayIndexOutOfBoundsException for a bad one. The array
// parameters may be empty: a write the test lets through then throws too.
public final class ShortCircuitEffect {
    static int andWrite(int[] a, int x) { boolean r = x > 0 && (a[0] = x) > 5; return r ? 1 : 0; }
    static boolean orWrite(int[] a, int x) { return x > 0 || (a[0] = -x) < 0; }
    static boolean nested(int[] a, int x, int y) { return (x > 0 && (a[0] = 1) > 0) || (y > 0 && (a[1] = 2) > 0); }
    static int notAnd(int[] a, int x) { return !(x > 0 && (a[0] = x) > 0) ? 1 : 0; }
    static int branchOnWrite(int[] a, int x) { if (x != 0 && (a[0] += x) > 10) { return 1; } return 0; }
    static boolean guardedDivide(int x, int d) { return d != 0 && x / d > 2; }
    static boolean guardedRem(int x, int d) { return d == 0 || x % d == 0; }
    static boolean unguarded(int x, int d) { return x > 0 && x / d > 2; }
    static boolean inRangePositive(int[] a, int i) { return i >= 0 && i < a.length && a[i] > 0; }
    static boolean outOfRangeOrZero(int[] a, int i) { return i < 0 || i >= a.length || a[i] == 0; }
    static boolean wrongOrder(int[] a, int i) { return a[i] > 0 && i >= 0; }
    static int ternaryWrite(int[] a, boolean c) { return c ? (a[0] = 1) : (a[1] = 2); }
    static boolean writeBool(boolean[] b, int i, int x) { b[i] = x > 0 && x < 10; return b[i]; }
    static int countWhile(int[] a, int n) { int i = 0; while (i < n && a[i] != 0) { i++; } return i; }
}
