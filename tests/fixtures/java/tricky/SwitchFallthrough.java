// achates-fixture
// source: tricky-source
// feature: SwitchFallthrough
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-fallthrough
// method: fall
// bound: x in -1..6
// method: emptyCases
// bound: x in -1..6
// method: fallToDefault
// bound: x in -1..3
// method: fallLong
// bound: x in -1..4

package tricky;

// A `case` that does not end in `break` runs into the next one (JLS 14.11). `emptyCases` has several labels on one body.
// The selector is bounded to the keys and a little beyond.
public final class SwitchFallthrough {
    static int fall(int x) {
        int r = 0;
        switch (x) {
            case 1: r += 1;
            case 2: r += 10;
            case 3: r += 100; break;
            case 4: r += 1000;
            default: r += 5;
        }
        return r;
    }
    static int emptyCases(int x) {
        switch (x) {
            case 0:
            case 1:
            case 2:
                return 1;
            case 3:
            case 4:
                return 2;
            default:
                return 3;
        }
    }
    static int fallToDefault(int x) {
        int r = 1;
        switch (x) {
            case 0: r *= 2;
            case 1: r *= 3;
            default: r *= 5;
        }
        return r;
    }
    static long fallLong(int x) {
        long r = 1L;
        switch (x) {
            case 1: r <<= 20;
            case 2: r += 3L;
            case 3: r *= 1000000007L;
        }
        return r;
    }
}
