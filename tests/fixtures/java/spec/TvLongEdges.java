// achates-fixture
// source: jvm-spec
// feature: TvLongEdges
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-long-edges, corner:tv-narrowing

package spec;

// Translation validation (M12-F1): the long operations at their edge values: Long.MIN_VALUE under negation, division and remainder by -1, shifts
// at and above 64 (the count is an int, masked with 0x3f), l2i and i2l at the ends, and lcmp through every comparison.
public final class TvLongEdges {
    static long add(long a, long b) { return a + b; }
    static long sub(long a, long b) { return a - b; }
    static long mul(long a, long b) { return a * b; }
    static long neg(long a) { return -a; }
    static long div(long a, long b) { return a / b; }
    static long rem(long a, long b) { return a % b; }
    static long divM1(long a) { return a / -1L; }
    static long remM1(long a) { return a % -1L; }
    static long and(long a, long b) { return a & b; }
    static long or(long a, long b) { return a | b; }
    static long xor(long a, long b) { return a ^ b; }
    static long shl(long a, int n) { return a << n; }
    static long shr(long a, int n) { return a >> n; }
    static long ushr(long a, int n) { return a >>> n; }
    static long shl64(long a) { return a << 64; }
    static long shr65(long a) { return a >> 65; }
    static long shlByLong(long a, long n) { return a << n; }
    static long ushrByLong(long a, long n) { return a >>> n; }
    static int l2i(long a) { return (int) a; }
    static long i2l(int a) { return a; }
    static long i2lUnsigned(int a) { return a & 0xFFFFFFFFL; }
    static boolean lt(long a, long b) { return a < b; }
    static boolean le(long a, long b) { return a <= b; }
    static boolean gt(long a, long b) { return a > b; }
    static boolean ge(long a, long b) { return a >= b; }
    static boolean eq(long a, long b) { return a == b; }
    static boolean ne(long a, long b) { return a != b; }
    static int compare(long a, long b) { return a < b ? -1 : (a == b ? 0 : 1); }
    static boolean highBitsNonZero(long a) { return a != (int) a; }
}
