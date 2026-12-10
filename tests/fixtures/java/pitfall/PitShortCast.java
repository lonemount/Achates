// achates-fixture
// source: pitfall
// feature: PitShortCast
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast

package pitfall;

// Pitfall: `(short) 40000` is -25536 and `(short) 0xffff` is -1: i2s keeps the low 16 bits and reads bit 15 as the sign.
// `(short) 32768` is -32768, `(short) 65536` is 0. A char that is cast to short (`fromChar`) flips sign above 0x7FFF. The product
// of two shorts is an int that can need up to 31 bits (`productWide`); casting it back to short (`product`) keeps 16.
public final class PitShortCast {
    static int const40000() { return (short) 40000; }
    static int constFFFF() { return (short) 0xffff; }
    static int const32768() { return (short) 32768; }
    static int const65536() { return (short) 65536; }
    static int fromInt(int x) { return (short) x; }
    static short fromIntRet(int x) { return (short) x; }
    static boolean roundTrips(int x) { return (short) x == x; }
    static int fromLong(long v) { return (short) v; }
    static int fromByte(byte b) { return (short) b; }
    static int fromChar(char c) { return (short) c; }
    static int product(short a, short b) { return (short) (a * b); }
    static int productWide(short a, short b) { return a * b; }
}
