// achates-fixture
// source: tricky-source
// feature: DoWhileContinue
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:do-while
// method: skipOdd
// bound: n in 0..2000
// method: skipMod
// method: continueAtBottom
// method: skipThenBreak
// bound: n in 0..2000

package tricky;

// `continue` in a do-while jumps to the condition at the bottom, not to the top of the body (JLS 14.16): the counter
// increment must come before the `continue` or the loop never ends. The three loops that depend on `n` are bounded; the
// others count to a constant.
public final class DoWhileContinue {
    static int skipOdd(int n) {
        int i = 0;
        int s = 0;
        do {
            i++;
            if ((i & 1) == 1) continue;
            s += i;
        } while (i < n);
        return s;
    }
    static int skipMod(int x) {
        int i = 0;
        int s = 0;
        do {
            i++;
            if (i % 3 == x) continue;
            s += i;
        } while (i < 20);
        return s;
    }
    static int continueAtBottom(int a) {
        int i = 0;
        int s = a;
        do {
            i++;
            s ^= i;
            if (s < 0) continue;
            s += 7;
        } while (i < 12);
        return s;
    }
    static int skipThenBreak(int n, int stop) {
        int i = 0;
        int s = 0;
        do {
            i++;
            if (i % 2 == 0) continue;
            if (i > stop) break;
            s += i;
        } while (i < n);
        return s;
    }
}
