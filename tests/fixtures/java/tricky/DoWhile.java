// achates-fixture
// source: tricky-source
// feature: DoWhile
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:do-while
// method: sumTo
// bound: n in -5..2000
// method: digitsCount
// method: halvings
// method: fixedCount
// method: lastDigitSum

package tricky;

// A do-while runs its body at least once, whatever the condition says at the start: `sumTo(-5)` still adds 0, and
// `digitsCount(0)` is 1. The test sits at the bottom, so the bytecode has a backward conditional jump and no goto.
// `sumTo` counts to `n`, so `n` is bounded: with `n` = MAX the test `i <= n` never fails.
public final class DoWhile {
    static int sumTo(int n) {
        int s = 0;
        int i = 0;
        do {
            s += i;
            i++;
        } while (i <= n);
        return s;
    }
    static int digitsCount(int x) {
        int c = 0;
        do {
            c++;
            x /= 10;
        } while (x != 0);
        return c;
    }
    static int halvings(long x) {
        int c = 0;
        do {
            x >>= 1;
            c++;
        } while (x > 0);
        return c;
    }
    static int fixedCount(int a) {
        int i = 0;
        int r = a;
        do {
            r = r * 31 + i;
            i++;
        } while (i < 5);
        return r;
    }
    static int lastDigitSum(int x) {
        int s = 0;
        do {
            s += x % 10;
            x /= 10;
        } while (x != 0);
        return s;
    }
}
