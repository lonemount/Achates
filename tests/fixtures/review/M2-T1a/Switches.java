// achates-fixture
// source: promoted:review-M2-T1a
// feature: Switches
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
package review;

// Reviewer fixture (M2-T1a): switches (docs/ir-spec.md L18, 13.1, 13.4, question 1 of the review: a case that falls
// through into the wrong case). fallChain: three cases fall through, then a case falls into the default. defaultShared:
// `case 3: default:` share a target, so key 3 is left out of the cases (13.1). allSame: three keys for one body (one
// case, three keys). onlyDefault: a switch with no case but the default. nestedSwitch: a switch in a case. sparseExtremes:
// a lookupswitch with MIN and MAX as keys. selectorDivides: the check of the selector's division is the statement before
// the switch. switchExpr: a switch expression with a yield block. returnsAndBreaks: arms that return, break, and fall out.
// defaultFirst: the default written first in the source and falling into a case.
public class Switches {
    public static int fallChain(int x) {
        int r = 0;
        switch (x) {
            case 1: r += 1;
            case 2: r += 2;
            case 3: r += 3; break;
            case 4: r = 40;
            default: r += 5;
        }
        return r;
    }
    public static int defaultShared(int x) {
        switch (x) {
            case 1: return 10;
            case 3: default: return 30;
            case 5: return 50;
        }
    }
    public static int allSame(int x) {
        int r;
        switch (x) {
            case 1: case 2: case 3: r = 1; break;
            default: r = 0;
        }
        return r;
    }
    public static int onlyDefault(int x) {
        int r = 0;
        switch (x) {
            default: r = 1;
        }
        return r + x;
    }
    public static int nestedSwitch(int x, int y) {
        switch (x) {
            case 0:
                switch (y) {
                    case 0: return 0;
                    case 1: return 1;
                    default: return 2;
                }
            case 1: return 10 + y;
            default: return -1;
        }
    }
    public static int sparseExtremes(int x) {
        switch (x) {
            case Integer.MIN_VALUE: return 1;
            case -1: return 2;
            case 0: return 3;
            case Integer.MAX_VALUE: return 4;
            default: return 0;
        }
    }
    public static int selectorDivides(int a, int b) {
        switch (a / b) {
            case 0: return 0;
            case 1: return 1;
            default: return 9;
        }
    }
    public static int switchExpr(int x) {
        return switch (x) {
            case 1, 2 -> 12;
            case 3 -> 3;
            default -> { int t = x * 2; yield t; }
        };
    }
    public static int returnsAndBreaks(int x) {
        int r = 1;
        switch (x) {
            case 0: return 0;
            case 1: r = 2; break;
            case 2: r = 3;
        }
        return r * 2;
    }
    public static int defaultFirst(int x) {
        int r = 0;
        switch (x) {
            default: r = 9;
            case 1: r += 1; break;
            case 2: r += 2;
        }
        return r;
    }
}
