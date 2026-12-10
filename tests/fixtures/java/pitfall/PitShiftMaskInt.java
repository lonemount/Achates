// achates-fixture
// source: pitfall
// feature: PitShiftMaskInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:shift-masking@int, corner:shift-count-over-width@int

package pitfall;

// Pitfall and corner (JVMS 6.5 ishl, ishr, iushr): only the low 5 bits of the count are used.
// `x << 32 == x`, `x << 33 == x << 1`, `x << -1 == x << 31`. The Rust `<<` panics (debug) on a count >= 32.
// The constant-count methods keep the count in the bytecode (`bipush 32`): javac does not fold the mask.
public final class PitShiftMaskInt {
    public static int shl(int x, int n) { return x << n; }
    public static int shr(int x, int n) { return x >> n; }
    public static int ushr(int x, int n) { return x >>> n; }
    public static int shl32(int x) { return x << 32; }
    public static int shl33(int x) { return x << 33; }
    public static int shlNeg1(int x) { return x << -1; }
    public static int shr32(int x) { return x >> 32; }
    public static int shr33(int x) { return x >> 33; }
    public static int ushr32(int x) { return x >>> 32; }
    public static int ushr33(int x) { return x >>> 33; }
    public static int ushrNeg1(int x) { return x >>> -1; }
    public static int shl31(int x) { return x << 31; }
    public static int oneShlBy(int n) { return 1 << n; }
}
