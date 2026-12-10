// achates-fixture
// source: tricky-source
// feature: AlgoGcdIter
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-gcd@int, tricky:algo-gcd@long
// method: gcdEuclid
// method: gcdEuclidLong
// method: gcdSubtract
// bound: a in 1..2000, b in 1..2000
// method: gcdBinary
// bound: a in 0..100000, b in 0..100000
// method: lcmSmall
// bound: a in 1..2000, b in 1..2000

package tricky;

// Iterative gcd. Euclid with `%` ends for every input, MIN included (`MIN % -1` is 0, it does not throw); the subtraction
// form takes up to `max(a, b)` turns, so its parameters are bounded to positive values; the binary form shifts out common
// factors of 2 first and ends for non-negative inputs. `lcmSmall` calls `gcdEuclid`, a static call (`invokestatic`).
public final class AlgoGcdIter {
    static int gcdEuclid(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }
    static long gcdEuclidLong(long a, long b) {
        while (b != 0) {
            long t = a % b;
            a = b;
            b = t;
        }
        return a;
    }
    static int gcdSubtract(int a, int b) {
        while (a != b) {
            if (a > b) a -= b;
            else b -= a;
        }
        return a;
    }
    static int gcdBinary(int a, int b) {
        if (a == 0) return b;
        if (b == 0) return a;
        int shift = 0;
        while (((a | b) & 1) == 0) {
            a >>= 1;
            b >>= 1;
            shift++;
        }
        while ((a & 1) == 0) a >>= 1;
        do {
            while ((b & 1) == 0) b >>= 1;
            if (a > b) {
                int t = a;
                a = b;
                b = t;
            }
            b -= a;
        } while (b != 0);
        return a << shift;
    }
    static int lcmSmall(int a, int b) { return a / gcdEuclid(a, b) * b; }
}
