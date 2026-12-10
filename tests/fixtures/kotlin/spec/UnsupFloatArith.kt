// achates-fixture
// source: jvm-spec
// feature: UnsupFloatArith
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec

// Twin of the Java file: `Float` arithmetic is `fadd`, `fsub`, `fmul`, `fdiv`, `fneg` on primitive floats. Every reason is FLOAT.
fun add(a: Float, b: Float): Float = a + b
fun sub(a: Float, b: Float): Float = a - b
fun mul(a: Float, b: Float): Float = a * b
fun div(a: Float, b: Float): Float = a / b
fun neg(a: Float): Float = -a
fun mulViaLocals(a: Int, b: Int): Int {
    val x = a.toFloat()
    val y = b.toFloat()
    return (x * y).toInt()
}
fun sumViaLocals(a: Int, b: Int): Int {
    val x = a.toFloat()
    val y = b.toFloat()
    return (x + y).toInt()
}
