// achates-fixture
// source: pitfall
// feature: PitUshrNegative
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:shift-masking@int, pitfall:shift-masking@long

package pitfall;

// Pitfall: `>>>` fills with zeros, `>>` with the sign bit. On a negative value they differ
// (-1 >>> 1 == MAX, -1 >> 1 == -1); `>>> 0` leaves a negative value unchanged. Rust has no `>>>`: it is a cast to unsigned.
public final class PitUshrNegative {
    public static int ushr(int x, int n) { return x >>> n; }
    public static int shr(int x, int n) { return x >> n; }
    public static int ushrOne(int x) { return x >>> 1; }
    public static int shrOne(int x) { return x >> 1; }
    public static int ushrZero(int x) { return x >>> 0; }
    public static int ushr31(int x) { return x >>> 31; }
    public static int shr31(int x) { return x >> 31; }
    public static int ushrMinusOneBy(int n) { return -1 >>> n; }
    public static int shrMinusOneBy(int n) { return -1 >> n; }
    public static long lushr(long x, int n) { return x >>> n; }
    public static long lshr(long x, int n) { return x >> n; }
    public static long lushrOne(long x) { return x >>> 1; }
    public static long lshrOne(long x) { return x >> 1; }
    public static long lushrZero(long x) { return x >>> 0; }
    public static long lushr63(long x) { return x >>> 63; }
    public static long lshr63(long x) { return x >> 63; }
    public static long lushrMinusOneBy(int n) { return -1L >>> n; }
    public static long lshrMinusOneBy(int n) { return -1L >> n; }
}
