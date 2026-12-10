// achates-fixture
// source: promoted:review-M2-T2a
// feature: SwitchBreaks
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: breaksNextToDefault(II)I
// method: defaultIsBreak(II)I
// method: everyArmBreaks(II)I
// method: breaksBeforeAndAfterDefault(II)I
// method: continueInSwitch(II)I
// bound: #0 in -5..40, #1 in -5..40
// method: breakLoopFromSwitch(II)I
// bound: #0 in -5..40, #1 in -5..40
// method: labeledContinueFromSwitchInInnerLoop(II)I
// bound: #0 in -5..20, #1 in -5..20
// method: switchFallsIntoDefaultThenBreak(II)I
// method: nestedSwitchBreaksOuter(II)I
// method: returnsAndContinuesInSwitch(II)I
// bound: #0 in -5..40, #1 in -5..40

package review;

/**
 * Reviewer fixture (M2-T2a): the switch shapes javac writes whose keys are blocks that only {@code goto} (docs/ir-spec.md
 * 13.1: the grouping comes after jump threading). The review request asks for a switch of many {@code case X: break;}
 * arms beside a {@code default}, and a {@code default} that is a trivial block. A {@code case X: break;} is a block that is
 * only {@code goto END}; it threads to END, which is the block after the switch (the join, which the switch's own arms
 * reach: an empty case body) or, when the default is written last and falls into END, a block of its own.
 */
public final class SwitchBreaks {
    private SwitchBreaks() {}

    /** Three keys that only break, beside a default with code: the keys thread to the join, not to the default's block. */
    static int breaksNextToDefault(int x, int y) {
        switch (x) {
            case 1: break;
            case 2: break;
            case 3: y = y + 3; break;
            case 4: break;
            default: y = y + 9;
        }
        return y;
    }

    /** The default is only a break: its block is trivial and threads to the join. */
    static int defaultIsBreak(int x, int y) {
        switch (x) {
            case 1: y = y + 1; break;
            case 5: y = y + 5; break;
            default: break;
        }
        return y + 1;
    }

    /** Every arm and the default only break: every key threads where the default threads, so {@code cases} is empty. */
    static int everyArmBreaks(int x, int y) {
        switch (x) {
            case 1: break;
            case 2: break;
            default: break;
        }
        return y * 2;
    }

    /** Breaks before and after a default that breaks too, with one key that has code. */
    static int breaksBeforeAndAfterDefault(int x, int y) {
        switch (x) {
            case 1: break;
            default: break;
            case 2: y = y + 2; break;
            case 3: break;
        }
        return y;
    }

    /** continue and break from a switch inside a loop: a goto to the loop's increment and a goto to the join. */
    static int continueInSwitch(int x, int y) {
        int acc = 0;
        for (int i = 0; i < x; i++) {
            switch (i % 4) {
                case 0: continue;
                case 1: acc = acc + y; break;
                case 2: break;
                default: acc = acc + 1;
            }
            acc = acc + 2;
        }
        return acc;
    }

    /** A labeled break of the loop from a switch arm, and a switch arm that is the loop's own break. */
    static int breakLoopFromSwitch(int x, int y) {
        int acc = 0;
        loop:
        while (x > 0) {
            x = x - 1;
            switch (x % 3) {
                case 0: acc = acc + 1; break loop;
                case 1: acc = acc + y; break;
                default: acc = acc - 1;
            }
            acc = acc * 2;
        }
        return acc;
    }

    /** continue of the outer loop from a switch in the inner loop. */
    static int labeledContinueFromSwitchInInnerLoop(int x, int y) {
        int acc = 0;
        outer:
        for (int i = 0; i < x; i++) {
            for (int j = 0; j < y; j++) {
                switch ((i + j) % 3) {
                    case 0: continue outer;
                    case 1: acc = acc + 1; continue;
                    default: acc = acc + 10;
                }
                acc = acc + 100;
            }
            acc = acc + 1000;
        }
        return acc;
    }

    /** A case that falls into the default, which breaks. */
    static int switchFallsIntoDefaultThenBreak(int x, int y) {
        switch (x) {
            case 1: y = y + 1;
            default: y = y + 2; break;
            case 3: y = y + 3;
        }
        return y;
    }

    /** A switch inside a switch arm whose cases break the outer switch's labeled block. */
    static int nestedSwitchBreaksOuter(int x, int y) {
        outer:
        switch (x) {
            case 1:
                switch (y) {
                    case 1: break outer;
                    case 2: y = y + 2; break;
                    default: y = y + 3;
                }
                y = y + 10;
                break;
            case 2: y = y + 20; break;
            default: y = y + 30;
        }
        return y;
    }

    /** Returns and continues as switch arms in a loop, with the default falling out of the switch. */
    static int returnsAndContinuesInSwitch(int x, int y) {
        int acc = 0;
        while (x > 0) {
            x = x - 1;
            switch (x % 5) {
                case 0: return acc + x;
                case 1: continue;
                case 2: acc = acc + y; return acc;
                case 3: break;
                default: acc = acc + 1;
            }
            acc = acc + 3;
        }
        return acc;
    }
}
