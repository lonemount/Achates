// achates-fixture
// source: promoted:review-M2-T3b
// feature: Jp1Pkg
// milestone: M2
// compilers: javac
// verdict: ACCEPT
// evidence: diff+monitor
// method: f(II)I
// bound: n in -6..6, x in -6..6
// method: g(I)I
// bound: x in -6..6
package jp1;

/** A class in a package named jp1, with join points: a local join named jp1 would hide jp1.Jp1Pkg.* in a cycle. */
public class Jp1Pkg {
    static int f(int n, int x) {
        for (int i = 0; i < n; i++) {
            if (x > 2) x = x - 1; else x = x + 3;
            if (x % 5 == 0) x = g(x);
        }
        return x;
    }

    static int g(int x) {
        if (x > 20) return f(1, x - 7);
        return x + 1;
    }
}
