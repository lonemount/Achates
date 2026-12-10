// achates-fixture
// source: pitfall
// feature: PitDivRoundLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:division-rounding@long

package pitfall;

// Pitfall: long `/` truncates toward zero; `>> 1` floors.
public final class PitDivRoundLong {
    public static long div(long a, long b) { return a / b; }
    public static long half(long a) { return a / 2L; }
    public static long divByNegTwo(long a) { return a / -2L; }
    public static long divSevenBy(long b) { return 7L / b; }
    public static long divNegSevenBy(long b) { return -7L / b; }
    public static long floorHalf(long a) { return a >> 1; }
    public static long halfMinusFloor(long a) { return a / 2L - (a >> 1); }
}
