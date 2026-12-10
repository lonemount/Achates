// achates-fixture
// source: jvm-spec
// feature: ConvI2C
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width, pitfall:narrow-cast

package spec;

// i2c: keep the low 16 bits and zero-extend (JVMS 6.5): a char is never negative. `byteToChar` goes through i2b first, so -1
// becomes 65535. A char that is added to an int is an int with no conversion; a char that is assigned back is i2c again.
public final class ConvI2C {
    static int toCharInt(int x) { return (char) x; }
    static char toCharRet(int x) { return (char) x; }
    static int fromLong(long x) { return (char) x; }
    static int byteToChar(int x) { return (char) (byte) x; }
    static int shortToChar(int x) { return (char) (short) x; }
    static int minusOne() { return (char) -1; }
    static int compoundAdd(int x) { char c = (char) x; c += 1; return c; }
    static int incMax() { char c = 65535; c++; return c; }
    static int decZero() { char c = 0; c--; return c; }
    static int sumNoNarrow(int x, int y) { return (char) x + (char) y; }
    static long toLongFromChar(int x) { return (char) x; }
}
