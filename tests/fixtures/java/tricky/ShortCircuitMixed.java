// achates-fixture
// source: tricky-source
// feature: ShortCircuitMixed
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:short-circuit-and, tricky:short-circuit-or

package tricky;

// `&&` binds tighter than `||`: `a && b || c && !d`, parenthesised mixes, and the same on comparisons.
public final class ShortCircuitMixed {
    static boolean mixed(boolean a, boolean b, boolean c, boolean d) { return a && b || c && !d; }
    static int mixedCondition(int a, int b, int c, int d) {
        if (a > 0 && b > 0 || c > 0 && !(d > 0)) return 1;
        return 0;
    }
    static boolean deMorgan(boolean a, boolean b) { return !(a && b) == (!a || !b); }
    static int parenthesised(boolean a, boolean b, boolean c) { return (a || b) && c ? 1 : 0; }
    static boolean exclusive(boolean a, boolean b) { return (a || b) && !(a && b); }
    static int ladder(int x) {
        if (x < 0 || x > 100 && x < 200) return 1;
        if (x == 0 && x != 1 || x == 300) return 2;
        return 3;
    }
    static boolean longMix(long a, long b, int c) { return a > b && c > 0 || a < b && c < 0; }
}
