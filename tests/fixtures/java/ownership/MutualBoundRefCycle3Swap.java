// achates-fixture
// source: ownership-rule
// feature: MutualBoundRefCycle3Swap
// compilers: javac, ecj
// milestone: M12
// covers: rule:fixpoint-block
// method: entry([I[II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40

package ownership;

// A cycle of three methods, each carrying two array references that it hands on in the other order, each writing a cell of one and reading another; `entry` is outside the cycle.
public final class MutualBoundRefCycle3Swap {
    static int f(int[] a, int[] b, int n) {
        if (n <= 0) return a[0] + b[0];
        a[0] = a[0] + b[1];
        return g(b, a, n - 1);
    }
    static int g(int[] a, int[] b, int n) {
        if (n <= 0) return a[1];
        b[1] = b[1] ^ a[0];
        return h(a, b, n - 1);
    }
    static int h(int[] a, int[] b, int n) {
        if (n <= 0) return b[2];
        a[2] = a[2] + n;
        return f(b, a, n - 1);
    }
    static int entry(int[] a, int[] b, int n) {
        return f(a, b, n);
    }
}
