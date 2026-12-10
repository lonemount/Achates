// achates-fixture
// source: jvm-spec
// feature: NamesDivTemp
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// The temporary of a division is `q<n>` for a quotient and `r<n>` for a remainder, with the smallest `n >= 1` that no variable
// of the method has (`docs/naming.md`, "Names", "Variables"). Parameters and locals called `q1`, `q2`, `r1`, `r2` (and `q3`
// that a later local takes) are what a naive numbering would meet. A `q1` that is a variable of the program, written after the
// division, still counts: the check is over the whole method.
public final class NamesDivTemp {
    static int quotQ1(int q1, int r1) { return q1 / r1; }
    static int remR1(int r1, int a) { return a % r1; }
    static int twoDivs(int q1, int q2, int a, int b) { return a / b + q2 / q1; }
    static int mixed(int q1, int r1, int a, int b) { return (a / b) + (a % b) * q1 - r1; }
    static long longQ(long q1, long r1) { return q1 / r1 + q1 % r1; }
    static int localQ(int a, int b) {
        int q1 = a + 1;
        int r1 = b - 1;
        return (q1 / r1) + (a / b);
    }
    static int laterLocal(int a, int b) {
        int r = a / b;
        int q1 = a - b;
        int q2 = q1 * 2;
        return r + q2;
    }
    static int skipsTaken(int q1, int q2, int q3, int a, int b) { return a / b - q1 - q2 - q3; }
    static int sameTwice(int a, int b) { return a / b + a / b; }
    static int nested(int a, int b, int c) { return (a / b) / c; }
    static int remNested(int a, int b, int c) { return (a % b) % c + a / (b % c); }
}
