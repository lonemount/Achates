// achates-fixture
// source: tricky-source
// feature: TernaryInCondition
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@int

package tricky;

// A conditional expression as an operand of the comparison that is itself a condition, and a conditional expression of
// booleans as a condition.
public final class TernaryInCondition {
    static int operandOfIf(int a, int b, int c) {
        if ((a > 0 ? b : c) > 10) return 1;
        return 0;
    }
    static int booleanArms(boolean f, int a, int b) {
        if (f ? a > b : b > a) return a;
        return b;
    }
    static int minNegative(int a, int b) { return (a < b ? a : b) < 0 ? 1 : 2; }
    static int insideLoopTest(int n) {
        int s = 0;
        for (int i = 0; i < 10; i++) {
            if (i < (n > 0 ? n : 5)) s++;
        }
        return s;
    }
    static int bothSides(int a, int b, int c, int d) { return (a > b ? a : b) == (c > d ? c : d) ? 1 : 0; }
    static int whileTest(int a) {
        int i = 0;
        while (i < (a > 20 ? 20 : 7)) i++;
        return i;
    }
}
