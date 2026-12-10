// achates-fixture
// source: jvm-spec
// feature: TvRecursion
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-recursion, tricky:recursion
// method: sumTo
// bound: n in -5..200
// method: fact
// bound: n in -5..40
// method: factL
// bound: n in -5..40
// method: fib
// bound: n in -3..18
// method: gcd
// bound: a in -50..50, b in -50..50
// method: isEven
// bound: n in 0..200
// method: isOdd
// bound: n in 0..200
// method: throwsAtZero
// bound: n in 0..100
// method: sumArray
// method: ackLike
// bound: m in 0..2, n in 0..6
// method: collatz
// bound: n in 1..40, steps in 0..3

package spec;

// Translation validation (M12-F1): recursion, direct and mutual, each with a base case. A recursion without a base case on any input has no result
// to compare (the JVM overflows its stack, which the verdict assumes away: `no_stack_overflow`, docs/promise/assumptions.md), so every method here
// ends: a base case, or a throw as the base case. Depths are bounded by a `bound` entry.
public final class TvRecursion {
    static int sumTo(int n) { return n <= 0 ? 0 : n + sumTo(n - 1); }
    static int fact(int n) { return n <= 1 ? 1 : n * fact(n - 1); }
    static long factL(int n) { return n <= 1 ? 1L : n * factL(n - 1); }
    static int fib(int n) { return n < 2 ? n : fib(n - 1) + fib(n - 2); }
    static int gcd(int a, int b) { return b == 0 ? a : gcd(b, a % b); }
    static boolean isEven(int n) { return n == 0 ? true : isOdd(n - 1); }
    static boolean isOdd(int n) { return n == 0 ? false : isEven(n - 1); }
    static int throwsAtZero(int n) {
        if (n == 0) { throw new IllegalStateException(); }
        return throwsAtZero(n - 1) + 1;
    }
    static int depth(int[] a, int i) { return i >= a.length ? 0 : a[i] + depth(a, i + 1); }
    static int sumArray(int[] a) { return depth(a, 0); }
    static int ackLike(int m, int n) {
        if (m == 0) { return n + 1; }
        if (n == 0) { return ackLike(m - 1, 1); }
        return ackLike(m - 1, ackLike(m, n - 1));
    }
    static int collatz(int n, int steps) {
        if (n == 1 || steps > 100) { return steps; }
        return collatz((n & 1) == 0 ? n / 2 : 3 * n + 1, steps + 1);
    }
}
