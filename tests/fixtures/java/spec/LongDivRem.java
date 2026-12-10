// achates-fixture
// source: jvm-spec
// feature: LongDivRem
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@long

package spec;

// ldiv and lrem on long, including a zero divisor and MIN / -1 (wraps to MIN, no exception; MIN % -1 is 0).
public final class LongDivRem {
    static long div(long a, long b) { return a / b; }
    static long rem(long a, long b) { return a % b; }
    static long divConst(long a) { return a / 7L; }
    static long remConst(long a) { return a % 7L; }
    static long divMinusOne(long a) { return a / -1L; }
    static long remMinusOne(long a) { return a % -1L; }
    static long divZero(long a) { return a / 0L; }
    static long remZero(long a) { return a % 0L; }
}
