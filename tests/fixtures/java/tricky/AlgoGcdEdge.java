// achates-fixture
// source: tricky-source
// feature: AlgoGcdEdge
// compilers: javac, ecj
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-gcd-edge, tricky:recursion-direct, pitfall:remainder-sign@int, pitfall:remainder-sign@long, corner:min-div-minus-one@int

package tricky;

// Theorem targets for the greatest common divisor with zero and negative arguments, iterative and recursive (M8-F1). Euclid's
// loop uses `%`, which keeps the dividend's sign, so the result has the sign of the last nonzero remainder, not always a positive
// number: `gcdIter(-12, 18)` is 6 and `gcdIter(12, -18)` is -6, and `gcdIter(0, 0)` is 0. `gcdAbs` takes the absolute value at
// the end and is still negative for `MIN_VALUE` (`gcdAbs(MIN_VALUE, 0)`). `gcdRec`, `gcdRecLong` are the recursive forms
// (`gcdRec(a, b)` is `b == 0 ? a : gcdRec(b, a % b)`; the recursion is at most about 46 deep for ints and 92 for longs). `MIN_VALUE`
// against -1 is a case of its own: `MIN_VALUE % -1` is 0, no exception. A proof states that the result divides both arguments
// and is the greatest such in absolute value, or only that `gcdIter a b = gcdIter b (a % b)`.
public final class AlgoGcdEdge {
    static int gcdIter(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }
    static long gcdIterLong(long a, long b) {
        while (b != 0) {
            long t = a % b;
            a = b;
            b = t;
        }
        return a;
    }
    static int gcdAbs(int a, int b) {
        return Math.abs(gcdIter(a, b));
    }
    static int gcdRec(int a, int b) {
        if (b == 0) {
            return a;
        }
        return gcdRec(b, a % b);
    }
    static long gcdRecLong(long a, long b) {
        if (b == 0) {
            return a;
        }
        return gcdRecLong(b, a % b);
    }
    static int gcdSame(int a, int b) {
        return gcdIter(a, b) == gcdRec(a, b) ? 1 : 0;
    }
}
