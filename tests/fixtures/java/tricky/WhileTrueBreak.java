// achates-fixture
// source: tricky-source
// feature: WhileTrueBreak
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:while-true-break
// method: firstPow2Above
// method: countDown
// bound: n in 0..3000
// method: bitLength
// method: gcdBreak
// method: sqrtFloor
// bound: x in 0..100000

package tricky;

// `while (true)` has no test in the bytecode, only a `goto` back; the loop is left by `break`. Each method terminates for
// every input, except that `countDown` and `sqrtFloor` take their iteration count from a parameter and are bounded.
public final class WhileTrueBreak {
    static int firstPow2Above(int n) {
        int p = 1;
        while (true) {
            if (p > n) break;
            p <<= 1;
            if (p <= 0) break;
        }
        return p;
    }
    static int countDown(int n) {
        int c = 0;
        while (true) {
            if (n <= 0) break;
            n -= 3;
            c++;
        }
        return c;
    }
    static int bitLength(int x) {
        int n = 0;
        while (true) {
            if (x == 0) break;
            x >>>= 1;
            n++;
        }
        return n;
    }
    static long gcdBreak(long a, long b) {
        while (true) {
            if (b == 0) break;
            long t = a % b;
            a = b;
            b = t;
        }
        return a;
    }
    static int sqrtFloor(int x) {
        int i = 0;
        while (true) {
            if ((i + 1) * (i + 1) > x) break;
            i++;
        }
        return i;
    }
}
