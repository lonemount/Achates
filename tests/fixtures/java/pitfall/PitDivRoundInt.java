// achates-fixture
// source: pitfall
// feature: PitDivRoundInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:division-rounding@int

package pitfall;

// Pitfall: `/` truncates toward zero (-7 / 2 == -3, 7 / -2 == -3), not toward negative infinity.
// `a >> 1` floors, so it differs from `a / 2` on negative odd values. No call: `Math.floorDiv` is M5.
public final class PitDivRoundInt {
    public static int div(int a, int b) { return a / b; }
    public static int half(int a) { return a / 2; }
    public static int divByNegTwo(int a) { return a / -2; }
    public static int divSevenBy(int b) { return 7 / b; }
    public static int divNegSevenBy(int b) { return -7 / b; }
    public static int floorHalf(int a) { return a >> 1; }
    public static int halfMinusFloor(int a) { return a / 2 - (a >> 1); }
}
