// achates-fixture
// source: tricky-source
// feature: LoopStepN
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:loop-step
// method: step2
// bound: n in -4..4000
// method: step3
// bound: n in -4..4000
// method: stepDown
// bound: n in -4..3000
// method: stepBy
// bound: n in -4..3000, k in 1..50
// method: untilOverflow
// method: untilOverflowLong
// method: stepLong
// bound: n in -4..4000

package tricky;

// Loops with a step other than 1: +2, +3, -1 and a step that comes from a parameter (bounded to be positive). In
// `untilOverflow` and `untilOverflowLong` the counter grows by 2^20 and 2^52 and the loop ends when the counter wraps to a
// negative value, after at most about 2,048 turns: the exit is the overflow, and the loop is bounded for every start.
public final class LoopStepN {
    static int step2(int n) {
        int s = 0;
        for (int i = 0; i < n; i += 2) s += i;
        return s;
    }
    static int step3(int n) {
        int s = 0;
        for (int i = 0; i < n; i += 3) s ^= i * 3;
        return s;
    }
    static int stepDown(int n) {
        int c = 0;
        for (int i = n; i > 0; i--) c += i & 3;
        return c;
    }
    static int stepBy(int n, int k) {
        int c = 0;
        for (int i = 0; i < n; i += k) c++;
        return c;
    }
    static int untilOverflow(int start) {
        int i = start;
        int c = 0;
        while (i >= 0) {
            i += 1 << 20;
            c++;
        }
        return c;
    }
    static int untilOverflowLong(long start) {
        long i = start;
        int c = 0;
        while (i >= 0) {
            i += 1L << 52;
            c++;
        }
        return c;
    }
    static long stepLong(long n) {
        long s = 0;
        for (long i = 0; i < n; i += 7) s += i;
        return s;
    }
}
