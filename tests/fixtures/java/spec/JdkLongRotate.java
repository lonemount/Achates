// achates-fixture
// source: jvm-spec
// feature: JdkLongRotate
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `Long.rotateLeft(JI)J` and `Long.rotateRight(JI)J` (docs/ir-spec.md 7.2 E1; docs/naming.md). The distance is an `int` and uses
// only its low six bits (JVMS 6.5 `lshl`): 64 is 0, 65 is 1, -1 is 63. `rotateBy32` swaps the two words. The harness reaches 0, 1,
// -1, `MIN` and `MAX` as distance; the constant forms and `rotateSweep` (distances -3 ... 133, so 63, 64, 65 and 128 appear) reach the rest.
public final class JdkLongRotate {
    static long rotl(long x, int d) { return Long.rotateLeft(x, d); }
    static long rotr(long x, int d) { return Long.rotateRight(x, d); }
    static long rotateBy0(long x) { return Long.rotateLeft(x, 0) + Long.rotateRight(x, 0); }
    static long rotateBy1(long x) { return Long.rotateLeft(x, 1) ^ Long.rotateRight(x, 1); }
    static long rotateBy32(long x) { return Long.rotateLeft(x, 32) + Long.rotateRight(x, 32); }
    static long rotateBy63(long x) { return Long.rotateLeft(x, 63) ^ Long.rotateRight(x, 63); }
    static long rotateBy64(long x) { return Long.rotateLeft(x, 64) + Long.rotateRight(x, 64); }
    static long rotateBy65(long x) { return Long.rotateLeft(x, 65) ^ Long.rotateRight(x, 65); }
    static long rotateByMinusOne(long x) { return Long.rotateLeft(x, -1) ^ Long.rotateRight(x, -1); }
    static long rotateByMin(long x) { return Long.rotateLeft(x, Integer.MIN_VALUE) + Long.rotateRight(x, Integer.MIN_VALUE); }
    static long rotateByMax(long x) { return Long.rotateLeft(x, Integer.MAX_VALUE) ^ Long.rotateRight(x, Integer.MAX_VALUE); }
    static long roundTrip(long x, int d) { return Long.rotateRight(Long.rotateLeft(x, d), d); }
    static long rotateSweep(long x) {
        long s = 0L;
        for (int d = -3; d < 134; d++) { s = (s * 31L) + Long.rotateLeft(x, d) + Long.rotateRight(x, d); }
        return s;
    }
}
