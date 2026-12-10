// achates-fixture
// source: pitfall
// feature: PitRemSignInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:remainder-sign@int

package pitfall;

// Pitfall: `%` takes the sign of the dividend (-7 % 3 == -1, 7 % -3 == 1), so it is not a modulo.
// `floorMod` spells the modulo without a call; it wraps only where `+` wraps.
public final class PitRemSignInt {
    public static int rem(int a, int b) { return a % b; }
    public static int remByThree(int a) { return a % 3; }
    public static int remByNegThree(int a) { return a % -3; }
    public static int remSevenBy(int b) { return 7 % b; }
    public static int remNegSevenBy(int b) { return -7 % b; }
    public static int floorMod(int a, int b) { return ((a % b) + b) % b; }
    public static int divRemIdentity(int a, int b) { return (a / b) * b + (a % b); }
}
