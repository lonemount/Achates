// achates-fixture
// source: tricky-source
// feature: RecursionGcd
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct
// method: gcd(II)I
// method: gcdLong(JJ)J
// method: gcdAbs(II)I
// method: lcm(II)I
// bound: a in -2000..2000, b in -2000..2000

package tricky;

// gcd by recursion. `gcd` ends for every input, MIN included (`MIN % -1` is 0 and does not throw), so it has no bound; its result
// is negative when the last nonzero remainder is. `gcdAbs` negates a negative argument by hand first (`-MIN` is MIN, and that
// case ends too). `lcm` calls `gcd` from a method that does not recurse, and bounds its inputs so that `a / g * b` stays small.
public final class RecursionGcd {
    static int gcd(int a, int b) {
        if (b == 0) return a;
        return gcd(b, a % b);
    }
    static long gcdLong(long a, long b) {
        if (b == 0L) return a;
        return gcdLong(b, a % b);
    }
    static int gcdAbs(int a, int b) {
        if (a < 0) a = -a;
        if (b < 0) b = -b;
        return gcd(a, b);
    }
    static int lcm(int a, int b) {
        int g = gcd(a, b);
        if (g == 0) return 0;
        return a / g * b;
    }
}
