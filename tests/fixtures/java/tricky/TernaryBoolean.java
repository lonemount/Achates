// achates-fixture
// source: tricky-source
// feature: TernaryBoolean
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@boolean

package tricky;

// A conditional expression whose arms are booleans (0 or 1 inside the body, D10) and whose result crosses the descriptor
// boundary as Z.
public final class TernaryBoolean {
    static boolean pick(boolean f, boolean a, boolean b) { return f ? a : b; }
    static boolean lessOrGreater(int a, int b, boolean f) { return f ? a < b : a > b; }
    static boolean positiveOrEven(int x) { return x > 0 ? true : x % 2 == 0; }
    static boolean nonZero(long x) { return x != 0 ? true : false; }
    static boolean negated(boolean f) { return f ? false : true; }
    static int asInt(boolean f) { return f ? 1 : 0; }
    static int viaLocal(int a, int b) {
        boolean r = a > b ? a - b > 5 : b - a > 5;
        return r ? 100 : 200;
    }
}
