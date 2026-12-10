// achates-fixture
// source: tricky-source
// feature: LoopLongCounter
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:loop-long-counter
// method: sumLong
// bound: n in -10..3000
// method: sumRange
// bound: a in -1000..1000, b in -1000..1000
// method: shiftsToZero
// method: nearMax

package tricky;

// A `long` loop counter: the test is `lcmp` followed by an `if<cond>`, and the counter is incremented with `lconst_1; ladd`
// (a long has no `iinc`). `sumLong` and `sumRange` iterate up to the bound of the parameter; `shiftsToZero` ends in at most 64
// steps; `nearMax` starts near MAX where `start + 5` wraps, so the loop runs zero times there.
public final class LoopLongCounter {
    static long sumLong(long n) {
        long s = 0;
        for (long i = 0; i < n; i++) s += i;
        return s;
    }
    static long sumRange(long a, long b) {
        long s = 0;
        for (long i = a; i <= b; i++) s += i;
        return s;
    }
    static long shiftsToZero(long x) {
        long c = 0;
        while (x != 0L) {
            x >>>= 1;
            c++;
        }
        return c;
    }
    static int nearMax(long start) {
        int c = 0;
        for (long i = start; i < start + 5; i++) c++;
        return c;
    }
}
