// achates-fixture
// source: tricky-source
// feature: TernaryMixedWidth
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@long

package tricky;

// A conditional expression with an int arm and a long arm has type long (JLS 15.25): the int arm is widened with i2l before
// the join. The last two methods narrow the long result back.
public final class TernaryMixedWidth {
    static long intLong(boolean f, int a, long b) { return f ? a : b; }
    static long longInt(boolean f, long a, int b) { return f ? a : b; }
    static long mixedCondition(int a, long b) { return a > 0 ? a : b; }
    static long sumArms(int a, int b, long c) { return a < b ? a + c : b + c; }
    static long constArms(boolean f) { return f ? 1 : 2L; }
    static int narrowed(boolean f, int a, long b) { return (int) (f ? a : b); }
    static int narrowedSum(int a, long b) { return (int) (a > 0 ? a + b : b); }
}
