// achates-fixture
// source: pitfall
// feature: PitHexLiteralSign
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:hex-literal-sign@int, pitfall:hex-literal-sign@long

package pitfall;

// Pitfall: a hex literal without `L` is an int, and 0x80000000 and 0xFFFFFFFF are negative (MIN and -1).
// Used with a long, the int literal is sign-extended: `x & 0xFFFFFFFF` is `x & -1L`, not a 32-bit mask;
// `x & 0xFFFFFFFFL` is the mask. The methods with no parameter return the literals widened.
public final class PitHexLiteralSign {
    public static int xorAllOnes(int x) { return x ^ 0xFFFFFFFF; }
    public static int orMin(int x) { return x | 0x80000000; }
    public static int andMax(int x) { return x & 0x7FFFFFFF; }
    public static int addMinLiteral(int x) { return x + 0x80000000; }
    public static long andIntAllOnes(long x) { return x & 0xFFFFFFFF; }
    public static long andLongLow32(long x) { return x & 0xFFFFFFFFL; }
    public static long andIntMin(long x) { return x & 0x80000000; }
    public static long andLongBit31(long x) { return x & 0x80000000L; }
    public static long xorLongAllOnes(long x) { return x ^ 0xFFFFFFFFFFFFFFFFL; }
    public static long addLongMinLiteral(long x) { return x + 0x8000000000000000L; }
    public static long intAllOnesWidened() { return 0xFFFFFFFF; }
    public static long longLow32() { return 0xFFFFFFFFL; }
    public static long intMinWidened() { return 0x80000000; }
}
