// achates-fixture
// source: pitfall
// feature: PitCharToInt
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width, pitfall:narrow-cast

package pitfall;

// Pitfall: a char becomes an int or a long with no instruction at all (the stack already holds an int), and the value is
// non-negative: 0xffff is 65535, never -1. The step that matters is the other way round: `char c = (char) x` is an i2c, and the
// widening afterwards reads the 16 bits that survived (`viaI2C`). `maxOf` and `ternaryZero` are conditionals whose type is char
// (or int), widened at the return. `fillAndSum` stores `(char) (v + i)` and sums the elements: a wrapped store adds its wrapped
// value.
public final class PitCharToInt {
    static int widen(char c) { return c; }
    static long widenLong(char c) { return c; }
    static int viaI2C(int x) { char c = (char) x; return c; }
    static int assignToInt(char c) { int i = c; return i; }
    static int maxOf(char a, char b) { return a > b ? a : b; }
    static int ternaryZero(int flag, char c) { return flag != 0 ? c : 0; }
    static int highConst() { char c = '\uffff'; return c; }
    static int lowConst() { char c = '\u0000'; return c; }
    static int sumWidened(char[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int fillAndSum(char[] a, int v) {
        for (int i = 0; i < a.length; i++) { a[i] = (char) (v + i); }
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
}
