// achates-fixture
// source: jvm-spec
// feature: ShiftConstCount
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:shift-count-over-width@int, corner:shift-count-over-width@long

package spec;

// Shifts by constant counts 0, 1, 31, 32, 33, 63, 64 and -1, for int (ishl ishr iushr) and long (lshl lshr lushr). The compiler
// does not fold the mask: a count of 32 on an int is emitted as bipush 32 and the machine masks it to 0. Method names are
// <i|l><shl|shr|ushr><count>.
public final class ShiftConstCount {
    static int ishl0(int x) { return x << 0; }
    static int ishl1(int x) { return x << 1; }
    static int ishl31(int x) { return x << 31; }
    static int ishl32(int x) { return x << 32; }
    static int ishl33(int x) { return x << 33; }
    static int ishl63(int x) { return x << 63; }
    static int ishl64(int x) { return x << 64; }
    static int ishlMinus1(int x) { return x << -1; }

    static int ishr0(int x) { return x >> 0; }
    static int ishr1(int x) { return x >> 1; }
    static int ishr31(int x) { return x >> 31; }
    static int ishr32(int x) { return x >> 32; }
    static int ishr33(int x) { return x >> 33; }
    static int ishr63(int x) { return x >> 63; }
    static int ishr64(int x) { return x >> 64; }
    static int ishrMinus1(int x) { return x >> -1; }

    static int iushr0(int x) { return x >>> 0; }
    static int iushr1(int x) { return x >>> 1; }
    static int iushr31(int x) { return x >>> 31; }
    static int iushr32(int x) { return x >>> 32; }
    static int iushr33(int x) { return x >>> 33; }
    static int iushr63(int x) { return x >>> 63; }
    static int iushr64(int x) { return x >>> 64; }
    static int iushrMinus1(int x) { return x >>> -1; }

    static long lshl0(long x) { return x << 0; }
    static long lshl1(long x) { return x << 1; }
    static long lshl31(long x) { return x << 31; }
    static long lshl32(long x) { return x << 32; }
    static long lshl33(long x) { return x << 33; }
    static long lshl63(long x) { return x << 63; }
    static long lshl64(long x) { return x << 64; }
    static long lshlMinus1(long x) { return x << -1; }

    static long lshr0(long x) { return x >> 0; }
    static long lshr1(long x) { return x >> 1; }
    static long lshr31(long x) { return x >> 31; }
    static long lshr32(long x) { return x >> 32; }
    static long lshr33(long x) { return x >> 33; }
    static long lshr63(long x) { return x >> 63; }
    static long lshr64(long x) { return x >> 64; }
    static long lshrMinus1(long x) { return x >> -1; }

    static long lushr0(long x) { return x >>> 0; }
    static long lushr1(long x) { return x >>> 1; }
    static long lushr31(long x) { return x >>> 31; }
    static long lushr32(long x) { return x >>> 32; }
    static long lushr33(long x) { return x >>> 33; }
    static long lushr63(long x) { return x >>> 63; }
    static long lushr64(long x) { return x >>> 64; }
    static long lushrMinus1(long x) { return x >>> -1; }
}
