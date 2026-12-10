package review;

// Reviewer helper program (M3-T1a, round 2; no fixture marker: its verdict differs between the compilers, which the
// fixture format calls a finding, and here the difference is in the bytecode, not in the tool). `Object[] o = c ? a : b`
// whose variable is never read: javac writes the conditional and the `astore`, so the join block is entered with the
// merge of `[[I` and `[[J` and is refused at the `astore`; ECJ 3.46.100 writes `iload 0; ifeq <next instruction>` and
// no join at all, so the method is lifted (an `if` with two empty arms). The expected documents pin both.
public class DeadJoin {
    public static int unreadStack(boolean c, int[][] a, long[][] b) {
        Object[] o = c ? a : b;
        return a.length + b.length;
    }
}
