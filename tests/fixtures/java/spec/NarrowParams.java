// achates-fixture
// source: jvm-spec
// feature: NarrowParams
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes, pitfall:char-width

package spec;

// byte, short and char as parameters and returns (descriptors B, S and C). In the body they are ints: the JVM does not narrow
// an argument on entry, so the model assumes that each argument is in the range of its type (`in_range`, docs/promise/
// assumptions.md) and the inputs of the differential run are. A byte widens with its sign, a char without (`widenByte`,
// `widenChar`); a narrow return goes through i2b, i2s or i2c in the source's cast.
public final class NarrowParams {
    static byte passByte(byte b) { return b; }
    static short passShort(short s) { return s; }
    static char passChar(char c) { return c; }
    static int widenByte(byte b) { return b; }
    static int widenShort(short s) { return s; }
    static int widenChar(char c) { return c; }
    static long widenByteToLong(byte b) { return b; }
    static long widenCharToLong(char c) { return c; }
    static int mix(byte b, short s, char c) { return b + s + c; }
    static byte addBytes(byte a, byte b) { return (byte) (a + b); }
    static short addShorts(short a, short b) { return (short) (a + b); }
    static char nextChar(char c) { return (char) (c + 1); }
    static byte negate(byte b) { return (byte) -b; }
    static char fromByte(byte b) { return (char) b; }
    static byte fromChar(char c) { return (byte) c; }
    static boolean isUpper(char c) { return c >= 'A' && c <= 'Z'; }
    static int compareBytes(byte a, byte b) { return a < b ? -1 : a == b ? 0 : 1; }
    static int layout(byte b, char c, long l, short s, int i) { return b + c + (int) l + s + i; }
}
