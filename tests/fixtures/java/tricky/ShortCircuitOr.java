// achates-fixture
// source: tricky-source
// feature: ShortCircuitOr
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:short-circuit-or

package tricky;

// `||` as a value and as a condition, with int and long operands.
public final class ShortCircuitOr {
    static boolean either(boolean a, boolean b) { return a || b; }
    static boolean outOfRange(int x, int lo, int hi) { return x < lo || x > hi; }
    static int conditionOr(int a, int b) {
        if (a > 0 || b > 0) return 1;
        return 0;
    }
    static int threeOr(int a, int b, int c) {
        if (a == 0 || b == 0 || c == 0) return -1;
        return a + b + c;
    }
    static boolean longOr(long a, long b) { return a == 0 || b == 0; }
    static boolean viaLocal(int a, int b) {
        boolean r = a < b || a == 0;
        return r;
    }
    static int loopCondition(int a) {
        int i = 0;
        while (i < 5 || i * i < a && i < 30) i++;
        return i;
    }
    static int negatedOperand(boolean a, boolean b) { return a || !b ? 7 : 9; }
}
