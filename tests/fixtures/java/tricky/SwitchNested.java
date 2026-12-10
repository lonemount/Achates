// achates-fixture
// source: tricky-source
// feature: SwitchNested
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-nested
// method: nestedReturn
// bound: a in -1..3, b in -1..3
// method: nestedAssign
// bound: a in -1..3, b in -1..3
// method: denseInSparse
// bound: a in -3..3, b in -1..3

package tricky;

// A `switch` inside a case of another `switch`: an inner `break` leaves the inner switch only, and the code after the inner
// switch runs. `denseInSparse` has a `lookupswitch` outside and a `tableswitch` inside.
public final class SwitchNested {
    static int nestedReturn(int a, int b) {
        switch (a) {
            case 0:
                switch (b) {
                    case 0: return 1;
                    case 1: return 2;
                    default: return 3;
                }
            case 1: return 4;
            default: break;
        }
        return 5;
    }
    static int nestedAssign(int a, int b) {
        int r = 0;
        switch (a) {
            case 1:
                switch (b) {
                    case 1: r = 11; break;
                    case 2: r = 12; break;
                    default: r = 10;
                }
                r += 100;
                break;
            case 2:
                switch (b) {
                    case 0: r = 20;
                    case 1: r += 21;
                }
                r += 200;
                break;
            default:
                r = -1;
        }
        return r;
    }
    static int denseInSparse(int a, int b) {
        int r = 0;
        switch (a << 20) {
            case 1 << 20:
                switch (b) {
                    case 0: r = 1; break;
                    case 1: r = 2; break;
                    case 2: r = 4; break;
                    case 3: r = 8; break;
                }
                break;
            case -2 << 20:
                r = 77;
                break;
            case 3 << 20:
                r = b;
        }
        return r;
    }
}
