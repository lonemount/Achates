// achates-fixture
// source: jvm-spec
// feature: SwitchNegKeys
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: negLow
// bound: x in -6..5
// method: negOnly
// bound: x in -8..0
// method: crossZero
// method: extremes
// method: minMaxOnly
// method: negSparseShift
// bound: x in -4..3

package spec;

// Keys that are negative, and keys at the ends of `int` (JVMS 6.5: the keys of a `lookupswitch` are signed, and so are `low` and
// `high` of a `tableswitch`). `negLow` is a `tableswitch` with `low` -3 and `high` 2; `negOnly` has keys -5..-3 only; `crossZero`
// has keys -1, 0, 1, which the edge values reach. `extremes` is a `lookupswitch` on MIN, MIN+1, -1, MAX-1 and MAX; `minMaxOnly` has
// the two ends and nothing else: the table would need 2^32 slots. `negSparseShift` has sparse negative keys.
public final class SwitchNegKeys {
    static int negLow(int x) {
        switch (x) {
            case -3: return 1;
            case -2: return 2;
            case -1: return 3;
            case 0: return 4;
            case 1: return 5;
            case 2: return 6;
            default: return 0;
        }
    }
    static int negOnly(int x) {
        switch (x) {
            case -5: return 50;
            case -4: return 40;
            case -3: return 30;
            default: return 0;
        }
    }
    static int crossZero(int x) {
        switch (x) {
            case -1: return 10;
            case 0: return 20;
            case 1: return 30;
            default: return 40;
        }
    }
    static int extremes(int x) {
        switch (x) {
            case Integer.MIN_VALUE: return 1;
            case Integer.MIN_VALUE + 1: return 2;
            case -1: return 3;
            case Integer.MAX_VALUE - 1: return 4;
            case Integer.MAX_VALUE: return 5;
            default: return 0;
        }
    }
    static int minMaxOnly(int x) {
        switch (x) {
            case Integer.MIN_VALUE: return -1;
            case Integer.MAX_VALUE: return 1;
            default: return 0;
        }
    }
    static int negSparseShift(int x) {
        switch (x << 20) {
            case -3145728: return 1;
            case -1048576: return 2;
            case 0: return 3;
            case 2097152: return 4;
            default: return 0;
        }
    }
}
