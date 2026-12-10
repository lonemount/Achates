// achates-fixture
// source: tricky-source
// feature: AlgoLoopCalls
// compilers: javac, ecj
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-loop-calls, rule:params-borrowed
// method: sumSquares([I)I
// method: gcdAll([I)I
// method: popTotal([J)I
// method: iterate(II)I
// bound: n in -3..500
// method: argMax([I)I
// method: sq(I)I
// method: gcd(II)I
// method: pop(J)I
// method: step(I)I
// method: better(II)Z

package tricky;

// Theorem targets for a method that calls another method of the same class in a loop (M8-F1). A proof of the caller uses the
// callee's own theorem as a lemma, or unfolds it. `sumSquares` adds `sq(a[i])` (wrapping), `gcdAll` folds `gcd` over an array
// starting from 0 (a result of 0 for an empty array or all zeros; the sign follows `gcd` as in AlgoGcdEdge), `popTotal` adds
// `pop` of each `long`, `iterate` applies the linear-congruential `step` `n` times (none for `n <= 0`), and `argMax` returns the
// index of the first largest element by `better`, -1 for an empty array. Every method, helpers included, is a judged entry; the
// callees are leaves.
public final class AlgoLoopCalls {
    static int sq(int x) {
        return x * x;
    }
    static int gcd(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }
    static int pop(long x) {
        int c = 0;
        while (x != 0) {
            x &= x - 1;
            c++;
        }
        return c;
    }
    static int step(int x) {
        return x * 1103515245 + 12345;
    }
    static boolean better(int x, int y) {
        return x > y;
    }
    static int sumSquares(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) {
            s += sq(a[i]);
        }
        return s;
    }
    static int gcdAll(int[] a) {
        int g = 0;
        for (int i = 0; i < a.length; i++) {
            g = gcd(g, a[i]);
        }
        return g;
    }
    static int popTotal(long[] a) {
        int c = 0;
        for (int i = 0; i < a.length; i++) {
            c += pop(a[i]);
        }
        return c;
    }
    static int iterate(int x, int n) {
        for (int i = 0; i < n; i++) {
            x = step(x);
        }
        return x;
    }
    static int argMax(int[] a) {
        int best = -1;
        for (int i = 0; i < a.length; i++) {
            if (best < 0 || better(a[i], a[best])) {
                best = i;
            }
        }
        return best;
    }
}
