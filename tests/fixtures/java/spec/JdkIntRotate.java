// achates-fixture
// source: jvm-spec
// feature: JdkIntRotate
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `Integer.rotateLeft(II)I` and `Integer.rotateRight(II)I` (docs/ir-spec.md 7.2 E1; docs/naming.md). The distance uses only its low
// five bits, like the shift operators of JVMS 6.5 `ishl`, and may be negative: rotating left by -1 is rotating left by 31, which is
// rotating right by 1; a distance of 32 is 0; 33 is 1. The edge inputs of the harness reach 0, 1, -1, `MIN` and `MAX` as distance;
// `rotateBy31` ... `rotateBy33` and `rotateSweep` (distances -3 ... 69 in a loop, so 32 and 64 and 65 appear) reach the rest.
// `roundTrip` rotates left and back by the same distance: it returns its input for every distance, whatever its low bits.
public final class JdkIntRotate {
    static int rotl(int x, int d) { return Integer.rotateLeft(x, d); }
    static int rotr(int x, int d) { return Integer.rotateRight(x, d); }
    static int rotateBy0(int x) { return Integer.rotateLeft(x, 0) + Integer.rotateRight(x, 0); }
    static int rotateBy1(int x) { return Integer.rotateLeft(x, 1) ^ Integer.rotateRight(x, 1); }
    static int rotateBy31(int x) { return Integer.rotateLeft(x, 31) ^ Integer.rotateRight(x, 31); }
    static int rotateBy32(int x) { return Integer.rotateLeft(x, 32) + Integer.rotateRight(x, 32); }
    static int rotateBy33(int x) { return Integer.rotateLeft(x, 33) ^ Integer.rotateRight(x, 33); }
    static int rotateByMinusOne(int x) { return Integer.rotateLeft(x, -1) ^ Integer.rotateRight(x, -1); }
    static int rotateByMin(int x) { return Integer.rotateLeft(x, Integer.MIN_VALUE) + Integer.rotateRight(x, Integer.MIN_VALUE); }
    static int rotateByMax(int x) { return Integer.rotateLeft(x, Integer.MAX_VALUE) ^ Integer.rotateRight(x, Integer.MAX_VALUE); }
    static int roundTrip(int x, int d) { return Integer.rotateRight(Integer.rotateLeft(x, d), d); }
    static int rotateSweep(int x) {
        int s = 0;
        for (int d = -3; d < 70; d++) { s = (s * 31) + Integer.rotateLeft(x, d) + Integer.rotateRight(x, d); }
        return s;
    }
}
