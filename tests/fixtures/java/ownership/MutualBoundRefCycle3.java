// achates-fixture
// source: ownership-rule
// feature: MutualBoundRefCycle3
// compilers: javac, ecj
// milestone: M12
// covers: rule:fixpoint-block
// method: entry([II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40

package ownership;

// A cycle of three methods, each carrying one array reference and writing a cell of it; `entry` is outside the cycle.
public final class MutualBoundRefCycle3 {
    static int f(int[] a, int n) {
        if (n <= 0) return a[0];
        a[0] = a[0] + n;
        return g(a, n - 1);
    }
    static int g(int[] a, int n) {
        if (n <= 0) return a[1];
        a[1] = a[1] ^ n;
        return h(a, n - 1);
    }
    static int h(int[] a, int n) {
        if (n <= 0) return a[2];
        a[2] = a[2] + 2 * n;
        return f(a, n - 1);
    }
    static int entry(int[] a, int n) {
        return f(a, n);
    }
}
