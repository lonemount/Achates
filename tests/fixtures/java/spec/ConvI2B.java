// achates-fixture
// source: jvm-spec
// feature: ConvI2B
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast

package spec;

// i2b: keep the low 8 bits and sign-extend (JVMS 6.5). On an int, on the low word of a long (l2i then i2b), after a short or
// a char cast, after a compound assignment (`b += 100` is iadd, i2b), and as a byte return (descriptor B).
public final class ConvI2B {
    static int toByteInt(int x) { return (byte) x; }
    static byte toByteRet(int x) { return (byte) x; }
    static int fromLong(long x) { return (byte) x; }
    static int viaShort(int x) { return (byte) (short) x; }
    static int viaChar(int x) { return (byte) (char) x; }
    static int byteThenChar(int x) { return (char) (byte) x; }
    static int product(int x, int y) { return (byte) (x * y); }
    static int shifted(int x) { return (byte) (x << 5); }
    static int compoundAdd(int x) { byte b = (byte) x; b += 100; return b; }
    static int incTwice(int x) { byte b = (byte) x; b++; b++; return b; }
    static int wrapMax() { byte b = 127; b++; return b; }
    static long toLongFromByte(int x) { return (byte) x; }
}
