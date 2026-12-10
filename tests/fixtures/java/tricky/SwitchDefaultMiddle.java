// achates-fixture
// source: tricky-source
// feature: SwitchDefaultMiddle
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-default-middle
// method: defaultMiddle
// bound: x in -1..4
// method: defaultMiddleFall
// bound: x in -1..4
// method: defaultFirst
// bound: x in -1..3

package tricky;

// `default` is not the last label: the group order in the source is the order of the code, so a case before `default` can run
// into it and `default` can run into the case after it, while the jump table sends an unmatched key to `default`'s position.
public final class SwitchDefaultMiddle {
    static int defaultMiddle(int x) {
        int r = 0;
        switch (x) {
            case 1: r = 10; break;
            default: r = -1; break;
            case 2: r = 20; break;
        }
        return r;
    }
    static int defaultMiddleFall(int x) {
        int r = 0;
        switch (x) {
            case 1: r += 1;
            default: r += 10;
            case 2: r += 100; break;
            case 3: r += 1000;
        }
        return r;
    }
    static int defaultFirst(int x) {
        switch (x) {
            default: return 9;
            case 0: return 0;
            case 1: return 1;
        }
    }
}
