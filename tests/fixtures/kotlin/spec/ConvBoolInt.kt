// achates-fixture
// source: jvm-spec
// feature: ConvBoolInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: a `Boolean` is the int 0 or 1 at the descriptor (`Z`), converted by the model at the boundary (D10).
// `if (b) 1 else 0` and `x != 0` are branches, so the entry waits for the comparison group.
fun toInt(b: Boolean): Int = if (b) 1 else 0
fun nonZero(x: Int): Boolean = x != 0
fun roundTrip(x: Int): Int {
    val b = x != 0
    return if (b) 1 else 0
}
fun roundTripBool(b: Boolean): Boolean {
    val i = if (b) 1 else 0
    return i != 0
}
fun boolPlus(a: Boolean, b: Boolean): Int = (if (a) 1 else 0) + (if (b) 1 else 0)
fun weighted(a: Boolean, b: Boolean, c: Boolean): Int = (if (a) 4 else 0) or (if (b) 2 else 0) or (if (c) 1 else 0)
fun toLong(b: Boolean): Long = if (b) 1L else 0L
fun isNeg(x: Long): Boolean = x < 0L
fun sameSign(a: Int, b: Int): Boolean = (a < 0) == (b < 0)
fun xorBool(a: Boolean, b: Boolean): Boolean = a xor b
fun notBool(a: Boolean): Boolean = !a
fun implies(a: Boolean, b: Boolean): Boolean = !a || b
fun bitSet(x: Int, k: Int): Boolean = ((x shr k) and 1) != 0
fun countTrue(a: Int, b: Int, c: Int): Int {
    val x = a > 0
    val y = b > 0
    val z = c > 0
    return (if (x) 1 else 0) + (if (y) 1 else 0) + (if (z) 1 else 0)
}
