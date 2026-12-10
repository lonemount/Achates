// achates-fixture
// source: tricky-source
// feature: ForMultiVar
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:for-multi-var
// method: converge
// bound: n in -4..2000
// method: convergeConst
// method: mixedSteps
// method: longSecond
// bound: n in -4..2000

package tricky;

// A `for` with two loop variables: two declarations in the initializer and two expressions in the update. `converge` and
// `longSecond` run about `n / 2` and `n` times, so `n` is bounded.
public final class ForMultiVar {
    static int converge(int n) {
        int s = 0;
        for (int i = 0, j = n; i < j; i++, j--) {
            s += i * j;
        }
        return s;
    }
    static int convergeConst(int a) {
        int s = a;
        for (int i = 0, j = 10; i < j; i += 2, j--) {
            s = s * 3 + i - j;
        }
        return s;
    }
    static int mixedSteps(int a) {
        int s = 0;
        for (int i = 0, k = a; i < 10; i++, k += 3) {
            s ^= k;
        }
        return s;
    }
    static long longSecond(int n) {
        long acc = 0;
        for (int i = 0, j = n; i < n; i++, j--) {
            acc += (long) i * j;
        }
        return acc;
    }
}
