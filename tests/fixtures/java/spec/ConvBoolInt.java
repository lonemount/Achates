// achates-fixture
// source: jvm-spec
// feature: ConvBoolInt
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// A `boolean` is an `int` 0 or 1 in the JVM (JVMS 2.3.4: the Java `boolean` has no instruction of its own), and the model
// converts at the descriptor boundary (`Java.ofBool`, `Java.toBool`, D10). Both directions need a branch in the source:
// `x != 0` is an `if` and `b ? 1 : 0` is an `if`, so the entry waits for the comparison group. `toInt` and `nonZero` are the two
// directions alone; `roundTrip` goes both ways; `boolPlus` and `weighted` use `boolean` parameters as numbers; `sameSign`
// compares two booleans with `==` (`if_icmpne` on 0/1); `xorBool` and `notBool` give a `boolean` back from boolean logic.
public final class ConvBoolInt {
    static int toInt(boolean b) { return b ? 1 : 0; }
    static boolean nonZero(int x) { return x != 0; }
    static int roundTrip(int x) {
        boolean b = x != 0;
        return b ? 1 : 0;
    }
    static boolean roundTripBool(boolean b) {
        int i = b ? 1 : 0;
        return i != 0;
    }
    static int boolPlus(boolean a, boolean b) { return (a ? 1 : 0) + (b ? 1 : 0); }
    static int weighted(boolean a, boolean b, boolean c) { return (a ? 4 : 0) | (b ? 2 : 0) | (c ? 1 : 0); }
    static long toLong(boolean b) { return b ? 1L : 0L; }
    static boolean isNeg(long x) { return x < 0L; }
    static boolean sameSign(int a, int b) { return (a < 0) == (b < 0); }
    static boolean xorBool(boolean a, boolean b) { return a ^ b; }
    static boolean notBool(boolean a) { return !a; }
    static boolean implies(boolean a, boolean b) { return !a || b; }
    static boolean bitSet(int x, int k) { return ((x >> k) & 1) != 0; }
    static int countTrue(int a, int b, int c) {
        boolean x = a > 0;
        boolean y = b > 0;
        boolean z = c > 0;
        return (x ? 1 : 0) + (y ? 1 : 0) + (z ? 1 : 0);
    }
}
