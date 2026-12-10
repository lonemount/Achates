// achates-fixture
// source: jvm-spec
// feature: UnsupDoubleArith
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec

// Twin of the Java file: `Double` arithmetic is `dadd`, `dsub`, `dmul`, `ddiv`, `drem`, `dneg`. Every reason is FLOAT.
fun add(a: Double, b: Double): Double = a + b
fun sub(a: Double, b: Double): Double = a - b
fun mul(a: Double, b: Double): Double = a * b
fun div(a: Double, b: Double): Double = a / b
fun rem(a: Double, b: Double): Double = a % b
fun neg(a: Double): Double = -a
fun divViaLocals(a: Long, b: Long): Long {
    val x = a.toDouble()
    val y = b.toDouble()
    return (x / y).toLong()
}
fun addViaLocals(a: Int, b: Int): Int {
    val x = a.toDouble()
    val y = b.toDouble()
    return (x + y).toInt()
}
