// achates-fixture
// source: tricky-source
// feature: NonShortCircuit
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:non-short-circuit

package tricky

// Twin of the Java file: `and`, `or` and `xor` on booleans evaluate both operands. The side effects (`i++`) show it: after
// `(i++ > 0) and (i++ > 0)`, i has grown by 2 whatever the first test said. The operators are iand, ior, ixor on 0 or 1.
fun and(a: Boolean, b: Boolean): Boolean = a and b
fun or(a: Boolean, b: Boolean): Boolean = a or b
fun xor(a: Boolean, b: Boolean): Boolean = a xor b
fun bothPositive(x: Int, y: Int): Boolean = (x > 0) and (y > 0)
fun anyNegative(x: Int, y: Int): Boolean = (x < 0) or (y < 0)
fun effectAnd(x: Int): Int {
    var i = x
    val r = (i++ > 0) and (i++ > 0)
    return if (r) i else -i
}
fun effectOr(x: Int): Int {
    var i = x
    val r = (i++ > 0) or (i++ > 0)
    return if (r) i else -i
}
fun andAssign(a: Boolean, x: Int): Boolean {
    var r = a
    r = r and (x > 3)
    r = r or (x < -3)
    return r
}
