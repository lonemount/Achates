// achates-fixture
// source: tricky-source
// feature: TernaryLong
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@long

package tricky;

// A conditional expression on long: the arms are two-word values on the operand stack across the join, and the condition is
// an lcmp or an int test.
public final class TernaryLong {
    static long max(long a, long b) { return a > b ? a : b; }
    static long min(long a, long b) { return a < b ? a : b; }
    static long abs(long a) { return a < 0 ? -a : a; }          // abs(MIN) is MIN
    static long pick(boolean f, long a, long b) { return f ? a : b; }
    static long selectEq(long a, long b, long x, long y) { return a == b ? x : y; }
    static long orOne(long a) { return a != 0 ? a : 1L; }
    static long intCondition(int c, long a, long b) { return c > 0 ? a + b : a - b; }
    static long asOperand(long a, long b) { return (a <= b ? b - a : a - b) * 5L; }
    static long constArms(long a) { return a >= 0 ? 4294967296L : -4294967296L; }
}
