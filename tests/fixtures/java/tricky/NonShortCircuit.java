// achates-fixture
// source: tricky-source
// feature: NonShortCircuit
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:non-short-circuit

package tricky;

// `&`, `|` and `^` on booleans evaluate both operands. The side effects (`i++`) show it: after `(i++ > 0) & (i++ > 0)`, i
// has grown by 2 whatever the first test said. The operators are iand, ior, ixor on 0 or 1.
public final class NonShortCircuit {
    static boolean and(boolean a, boolean b) { return a & b; }
    static boolean or(boolean a, boolean b) { return a | b; }
    static boolean xor(boolean a, boolean b) { return a ^ b; }
    static boolean bothPositive(int x, int y) { return (x > 0) & (y > 0); }
    static boolean anyNegative(int x, int y) { return (x < 0) | (y < 0); }
    static int effectAnd(int x) {
        int i = x;
        boolean r = (i++ > 0) & (i++ > 0);
        return r ? i : -i;
    }
    static int effectOr(int x) {
        int i = x;
        boolean r = (i++ > 0) | (i++ > 0);
        return r ? i : -i;
    }
    static boolean andAssign(boolean a, int x) {
        a &= x > 3;
        a |= x < -3;
        return a;
    }
}
