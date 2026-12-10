// achates-fixture
// source: tricky-source
// feature: LoopZeroIter
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:loop-zero-iterations
// method: whileZero
// bound: n in -5..2000
// method: forZero
// bound: n in -5..2000
// method: neverTrue
// method: emptyRange
// bound: lo in -1000..1000, hi in -1000..1000
// method: zeroOrOne
// bound: n in -3..3
// method: assignInTest
// bound: a in -5..2000

package tricky;

// Loops whose body does not run for some or all inputs: the value after the loop is the value before it. `neverTrue`'s test
// is false for every `x`. A `while` and a `for` test first, so a false test skips the body; `zeroOrOne` runs a do-while after a
// guard that makes the zero case explicit.
public final class LoopZeroIter {
    static int whileZero(int n) {
        int s = 7;
        int i = 0;
        while (i < n) {
            s += i;
            i++;
        }
        return s;
    }
    static int forZero(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) s += 2;
        return s;
    }
    static int neverTrue(int x) {
        int s = 5;
        while (x != x) {
            s++;
        }
        return s;
    }
    static int emptyRange(int lo, int hi) {
        int s = 0;
        for (int i = lo; i < hi; i++) s += i;
        return s;
    }
    // The test stores into `x` and the body reads it: with the test at the bottom of the loop (ECJ writes `goto test` first),
    // the first store of the local comes after the first read in the code. A first `step` of 0 or less skips the body.
    static int step(int i) { return 10 - i * 3; }
    static int assignInTest(int a) {
        int s = 0;
        int x;
        int i = 0;
        while ((x = step(a + i)) > 0) {
            s += x;
            i++;
        }
        return s;
    }
    static int zeroOrOne(int n) {
        int s = 100;
        if (n > 0) {
            int i = 0;
            do {
                s += 1;
                i++;
            } while (i < n);
        }
        return s;
    }
}
