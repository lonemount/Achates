// achates-fixture
// source: tricky-source
// feature: TernaryNested
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@int, tricky:ternary@long

package tricky;

// Conditional expressions nested in the second arm, in both arms, and in the condition's operands.
public final class TernaryNested {
    static int sign(int a) { return a > 0 ? 1 : a < 0 ? -1 : 0; }
    static int median3(int a, int b, int c) {
        return a > b ? (b > c ? b : (a > c ? c : a)) : (a > c ? a : (b > c ? c : b));
    }
    static int clampRange(int x, int lo, int hi) { return x < lo ? lo : x > hi ? hi : x; }
    static int armsNested(boolean f, boolean g, int a, int b, int c) { return f ? (g ? a : b) : c; }
    static int bucket(int x) { return x < 0 ? (x < -100 ? 0 : 1) : (x < 100 ? 2 : 3); }
    static long signLong(long a) { return a > 0 ? 1L : a < 0 ? -1L : 0L; }
    static int fourWay(int a, int b) { return a == b ? 0 : a < b ? (a < 0 ? 1 : 2) : (b < 0 ? 3 : 4); }
}
