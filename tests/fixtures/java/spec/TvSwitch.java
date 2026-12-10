// achates-fixture
// source: jvm-spec
// feature: TvSwitch
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-switch, tricky:switch-fallthrough
// method: earlyReturn
// method: fallThrough
// method: defaultOnly
// method: defaultMiddle
// method: sparse
// method: dense
// method: negativeKeys
// method: arrowExpr
// method: breakInLoop
// bound: n in -2..30
// method: blockTwoDepths
// method: charSwitch

package spec;

// Translation validation (M12-F1): `switch` (docs/ir-spec.md 3.3). An early return from an arm, a fall-through (the structurer writes it with block
// and break), a switch with a default only, a default in the middle, a sparse and a dense table (lookupswitch and tableswitch), a break out of
// a switch inside a loop, and a block that two depths of break leave.
public final class TvSwitch {
    static int earlyReturn(int x) {
        switch (x) {
            case 1: return 10;
            case 2: return 20;
            case 3: return 30;
            default: break;
        }
        return -1;
    }
    static int fallThrough(int x) {
        int r = 0;
        switch (x) {
            case 1: r += 1;
            case 2: r += 20;
            case 3: r += 300; break;
            case 4: r += 4000;
            default: r += 50000;
        }
        return r;
    }
    static int defaultOnly(int x) {
        int r = 3;
        switch (x) {
            default: r = x + 1;
        }
        return r;
    }
    static int defaultMiddle(int x) {
        switch (x) {
            case 0: return 100;
            default: return 200;
            case 7: return 300;
        }
    }
    static int sparse(int x) {
        switch (x) {
            case -1000000: return 1;
            case 0: return 2;
            case 1000000: return 3;
            case Integer.MAX_VALUE: return 4;
            case Integer.MIN_VALUE: return 5;
            default: return 0;
        }
    }
    static int dense(int x) {
        switch (x) {
            case 0: return 5;
            case 1: return 4;
            case 2: return 3;
            case 3: return 2;
            case 4: return 1;
            default: return -1;
        }
    }
    static int negativeKeys(int x) {
        switch (x) {
            case -2: return 1;
            case -1: return 2;
            case 0: return 3;
            default: return 4;
        }
    }
    static int arrowExpr(int x) {
        return switch (x) {
            case 1, 2 -> 11;
            case 3 -> 12;
            default -> 13;
        };
    }
    static int breakInLoop(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            switch (i % 4) {
                case 0: s += 1; break;
                case 1: continue;
                case 2: s += 100; break;
                default: s += 10000;
            }
            s += 7;
        }
        return s;
    }
    static int blockTwoDepths(int a, int b) {
        int r = 0;
        found:
        {
            for (int i = 0; i < 5; i++) {
                switch ((a + i) & 3) {
                    case 0:
                        if (b == i) { r = 1; break found; }
                        r += 2;
                        break;
                    case 3:
                        r += 3;
                        break;
                    default:
                        if (b > 100) { break found; }
                }
            }
            r += 1000;
        }
        return r;
    }
    static int charSwitch(char c) {
        switch (c) {
            case 'a': return 1;
            case 'z': return 26;
            case 0xFFFF: return 9;
            default: return 0;
        }
    }
}
