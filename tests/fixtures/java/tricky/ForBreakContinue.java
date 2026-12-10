// achates-fixture
// source: tricky-source
// feature: ForBreakContinue
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:for-break-continue
// method: sumSkipBreak
// bound: n in 0..2000
// method: firstMultiple
// method: longAccumulate
// bound: n in 0..2000
// method: continueFirst
// bound: n in -3..2000

package tricky;

// A `for` loop with both `continue` (which runs the update `i++` and then the test) and `break` (which does not).
public final class ForBreakContinue {
    static int sumSkipBreak(int n, int stop) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (i % 3 == 0) continue;
            if (i > stop) break;
            s += i;
        }
        return s;
    }
    static int firstMultiple(int k) {
        int r = 0;
        for (int i = 1; i < 100; i++) {
            if (i % 7 != 0) continue;
            if (i * k > 500) break;
            r = i;
        }
        return r;
    }
    static long longAccumulate(int n, long seed) {
        long acc = seed;
        for (int i = 0; i < n; i++) {
            if ((i & 1) != 0) continue;
            acc = acc * 31 + i;
            if (acc < 0) break;
        }
        return acc;
    }
    static int continueFirst(int n) {
        int c = 0;
        for (int i = 0; i < n; i++) {
            continue;
        }
        for (int i = 0; i < n; i++) {
            if (i == 5) break;
            c++;
        }
        return c;
    }
}
