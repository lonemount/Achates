// achates-fixture
// source: tricky-source
// feature: ShortCircuitAnd
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:short-circuit-and

package tricky

// Twin of the Java file: `&&` as a value (a branch that pushes 0 or 1) and as a condition (two jumps to the same target),
// with int and long operands.
fun both(a: Boolean, b: Boolean): Boolean = a && b
fun inRange(x: Int, lo: Int, hi: Int): Boolean = x >= lo && x <= hi
fun conditionAnd(a: Int, b: Int): Int {
    if (a > 0 && b > 0) return 1
    return 0
}
fun threeAnd(a: Int, b: Int, c: Int): Int {
    if (a != 0 && b != 0 && c != 0) return a + b + c
    return -1
}
fun longAnd(a: Long, b: Long): Boolean = a > 0 && b < 0
fun viaLocal(a: Int, b: Int): Boolean {
    val r = a == b && a != 0
    return r
}
fun loopCondition(a: Int): Int {
    var i = 0
    while (i < 20 && i * i < a) i++
    return i
}
fun negatedOperand(a: Boolean, b: Boolean): Int = if (a && !b) 7 else 9
