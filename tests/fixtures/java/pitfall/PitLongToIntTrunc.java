// achates-fixture
// source: pitfall
// feature: PitLongToIntTrunc
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:truncation@long, pitfall:truncation@int

package pitfall;

// Pitfall: `l2i` keeps the low 32 bits: no saturation, no sign extension back. (int) 0x1_0000_0000L is 0,
// (int) 0xFFFF_FFFFL is -1, (int) 0x8000_0000L is MIN.
public final class PitLongToIntTrunc {
    public static int narrow(long x) { return (int) x; }
    public static int narrowHigh(long x) { return (int) (x >>> 32); }
    public static int narrowSum(long x, long y) { return (int) (x + y); }
    public static int narrowPlusInt(long x, int y) { return (int) x + y; }
    public static long roundTrip(long x) { return (long) (int) x; }
    public static long roundTripMasked(long x) { return (long) (int) x & 0xFFFFFFFFL; }
    public static int narrowConst() { return (int) 0x1_0000_0000L; }
    public static int narrowLow32Mask(long x) { return (int) (x & 0xFFFFFFFFL); }
    public static int narrowMaxPlusOne() { return (int) 2147483648L; }
}
