// achates-fixture
// source: tricky-source
// feature: TernaryInt
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@int

package tricky;

// A conditional expression on int. javac and ECJ leave the chosen arm on the operand stack across the join of the two arms
// (iload; goto; iload; ireturn), so a lifter has to carry a stack value over a join (docs/ir-spec.md L15).
public final class TernaryInt {
    static int max(int a, int b) { return a > b ? a : b; }
    static int min(int a, int b) { return a < b ? a : b; }
    static int abs(int a) { return a < 0 ? -a : a; }            // abs(MIN) is MIN
    static int clampBelow(int a) { return a >= 0 ? a : 0; }
    static int selectEq(int a, int b, int x, int y) { return a == b ? x : y; }
    static int selectNe(int a, int b) { return a != b ? a - b : b - a; }
    static int selectLe(int a, int b) { return a <= b ? a * 2 : b * 3; }
    static int onFlag(boolean f, int a, int b) { return f ? a : b; }
    static int asOperand(int a, int b) { return (a > b ? a - b : b - a) * 3 + 1; }
    static int compoundArm(int a) { int r = a ^ 5; r += a < 7 ? 1 : 2; return r; }
    static int constArms(int a) { return a > 0 ? 100 : -100; }
    // Source locals called `s0` and `t1`, the names a lifter would give its own stack variable and temporary, around a
    // conditional expression: the source names must survive and the generated ones must not clash with them.
    static int stackNames(int a) {
        int s0 = a * 3;
        int t1 = s0 > 5 ? s0 : -s0;
        return t1 + (s0 < t1 ? s0 : t1);
    }
}
