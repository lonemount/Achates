// achates-fixture
// source: tricky-source
// feature: SwitchSparse
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-sparse
// method: sparse
// method: sparseExtremes
// method: sparseSingle
// method: sparseShifted
// bound: x in -3..3
// method: sparseSum
// bound: x in -3..3

package tricky;

// A `switch` over keys that are far apart: a `tableswitch` would need a table of up to 2^32 slots, so javac and ECJ write a
// `lookupswitch` (JVMS 6.5) with the keys sorted. `sparse` and `sparseExtremes` have keys that the edge values reach (0, 1, -1,
// MIN, MAX); `sparseShifted` and `sparseSum` switch on `x << 20`, so that the bounded `x` reaches every case.
public final class SwitchSparse {
    static int sparse(int x) {
        switch (x) {
            case 1: return 10;
            case 100: return 20;
            case 10000: return 30;
            case 1000000: return 40;
            default: return -1;
        }
    }
    static int sparseExtremes(int x) {
        switch (x) {
            case Integer.MIN_VALUE: return 1;
            case -1000: return 2;
            case 0: return 3;
            case 7777: return 4;
            case Integer.MAX_VALUE: return 5;
            default: return 0;
        }
    }
    static int sparseSingle(int x) {
        switch (x) {
            case 42: return 1;
            default: return 0;
        }
    }
    static int sparseShifted(int x) {
        switch (x << 20) {
            case 0: return 100;
            case 1 << 20: return 101;
            case 2 << 20: return 102;
            case -1 << 20: return 99;
            case 3 << 20: return 103;
            default: return -1;
        }
    }
    static long sparseSum(int x) {
        long r = 0;
        switch (x << 20) {
            case 1 << 20: r = 1L << 40;
            case 2 << 20: r += 7;
            case -3 << 20: r += 1;
        }
        return r;
    }
}
