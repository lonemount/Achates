// achates-fixture
// source: tricky-source
// feature: AlgoEarlyReturn
// compilers: javac, ecj
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-early-return, tricky:return-in-nested-loops, rule:params-borrowed
// method: firstNeg([I)I
// method: indexOfLong([JJ)I
// method: findPair([II)I
// method: guarded(II)I
// bound: n in -3..200

package tricky;

// Theorem targets for an early `return` from inside a loop and from a guard before it (M8-F1). `firstNeg` returns the index of
// the first negative element, `MIN_VALUE` for an empty array (the guard) and -1 for none; `indexOfLong` is the linear search over
// a `long[]`; `findPair` returns from inside the inner loop with `(i << 16) | j` for the first pair `i < j` summing to `t` (the sum
// wraps) and -1 for none, and -2 from the guard when `t` is `MIN_VALUE`; `guarded` has two guards, then a loop that returns the
// first `i` with `i * i > k`. A proof states that a returned index names the first match (every smaller index fails the test) and
// that -1 is returned only when no element passes.
public final class AlgoEarlyReturn {
    static int firstNeg(int[] a) {
        if (a.length == 0) {
            return Integer.MIN_VALUE;
        }
        for (int i = 0; i < a.length; i++) {
            if (a[i] < 0) {
                return i;
            }
        }
        return -1;
    }
    static int indexOfLong(long[] a, long x) {
        for (int i = 0; i < a.length; i++) {
            if (a[i] == x) {
                return i;
            }
        }
        return -1;
    }
    static int findPair(int[] a, int t) {
        if (t == Integer.MIN_VALUE) {
            return -2;
        }
        for (int i = 0; i < a.length; i++) {
            for (int j = i + 1; j < a.length; j++) {
                if (a[i] + a[j] == t) {
                    return (i << 16) | j;
                }
            }
        }
        return -1;
    }
    static int guarded(int n, int k) {
        if (n <= 0) {
            return 0;
        }
        if (k == 0) {
            return n;
        }
        for (int i = 0; i < n; i++) {
            if (i * i > k) {
                return i;
            }
        }
        return -n;
    }
}
