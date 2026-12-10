// achates-fixture
// source: tricky-source
// feature: LabeledContinue
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:labeled-continue

package tricky;

// `continue outer;` from the inner loop of a `for` and of a `while`; for the `while`, the continue goes back to the test.
public final class LabeledContinue {
    static int sumSkip(int skip) {
        int s = 0;
        outer:
        for (int i = 0; i < 8; i++) {
            for (int j = 0; j < 8; j++) {
                if (j == skip) continue outer;
                s += i * j + 1;
            }
        }
        return s;
    }
    static int whileContinue(int k) {
        int i = 0;
        int s = 0;
        outer:
        while (i < 10) {
            i++;
            int j = 0;
            while (j < 10) {
                j++;
                if ((i + j) % 3 == k) continue outer;
                s += j;
            }
            s += 1000;
        }
        return s;
    }
    static long longSum(long m) {
        long s = 0;
        outer:
        for (int i = 0; i < 6; i++) {
            for (int j = 0; j < 6; j++) {
                if (i * j > m) continue outer;
                s += (long) i << j;
            }
        }
        return s;
    }
}
