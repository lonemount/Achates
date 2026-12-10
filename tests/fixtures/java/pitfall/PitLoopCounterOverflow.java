// achates-fixture
// source: pitfall
// feature: PitLoopCounterOverflow
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:loop-counter-overflow@int, pitfall:overflow@int
// method: sumFrom
// bound: count in -5..300
// method: countInclusive
// bound: limit in -5..300
// method: lessThanSum
// bound: start in 2147483300..2147483647, count in -5..300
// method: downFrom
// bound: count in -5..300
// method: lastValue
// bound: count in -5..300

package pitfall;

// Pitfall: a loop counter run past MAX wraps to MIN, and a test on it never ends the loop the way the author meant. The start
// value is a parameter (the edge values are MAX and MAX-1) and the turns are limited by a second parameter, `count` or `limit`,
// so the wrap is reachable and the run is short: no bound hides it (`lessThanSum` bounds `start` near MAX, where the sum wraps). `sumFrom` adds the counter, which wraps in the middle of the
// run; `countInclusive` loops while `i <= end` and ends by `limit` when `end` is MAX (the test is true for every `i`); `lessThanSum`
// tests `i < start + count`, where the sum wraps negative for a start near MAX, so the loop does not run; `downFrom` wraps
// at MIN; `lastValue` gives the counter after `count` increments.
public final class PitLoopCounterOverflow {
    static int sumFrom(int start, int count) {
        int s = 0;
        int i = start;
        for (int k = 0; k < count; k++) {
            s += i;
            i++;
        }
        return s;
    }
    static int countInclusive(int start, int end, int limit) {
        int c = 0;
        int i = start;
        while (i <= end && c < limit) {
            c++;
            i++;
        }
        return c * 1000 + (i < start ? 1 : 0);
    }
    static int lessThanSum(int start, int count) {
        int c = 0;
        for (int i = start; i < start + count; i++) {
            c++;
        }
        return c;
    }
    static int downFrom(int start, int count) {
        int c = 0;
        int i = start;
        while (c < count) {
            if (i < start) c += 100;
            c++;
            i--;
        }
        return c;
    }
    static int lastValue(int start, int count) {
        int i = start;
        for (int k = 0; k < count; k++) i++;
        return i;
    }
}
