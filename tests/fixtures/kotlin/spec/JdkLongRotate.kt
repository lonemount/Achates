// achates-fixture
// source: jvm-spec
// feature: JdkLongRotate
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Long.rotateLeft(JI)J` and `Long.rotateRight(JI)J` (docs/ir-spec.md 7.2 E1), distance modulo 64.
fun rotl(x: Long, d: Int): Long = java.lang.Long.rotateLeft(x, d)

fun rotr(x: Long, d: Int): Long = java.lang.Long.rotateRight(x, d)

fun rotateBy0(x: Long): Long = java.lang.Long.rotateLeft(x, 0) + java.lang.Long.rotateRight(x, 0)

fun rotateBy1(x: Long): Long = java.lang.Long.rotateLeft(x, 1) xor java.lang.Long.rotateRight(x, 1)

fun rotateBy32(x: Long): Long = java.lang.Long.rotateLeft(x, 32) + java.lang.Long.rotateRight(x, 32)

fun rotateBy63(x: Long): Long = java.lang.Long.rotateLeft(x, 63) xor java.lang.Long.rotateRight(x, 63)

fun rotateBy64(x: Long): Long = java.lang.Long.rotateLeft(x, 64) + java.lang.Long.rotateRight(x, 64)

fun rotateBy65(x: Long): Long = java.lang.Long.rotateLeft(x, 65) xor java.lang.Long.rotateRight(x, 65)

fun rotateByMinusOne(x: Long): Long = java.lang.Long.rotateLeft(x, -1) xor java.lang.Long.rotateRight(x, -1)

fun rotateByMin(x: Long): Long = java.lang.Long.rotateLeft(x, Int.MIN_VALUE) + java.lang.Long.rotateRight(x, Int.MIN_VALUE)

fun rotateByMax(x: Long): Long = java.lang.Long.rotateLeft(x, Int.MAX_VALUE) xor java.lang.Long.rotateRight(x, Int.MAX_VALUE)

fun roundTrip(x: Long, d: Int): Long = java.lang.Long.rotateRight(java.lang.Long.rotateLeft(x, d), d)

fun rotateSweep(x: Long): Long {
    var s = 0L
    for (d in -3 until 134) {
        s = (s * 31L) + java.lang.Long.rotateLeft(x, d) + java.lang.Long.rotateRight(x, d)
    }
    return s
}
