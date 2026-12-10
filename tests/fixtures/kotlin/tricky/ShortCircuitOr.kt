// achates-fixture
// source: tricky-source
// feature: ShortCircuitOr
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:short-circuit-or

package tricky

// Twin of the Java file: `||` as a value and as a condition, with int and long operands.
fun either(a: Boolean, b: Boolean): Boolean = a || b
fun outOfRange(x: Int, lo: Int, hi: Int): Boolean = x < lo || x > hi
fun conditionOr(a: Int, b: Int): Int {
    if (a > 0 || b > 0) return 1
    return 0
}
fun threeOr(a: Int, b: Int, c: Int): Int {
    if (a == 0 || b == 0 || c == 0) return -1
    return a + b + c
}
fun longOr(a: Long, b: Long): Boolean = a == 0L || b == 0L
fun viaLocal(a: Int, b: Int): Boolean {
    val r = a < b || a == 0
    return r
}
fun loopCondition(a: Int): Int {
    var i = 0
    while (i < 5 || i * i < a && i < 30) i++
    return i
}
fun negatedOperand(a: Boolean, b: Boolean): Int = if (a || !b) 7 else 9
