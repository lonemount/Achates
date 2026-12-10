// achates-fixture
// source: promoted:review-M2-T3b
// feature: Switches
// milestone: M2
// compilers: javac
// verdict: ACCEPT
// evidence: diff+monitor
// method: fall(I)I
// bound: x in -9..9
// method: selDiv(II)I
// bound: a in -9..9, b in -9..9
// method: reassign(I)I
// bound: x in -9..9
// method: nested(II)I
// bound: a in -9..9, b in -9..9
// method: allReturn(I)I
// bound: x in -9..9
// method: sparse(I)I
// bound: x in -9..9
// method: dense(I)I
// bound: x in -9..9
// method: inLongLoop(J)J
// bound: n in -9..9
// method: ladder(II)I
// bound: x in -9..9, y in -9..9
package rv;

/** Switches as chains of tests (docs/naming.md): fall-through, keys at both ends, a computed selector, nesting, in loops. */
public class Switches {
    static int fall(int x) {
        int r = 0;
        switch (x) {
            case -2147483648: r = 1;
            case 2147483647: r += 2; break;
            case 0: r = 10;
            default: r += 100;
            case 5: r += 1000; break;
            case 7: case 9: r = 7;
        }
        return r;
    }

    /** The selector holds a division: its check comes first, and the selector is computed once. */
    static int selDiv(int a, int b) {
        switch (a / b) { case 1: return 1; case 2: return 2; case -1: return 3; default: return a; }
    }

    /** The selector is a variable that the arms assign. */
    static int reassign(int x) {
        int s = x;
        switch (s) {
            case 1: s = 2;
            case 2: s = s + 10; break;
            case 3: s = 30;
        }
        return s;
    }

    static int nested(int a, int b) {
        int r = 0;
        for (int i = 0; i < a; i++) {
            switch (i % 3) {
                case 0:
                    switch ((i + b) % 4) {
                        case 0: r += 1; continue;
                        case 1: r += 2; break;
                        case 3: return r;
                        default: break;
                    }
                    r += 10;
                    break;
                case 1: r += 100; break;
                default:
                    if (r > 400) break;
                    r += 1000;
            }
            r += 1;
        }
        return r;
    }

    static int allReturn(int x) {
        switch (x) { case 1: return 5; case 2: return 6; default: return 7; }
    }

    static int sparse(int x) {
        switch (x) { case -1000000: return 1; case 1000000: return 2; case 65536: return 3; case -1: return 4; default: return 0; }
    }

    static int dense(int x) {
        int r = 0;
        switch (x) { case 0: r = 1; break; case 1: r = 2; break; case 2: r = 3; break; case 3: r = 4; break; case 4: r = 5; break; }
        return r * x;
    }

    static long inLongLoop(long n) {
        long s = 0;
        for (long i = 0; i < n; i++) {
            switch ((int) (i % 4)) { case 0: s += i; break; case 2: s -= i; break; default: s ^= 1; }
        }
        return s;
    }

    /** Every arm but one falls through to the next; the default is first. */
    static int ladder(int x, int y) {
        int r = y;
        switch (x) {
            default: r += 1;
            case 1: r += 2;
            case 2: r += 4;
            case 3: r += 8; break;
            case 4: r = 0;
        }
        return r;
    }
}
