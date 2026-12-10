// achates-fixture
// source: jvm-spec
// feature: ConvI2S
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast

package spec;

// i2s: keep the low 16 bits and sign-extend (JVMS 6.5). On an int, on the low word of a long, after a char or byte cast, after
// a compound assignment, and as a short return (descriptor S).
public final class ConvI2S {
    static int toShortInt(int x) { return (short) x; }
    static short toShortRet(int x) { return (short) x; }
    static int fromLong(long x) { return (short) x; }
    static int viaChar(int x) { return (short) (char) x; }
    static int viaByte(int x) { return (short) (byte) x; }
    static int shiftedDown(int x) { return (short) (x >> 8); }
    static int sumOfTwo(int x, int y) { return (short) (x + y); }
    static int compoundAdd(int x) { short s = (short) x; s += 30000; return s; }
    static int compoundMul(int x) { short s = (short) x; s *= 7; return s; }
    static int wrapMax() { short s = 32767; s++; return s; }
    static long toLongFromShort(int x) { return (short) x; }
}
