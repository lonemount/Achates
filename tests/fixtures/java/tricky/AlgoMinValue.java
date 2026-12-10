// achates-fixture
// source: tricky-source
// feature: AlgoMinValue
// compilers: javac, ecj
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-min-value, corner:min-div-minus-one@int, corner:min-div-minus-one@long, corner:divide-by-zero@int, corner:divide-by-zero@long, corner:shift-count-over-width@int, corner:shift-count-over-width@long, pitfall:remainder-sign@int, pitfall:remainder-sign@long, pitfall:shift-masking@int, pitfall:shift-masking@long, pitfall:overflow@int, pitfall:overflow@long

package tricky;

// Theorem targets at `Integer.MIN_VALUE` and `Long.MIN_VALUE` (M8-F1). Negation and `Math.abs` wrap (`-MIN == MIN`,
// `abs(MIN) == MIN`, JLS 15.15.4 and `Math.abs`'s documentation); `idiv`/`ldiv` of `MIN` by -1 gives `MIN` and does not throw, and
// `irem`/`lrem` of `MIN` by -1 gives 0 (JVMS 6.5, `idiv`); a zero divisor throws ArithmeticException; the remainder keeps the
// dividend's sign; a shift uses the low five bits (int) or six bits (long) of the count (JVMS `ishl`, `lshl`), so a count at or
// above the width is a count below it. `divMinusOne` has the constant divisor, `div`/`rem` the divisor as a parameter. A proof
// states, for example, that `absIsNegative(x)` is 1 exactly for `x == MIN_VALUE`, and that `shl(x, n) == shl(x, n & 31)`.
public final class AlgoMinValue {
    static int negInt(int x) {
        return -x;
    }
    static long negLong(long x) {
        return -x;
    }
    static int absInt(int x) {
        return Math.abs(x);
    }
    static long absLong(long x) {
        return Math.abs(x);
    }
    static int absManual(int x) {
        return x < 0 ? -x : x;
    }
    static int absIsNegative(int x) {
        return Math.abs(x) < 0 ? 1 : 0;
    }
    static int absIsNegativeLong(long x) {
        return Math.abs(x) < 0 ? 1 : 0;
    }
    static int negNegSame(int x) {
        return -(-x) == x ? 1 : 0;
    }
    static int divMinusOne(int x) {
        return x / -1;
    }
    static long divMinusOneLong(long x) {
        return x / -1L;
    }
    static int div(int x, int y) {
        return x / y;
    }
    static int rem(int x, int y) {
        return x % y;
    }
    static long divLong(long x, long y) {
        return x / y;
    }
    static long remLong(long x, long y) {
        return x % y;
    }
    static int divRemCheck(int x, int y) {
        return (x / y) * y + x % y;
    }
    static int shl(int x, int n) {
        return x << n;
    }
    static int shr(int x, int n) {
        return x >> n;
    }
    static int ushr(int x, int n) {
        return x >>> n;
    }
    static long shlLong(long x, int n) {
        return x << n;
    }
    static long shrLong(long x, int n) {
        return x >> n;
    }
    static long ushrLong(long x, int n) {
        return x >>> n;
    }
    static long shlByLong(long x, long n) {
        return x << n;
    }
    static int shlWide(int x) {
        return x << 32;
    }
    static long ushrWide(long x) {
        return x >>> 64;
    }
}
