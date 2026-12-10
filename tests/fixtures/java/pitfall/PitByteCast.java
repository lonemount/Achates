// achates-fixture
// source: pitfall
// feature: PitByteCast
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast, pitfall:signed-bytes

package pitfall;

// Pitfall: `(byte) 200` is -56 and `(byte) 0xff` is -1: i2b keeps the low 8 bits and reads bit 7 as the sign. javac and kotlinc
// fold the constant casts (`const200` is a `bipush -56`); `fromInt` and its relatives cast a variable, so the i2b runs.
// `roundTrips` is true exactly for the ints in -128..127. `signOfLowByte` tests the sign of the narrowed value, not of x.
public final class PitByteCast {
    static int const200() { return (byte) 200; }
    static int constFF() { return (byte) 0xff; }
    static int const256() { return (byte) 256; }
    static int const128() { return (byte) 128; }
    static int constMinus129() { return (byte) -129; }
    static int fromInt(int x) { return (byte) x; }
    static byte fromIntRet(int x) { return (byte) x; }
    static boolean roundTrips(int x) { return (byte) x == x; }
    static int signOfLowByte(int x) { return (byte) x < 0 ? -1 : 1; }
    static int fromLong(long v) { return (byte) v; }
    static int widenAgain(int x) { byte b = (byte) x; return b + 1000; }
}
