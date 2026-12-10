// achates-fixture
// source: tricky-source
// feature: ShortCircuitAnd
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:short-circuit-and

package tricky;

// `&&` as a value (a branch that pushes 0 or 1) and as a condition (two jumps to the same target), with int and long operands.
public final class ShortCircuitAnd {
    static boolean both(boolean a, boolean b) { return a && b; }
    static boolean inRange(int x, int lo, int hi) { return x >= lo && x <= hi; }
    static int conditionAnd(int a, int b) {
        if (a > 0 && b > 0) return 1;
        return 0;
    }
    static int threeAnd(int a, int b, int c) {
        if (a != 0 && b != 0 && c != 0) return a + b + c;
        return -1;
    }
    static boolean longAnd(long a, long b) { return a > 0 && b < 0; }
    static boolean viaLocal(int a, int b) {
        boolean r = a == b && a != 0;
        return r;
    }
    static int loopCondition(int a) {
        int i = 0;
        while (i < 20 && i * i < a) i++;
        return i;
    }
    static int negatedOperand(boolean a, boolean b) { return a && !b ? 7 : 9; }
}
