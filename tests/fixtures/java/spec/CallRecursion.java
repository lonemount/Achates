// achates-fixture
// source: jvm-spec
// feature: CallRecursion
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct
// method: gcd(II)I
// method: gcdLong(JJ)J
// method: sumTo(I)I
// bound: n in -5..1000
// method: pow(JI)J
// bound: e in -3..70

package spec;

// Direct recursion with a base case. `gcd` and `gcdLong` end for every input (the remainder shrinks the second argument; their
// depth is at most about 92), so they have no bound. `sumTo` is as deep as `n`, and `pow` as `e` (the product wraps for
// `e` past 63 with most bases), so each part bounds the depth; below 1 each returns at once.
public final class CallRecursion {
    static int gcd(int a, int b) {
        if (b == 0) return a;
        return gcd(b, a % b);
    }
    static long gcdLong(long a, long b) {
        if (b == 0L) return a;
        return gcdLong(b, a % b);
    }
    static int sumTo(int n) {
        if (n <= 0) return 0;
        return n + sumTo(n - 1);
    }
    static long pow(long b, int e) {
        if (e <= 0) return 1L;
        return b * pow(b, e - 1);
    }
}
