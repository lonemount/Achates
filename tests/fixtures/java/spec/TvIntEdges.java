// achates-fixture
// source: jvm-spec
// feature: TvIntEdges
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-int-edges, corner:tv-narrowing

package spec;

// Translation validation (M12-F1): the int operations at their edge values (docs/ir-spec.md 3.2.1, JVMS 6.5): MIN_VALUE under negation, division
// and remainder by -1, shifts at and above the width (the count is masked with 0x1f), the narrowing conversions at the ends of the range, and
// a char widened as unsigned. The edge values come from the differential run's generator (0, +-1, MIN, MAX and their neighbours).
public final class TvIntEdges {
    static int add(int a, int b) { return a + b; }
    static int sub(int a, int b) { return a - b; }
    static int mul(int a, int b) { return a * b; }
    static int neg(int a) { return -a; }
    static int div(int a, int b) { return a / b; }
    static int rem(int a, int b) { return a % b; }
    static int divM1(int a) { return a / -1; }
    static int remM1(int a) { return a % -1; }
    static int and(int a, int b) { return a & b; }
    static int or(int a, int b) { return a | b; }
    static int xor(int a, int b) { return a ^ b; }
    static int not(int a) { return ~a; }
    static int shl(int a, int n) { return a << n; }
    static int shr(int a, int n) { return a >> n; }
    static int ushr(int a, int n) { return a >>> n; }
    static int shl32(int a) { return a << 32; }
    static int shr33(int a) { return a >> 33; }
    static int ushr31(int a) { return a >>> 31; }
    static int ushrNeg(int a) { return a >>> -1; }
    static int toByte(int a) { return (byte) a; }
    static int toShort(int a) { return (short) a; }
    static int toChar(int a) { return (char) a; }
    static byte retByte(int a) { return (byte) a; }
    static short retShort(int a) { return (short) a; }
    static char retChar(int a) { return (char) a; }
    static int charUnsigned(char c) { return c; }
    static int charMax(char c) { return c + 1; }
    static int byteSigned(byte b) { return b; }
    static boolean cmpLt(int a, int b) { return a < b; }
    static boolean cmpGe(int a, int b) { return a >= b; }
    static boolean cmpEq(int a, int b) { return a == b; }
    static int absMin(int a) { return a < 0 ? -a : a; }
}
