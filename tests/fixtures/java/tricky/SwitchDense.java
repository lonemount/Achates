// achates-fixture
// source: tricky-source
// feature: SwitchDense
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-dense
// method: dense
// bound: x in -1..6
// method: denseAssign
// bound: x in -1..6
// method: denseHoles
// bound: x in -1..8
// method: denseNegative
// bound: x in -4..4
// method: denseNoDefault
// bound: x in 8..14
// method: denseLong
// bound: x in -1..4
// method: denseAtMin
// method: denseAtMax

package tricky;

// A `switch` over consecutive keys: javac and ECJ write a `tableswitch` (JVMS 6.5), with a jump offset for each key from `low`
// to `high` and one for `default`. A key missing in the middle (`denseHoles`) still gets a slot, which points to `default`.
// The selector is bounded to the keys and a little beyond, so that the generated inputs reach every case; a selector of
// MIN or MAX reaches `default` only.
public final class SwitchDense {
    static int dense(int x) {
        switch (x) {
            case 0: return 10;
            case 1: return 11;
            case 2: return 14;
            case 3: return 19;
            case 4: return 26;
            default: return -1;
        }
    }
    static int denseAssign(int x) {
        int r;
        switch (x) {
            case 1: r = 100; break;
            case 2: r = 200; break;
            case 3: r = 300; break;
            case 4: r = 400; break;
            case 5: r = 500; break;
            default: r = 0;
        }
        return r;
    }
    static int denseHoles(int x) {
        switch (x) {
            case 1: return 1;
            case 2: return 4;
            case 4: return 16;
            case 5: return 25;
            case 7: return 49;
            default: return 0;
        }
    }
    static int denseNegative(int x) {
        switch (x) {
            case -2: return 5;
            case -1: return 3;
            case 0: return 0;
            case 1: return 3;
            case 2: return 5;
            default: return 99;
        }
    }
    static int denseNoDefault(int x) {
        int r = 5;
        switch (x) {
            case 10: r = 1; break;
            case 11: r = 2; break;
            case 12: r = 3; break;
        }
        return r;
    }
    // `tableswitch` whose `low` is MIN and whose `high` is MAX: the table length `high - low + 1` must not be computed in int.
    // The edge values reach every key.
    static int denseAtMin(int x) {
        switch (x) {
            case Integer.MIN_VALUE: return 1;
            case Integer.MIN_VALUE + 1: return 2;
            case Integer.MIN_VALUE + 2: return 3;
            default: return 0;
        }
    }
    static int denseAtMax(int x) {
        switch (x) {
            case Integer.MAX_VALUE - 2: return 1;
            case Integer.MAX_VALUE - 1: return 2;
            case Integer.MAX_VALUE: return 3;
            default: return 0;
        }
    }
    static long denseLong(int x) {
        switch (x) {
            case 0: return 1L;
            case 1: return 1L << 33;
            case 2: return -1L;
            case 3: return Long.MAX_VALUE;
            default: return Long.MIN_VALUE;
        }
    }
}
