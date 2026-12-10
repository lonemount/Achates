// achates-fixture
// source: ownership-rule
// feature: OwnArgsFreshAndParam
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:fresh-allocations
// method: freshAndParam
// method: useFresh
// method: freshBox

package ownership;

// A fresh array and a parameter in one call: the fresh array is a root of its own (`A(s)`), so no place that the callee writes
// through it is one that it reaches through the parameter (docs/ownership.md section 5.1 rule 3, section 11 example 15:
// `freshAndParam`). `useFresh` reads the fresh array back, and `freshBox` does the same for a fresh `Box` and a parameter `Box`.
public final class OwnArgsFreshAndParam {
    static void copy(int[] a, int[] b) { a[0] = b[0]; }

    static void copyX(Box a, Box b) { a.x = b.x; }

    static void freshAndParam(int[] a) { copy(new int[3], a); }

    static int useFresh(int[] a) {
        int[] t = new int[3];
        copy(t, a);
        return t[0];
    }

    static int freshBox(Box b) {
        Box t = new Box();
        copyX(t, b);
        return t.x;
    }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}
