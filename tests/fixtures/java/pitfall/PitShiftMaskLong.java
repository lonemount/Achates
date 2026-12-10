// achates-fixture
// source: pitfall
// feature: PitShiftMaskLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:shift-masking@long, corner:shift-count-over-width@long

package pitfall;

// Pitfall and corner (JVMS 6.5 lshl, lshr, lushr): only the low 6 bits of the count are used.
// `x << 64 == x`, `x << 65 == x << 1`, `x << -1 == x << 63`. The count of a long shift is an int.
public final class PitShiftMaskLong {
    public static long shl(long x, int n) { return x << n; }
    public static long shr(long x, int n) { return x >> n; }
    public static long ushr(long x, int n) { return x >>> n; }
    public static long shl32(long x) { return x << 32; }
    public static long shl64(long x) { return x << 64; }
    public static long shl65(long x) { return x << 65; }
    public static long shlNeg1(long x) { return x << -1; }
    public static long shr64(long x) { return x >> 64; }
    public static long shr65(long x) { return x >> 65; }
    public static long ushr64(long x) { return x >>> 64; }
    public static long ushr65(long x) { return x >>> 65; }
    public static long ushrNeg1(long x) { return x >>> -1; }
    public static long shl63(long x) { return x << 63; }
    public static long oneShlBy(int n) { return 1L << n; }
}
