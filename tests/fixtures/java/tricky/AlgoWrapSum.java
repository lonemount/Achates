// achates-fixture
// source: tricky-source
// feature: AlgoWrapSum
// compilers: javac, ecj
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-wrap-sum, pitfall:overflow@int, pitfall:overflow@long, rule:params-borrowed
// method: sum([I)I
// method: sumLong([J)J
// method: sumWiden([I)J
// method: product([I)I
// method: productLong([J)J
// method: sumSquares(I)I
// bound: n in -2..2000
// method: powInt(II)I
// bound: e in -2..70
// method: powLong(JI)J
// bound: e in -2..70

package tricky;

// Theorem targets for accumulations that wrap (M8-F1). `sum` and `product` fold an `int[]` with `+` and `*` modulo 2^32 (the empty
// array gives 0 and 1); `sumLong`, `productLong` do it modulo 2^64; `sumWiden` adds `int` elements into a `long` and so does not
// wrap for any array the model can hold. `sumSquares` adds `i * i` for `i < n` (the square wraps once `i` passes 46340), and
// `powInt`, `powLong` multiply by the base `e` times (a negative `e` runs no iteration). A proof states that the result equals the
// fold taken in the integers and reduced modulo the width, or, for `sumWiden`, that it equals the integer sum.
public final class AlgoWrapSum {
    static int sum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) {
            s += a[i];
        }
        return s;
    }
    static long sumLong(long[] a) {
        long s = 0;
        for (int i = 0; i < a.length; i++) {
            s += a[i];
        }
        return s;
    }
    static long sumWiden(int[] a) {
        long s = 0;
        for (int i = 0; i < a.length; i++) {
            s += a[i];
        }
        return s;
    }
    static int product(int[] a) {
        int p = 1;
        for (int i = 0; i < a.length; i++) {
            p *= a[i];
        }
        return p;
    }
    static long productLong(long[] a) {
        long p = 1;
        for (int i = 0; i < a.length; i++) {
            p *= a[i];
        }
        return p;
    }
    static int sumSquares(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += i * i;
        }
        return s;
    }
    static int powInt(int b, int e) {
        int r = 1;
        for (int i = 0; i < e; i++) {
            r *= b;
        }
        return r;
    }
    static long powLong(long b, int e) {
        long r = 1;
        for (int i = 0; i < e; i++) {
            r *= b;
        }
        return r;
    }
}
