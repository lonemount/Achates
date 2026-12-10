// achates-fixture
// source: promoted:review-M1-S1
// feature: DivKept
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
package review;

// Reviewer fixture (M1-S1): a check.divisor is never dropped and a long divisor is tested at its own width (docs/ir-spec.md
// 3.3, L4, L9, section 5.3). The quotient of `unusedQuotient` is stored and never read, and the two divisions of `twoDead`
// feed dead locals: a lifter or emitter that drops a dead store takes the check with it, and the JVM still throws at b = 0.
// `byTwoPow32`, `remTwoPow32` and `byShiftedHigh` divide by longs whose low 32 bits are zero: a divisor test on the low half
// (mutation/catalog.toml `rt-checkdivisor-low32`) throws where the JVM divides (y = 1 gives 2^32), and the differential tier
// must see it. `sameTwice` and `chainDiv` pin one check per division instruction and the order of the checks.
public class DivKept {
    public static int unusedQuotient(int a, int b) { int t = a / b; return a; }
    public static long unusedRemainder(long a, long b) { long t = a % b; return a; }
    public static int twoDead(int a, int b, int c) { int t = a / b; int u = a % c; return a; }
    public static long byTwoPow32(long x) { return x / 4294967296L; }
    public static long remTwoPow32(long x) { return x % 4294967296L; }
    public static long byShiftedHigh(long x, long y) { return x / (y << 32); }
    public static long remShiftedHigh(long x, long y) { return x % (y << 32); }
    public static long byOrHigh(long x, long y) { return x / (y | 4294967296L); }
    public static int byWidenedHigh(int x, long y) { return (int) ((long) x / (y << 32)); }
    public static int sameTwice(int a, int b) { return a / b + a % b; }
    public static long chainDiv(long a, long b, int c) { return (a / b) / (long) c; }
    public static int deadAfterLive(int a, int b, int c) { int q = a / b; int dead = q / c; return q; }
}
