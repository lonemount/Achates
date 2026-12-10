// achates-fixture
// source: jvm-spec
// feature: JdkIntRotate
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Integer.rotateLeft(II)I` and `Integer.rotateRight(II)I` (docs/ir-spec.md 7.2 E1), distance taken
// modulo 32, negative distances included.
fun rotl(x: Int, d: Int): Int = Integer.rotateLeft(x, d)

fun rotr(x: Int, d: Int): Int = Integer.rotateRight(x, d)

fun rotateBy0(x: Int): Int = Integer.rotateLeft(x, 0) + Integer.rotateRight(x, 0)

fun rotateBy1(x: Int): Int = Integer.rotateLeft(x, 1) xor Integer.rotateRight(x, 1)

fun rotateBy31(x: Int): Int = Integer.rotateLeft(x, 31) xor Integer.rotateRight(x, 31)

fun rotateBy32(x: Int): Int = Integer.rotateLeft(x, 32) + Integer.rotateRight(x, 32)

fun rotateBy33(x: Int): Int = Integer.rotateLeft(x, 33) xor Integer.rotateRight(x, 33)

fun rotateByMinusOne(x: Int): Int = Integer.rotateLeft(x, -1) xor Integer.rotateRight(x, -1)

fun rotateByMin(x: Int): Int = Integer.rotateLeft(x, Int.MIN_VALUE) + Integer.rotateRight(x, Int.MIN_VALUE)

fun rotateByMax(x: Int): Int = Integer.rotateLeft(x, Int.MAX_VALUE) xor Integer.rotateRight(x, Int.MAX_VALUE)

fun roundTrip(x: Int, d: Int): Int = Integer.rotateRight(Integer.rotateLeft(x, d), d)

fun rotateSweep(x: Int): Int {
    var s = 0
    for (d in -3 until 70) {
        s = (s * 31) + Integer.rotateLeft(x, d) + Integer.rotateRight(x, d)
    }
    return s
}
