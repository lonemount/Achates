// achates-fixture
// source: pitfall
// feature: PitShiftLongCount
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:shift-masking@int, pitfall:shift-masking@long

package pitfall;

// Pitfall: the type of a shift is the promoted type of the left operand; the count is converted on its own.
// `int << long` is `l2i` of the count, then `ishl` (masked to 5 bits): a count of 2^32 + 1 acts as 1.
// A constant long count is folded by javac (`x << 4294967297L` becomes `x << 1`), so the high-bit cases use a variable count.
// `long << int` is `lshl` (masked to 6 bits); `long << long` is `l2i`, then `lshl`.
public final class PitShiftLongCount {
    public static int intShlLong(int x, long n) { return x << n; }
    public static int intShrLong(int x, long n) { return x >> n; }
    public static int intUshrLong(int x, long n) { return x >>> n; }
    public static long longShlInt(long x, int n) { return x << n; }
    public static long longShlLong(long x, long n) { return x << n; }
    public static long longShrLong(long x, long n) { return x >> n; }
    public static long longUshrLong(long x, long n) { return x >>> n; }
    public static int intShlHighBit(int x, long n) { return x << (n | 4294967296L); }
    public static long longShlHighBit(long x, long n) { return x << (n | 4294967296L); }
    public static int intShlSignBit(int x, long n) { return x << (n ^ Long.MIN_VALUE); }
}
