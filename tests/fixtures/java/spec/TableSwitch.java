// achates-fixture
// source: jvm-spec
// feature: TableSwitch
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: dense
// bound: x in -3..8
// method: denseWide
// method: viaBreak
// bound: x in -3..8
// method: grouped
// bound: x in -3..8
// method: offset
// bound: x in 95..110
// method: holes
// bound: x in -2..8
// method: longSelector
// method: afterSwitch
// bound: x in -3..8

package spec;

// A dense `switch` is a `tableswitch` (JVMS 6.5): `low`, `high` and one jump per key, any value outside `low..high` goes to
// `default`. `dense` and `denseWide` have keys 0..4: `dense` is bounded so that every key and the neighbours below and above are
// reached, `denseWide` is not, so MIN, MAX and -1 reach `default`. `viaBreak` ends each arm with `break` and returns after the
// switch; `grouped` gives several keys one arm; `offset` has keys 100..104, so `low` is not 0; `holes` leaves a key out (3):
// its table slot jumps to `default`. `longSelector` switches on `(int) x`, so a `long` that differs from a key by 2^32 reaches
// the key. `afterSwitch` uses the switch's result in an expression.
public final class TableSwitch {
    static int dense(int x) {
        switch (x) {
            case 0: return 100;
            case 1: return 101;
            case 2: return 102;
            case 3: return 103;
            case 4: return 104;
            default: return -1;
        }
    }
    static int denseWide(int x) {
        switch (x) {
            case 0: return 100;
            case 1: return 101;
            case 2: return 102;
            case 3: return 103;
            case 4: return 104;
            default: return -1;
        }
    }
    static int viaBreak(int x) {
        int r = 7;
        switch (x) {
            case 0: r = 10; break;
            case 1: r = 20; break;
            case 2: r = 30; break;
            case 3: r = 40; break;
            default: r = r * 2;
        }
        return r + 1;
    }
    static int grouped(int x) {
        switch (x) {
            case 1:
            case 2:
            case 3:
                return 1;
            case 4:
            case 5:
                return 2;
            case 6:
                return 3;
            default:
                return 0;
        }
    }
    static int offset(int x) {
        switch (x) {
            case 100: return 1;
            case 101: return 2;
            case 102: return 3;
            case 103: return 4;
            case 104: return 5;
            default: return 0;
        }
    }
    static int holes(int x) {
        switch (x) {
            case 0: return 10;
            case 1: return 11;
            case 2: return 12;
            case 4: return 14;
            case 5: return 15;
            default: return -1;
        }
    }
    static int longSelector(long x) {
        switch ((int) x) {
            case 0: return 100;
            case 1: return 101;
            case 2: return 102;
            case 3: return 103;
            default: return -1;
        }
    }
    static int afterSwitch(int x) {
        int r;
        switch (x) {
            case 0: r = 2; break;
            case 1: r = 3; break;
            case 2: r = 5; break;
            default: r = 7; break;
        }
        return r * r + x;
    }
}
