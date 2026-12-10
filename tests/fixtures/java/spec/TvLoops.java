// achates-fixture
// source: jvm-spec
// feature: TvLoops
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-loops, tricky:labeled-break
// method: nested
// bound: n in -3..30
// method: labeledBreak
// bound: n in -3..30
// method: labeledContinue
// bound: n in -3..30
// method: breakAndContinue
// bound: n in -3..40
// method: noExitReturn
// method: noExitThrows
// method: doWhile
// bound: n in -3..400
// method: zeroTimes
// bound: n in -3..30
// method: longCounter
// bound: n in -3..300
// method: threeDeep
// bound: n in -3..9

package spec;

// Translation validation (M12-F1): loops. Nested loops with labeled break and continue (loop and block of docs/ir-spec.md 3.3, a break out of two
// depths), a loop with no exit of its own that ends by return or by an exception, and loops that run zero times. Counts are bounded: the cost of
// the run, not its meaning, is the problem (docs/fixture-format.md 9.2).
public final class TvLoops {
    static int nested(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                s += i * j;
            }
        }
        return s;
    }
    static int labeledBreak(int n, int stop) {
        int s = 0;
        outer:
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (i * j == stop) { break outer; }
                s += j;
            }
            s += 100;
        }
        return s;
    }
    static int labeledContinue(int n, int skip) {
        int s = 0;
        outer:
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (j == skip) { continue outer; }
                s += j + i;
            }
            s += 1000;
        }
        return s;
    }
    static int breakAndContinue(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if ((i & 1) == 0) { continue; }
            if (i > 15) { break; }
            s += i;
        }
        return s;
    }
    static int noExitReturn(int[] a, int target) {
        int i = 0;
        while (true) {
            if (i >= a.length) { return -1; }
            if (a[i] == target) { return i; }
            i++;
        }
    }
    static int noExitThrows(int[] a) {
        int s = 0;
        int i = 0;
        for (;;) {
            s += a[i];
            i++;
        }
    }
    static int doWhile(int n) {
        int s = 0;
        int i = n;
        do {
            s += i;
            i -= 3;
        } while (i > 0);
        return s;
    }
    static int zeroTimes(int n) {
        int s = 7;
        for (int i = 0; i < n && i < 0; i++) { s++; }
        return s;
    }
    static long longCounter(long n) {
        long s = 0;
        for (long i = 0; i < n; i += 5) { s += i; }
        return s;
    }
    static int threeDeep(int n) {
        int c = 0;
        a:
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                for (int k = 0; k < n; k++) {
                    if (k > j) { continue a; }
                    if (i + j + k > 12) { break a; }
                    c++;
                }
            }
        }
        return c;
    }
}
