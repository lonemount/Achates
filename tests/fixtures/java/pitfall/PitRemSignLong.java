// achates-fixture
// source: pitfall
// feature: PitRemSignLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:remainder-sign@long

package pitfall;

// Pitfall: long `%` takes the sign of the dividend.
public final class PitRemSignLong {
    public static long rem(long a, long b) { return a % b; }
    public static long remByThree(long a) { return a % 3L; }
    public static long remByNegThree(long a) { return a % -3L; }
    public static long remSevenBy(long b) { return 7L % b; }
    public static long remNegSevenBy(long b) { return -7L % b; }
    public static long floorMod(long a, long b) { return ((a % b) + b) % b; }
    public static long divRemIdentity(long a, long b) { return (a / b) * b + (a % b); }
}
