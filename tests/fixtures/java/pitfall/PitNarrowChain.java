// achates-fixture
// source: pitfall
// feature: PitNarrowChain
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast, pitfall:signed-bytes, pitfall:char-width

package pitfall;

// Pitfall: a chain of narrowing casts is a chain of conversions, each one on the result of the one before. `(byte) (short)
// (char) x` is i2c, i2s, i2b: the last cast alone decides the low 8 bits, but the middle ones decide the sign of what the next one
// widens: `(char) (byte) x` sign-extends the byte first (-1 becomes 65535), `(short) (char) x` re-reads the low 16 bits as a
// signed number. `(byte) v` of a long is l2i then i2b. A cast from a narrow type to a wider one (`(char) b` for a byte `b`) is
// a widening to int first, then i2c.
public final class PitNarrowChain {
    static int byteShortChar(int x) { return (byte) (short) (char) x; }
    static int charShortByte(int x) { return (char) (short) (byte) x; }
    static int shortChar(int x) { return (short) (char) x; }
    static int charByte(int x) { return (char) (byte) x; }
    static int byteOfLong(long v) { return (byte) v; }
    static int shortOfLong(long v) { return (short) v; }
    static int charOfLong(long v) { return (char) v; }
    static int intOfLongOfInt(int x) { return (int) (long) x; }
    static byte byteOfShort(short s) { return (byte) s; }
    static char charOfByte(byte b) { return (char) b; }
    static short shortOfChar(char c) { return (short) c; }
    static char charOfShort(short s) { return (char) s; }
    static int byteOfChar(char c) { return (byte) c; }
    static long widenNarrowWiden(int x) { return (long) (byte) x; }
}
