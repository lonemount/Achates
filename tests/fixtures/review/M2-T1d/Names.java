// achates-fixture
// source: promoted:review-M2-T1d
// feature: Names
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: stackName(II)I
// method: longTernary(JI)J
// method: nestedTernary(III)I
// method: shortCircuit(II)I
// method: flips(ZI)I
// bound: n in -5..100

package review;

/**
 * Reviewer fixture (M2-T1d): names and lines of the block form on javac's output with debug names (docs/ir-spec.md 2.5,
 * L10, L15). stackName: the source variables are called s0, s0_1 and t1, so the stack variable of the ternary takes s0_2
 * (the next free name) and the temporary of L3 (t1++ + t1) takes t1_1; the debug names come from the LocalVariableTable
 * entries after the first stores. longTernary: a long through the stack variable. nestedTernary: ternaries in both arms of
 * a ternary, with the arms on their own lines: the flush of each arm takes the line of the arm's last instruction (the goto
 * or the last load), and the if the line of its comparison. shortCircuit: boolean made from comparisons through a chain
 * of branches, as javac writes `(a > 0 && b > 0) || a == b`. flips: a boolean parameter assigned in a loop (its copy
 * stands for the slot), read in a ternary, with the loop's test at the bottom.
 */
public final class Names {
    static int stackName(int s0, int s0_1) {
        int t1 = s0 > s0_1
                ? s0 - s0_1
                : s0_1 - s0;
        return t1++ + t1;
    }

    static long longTernary(long a, int b) {
        return b > 0 ? a + 1 : a * 2;
    }

    static int nestedTernary(int a, int b, int c) {
        return a > b
                ? (b > c ? b : c)
                : (a > c
                        ? a
                        : c);
    }

    static int shortCircuit(int a, int b) {
        return (a > 0 && b > 0) || a == b ? 1 : 0;
    }

    static int flips(boolean b, int n) {
        int acc = 0;
        while (n > 0) {
            b = !b;
            acc += b ? n : -n;
            n--;
        }
        return acc;
    }
}
