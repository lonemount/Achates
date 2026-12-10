// achates-fixture
// source: tricky-source
// feature: RecursionFibBounded
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded
// method: fib(I)I
// bound: n in -2..18
// method: fibFuel(II)I
// bound: n in -2..20, fuel in -2..12
// method: fibAcc(IJJ)J
// bound: n in -2..120
// method: fibLong(I)J
// bound: n in -2..120

package tricky;

// Fibonacci three ways. `fib` is the tree recursion (about 2^n calls, so `n` stops at 18). `fibFuel` carries a depth counter
// that ends the recursion when it is used up, and returns -1 for the branch that ran out: the tree is at most `fuel` deep, so
// its cost depends on `fuel` and not on `n`. `fibAcc` recurses once per step with two accumulators, `n` calls deep; its long sum
// wraps past fib(92), and `fibLong` starts it.
public final class RecursionFibBounded {
    static int fib(int n) {
        if (n < 2) return n < 0 ? 0 : n;
        return fib(n - 1) + fib(n - 2);
    }
    static int fibFuel(int n, int fuel) {
        if (fuel <= 0) return -1;
        if (n < 2) return n < 0 ? 0 : n;
        return fibFuel(n - 1, fuel - 1) + fibFuel(n - 2, fuel - 1);
    }
    static long fibAcc(int n, long a, long b) {
        if (n <= 0) return a;
        return fibAcc(n - 1, b, a + b);
    }
    static long fibLong(int n) { return fibAcc(n, 0L, 1L); }
}
