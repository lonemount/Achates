// achates-fixture
// source: tricky-source
// feature: KtIfExpression
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@int, tricky:ternary@long
// method: abs
// method: maxOf3
// method: chained
// method: asStatement
// method: inCondition
// method: longIf
// method: noElseUnit

package tricky

// `if` as an expression: Kotlin has no `?:` of Java's, and `if (c) a else b` is the conditional. It nests, it is an operand
// of arithmetic, and a block arm gives the value of its last expression.
fun abs(x: Int): Int = if (x < 0) -x else x
fun maxOf3(a: Int, b: Int, c: Int): Int = if (a > b) (if (a > c) a else c) else (if (b > c) b else c)
fun chained(x: Int): Int = if (x < 0) -1 else if (x == 0) 0 else if (x < 10) 1 else 2
fun asStatement(x: Int): Int {
    var r = 0
    if (x > 5) r = 1 else r = 2
    if (x > 100) r += 10
    return r
}
fun inCondition(a: Int, b: Int): Int {
    if ((if (a > b) a else b) > 10) return 1
    return 0
}
fun longIf(a: Long, b: Long): Long = if (a > b) a - b else b - a
// Arms that are blocks: the value is the last expression of the block.
fun blockArms(x: Int): Int {
    val r = if (x > 0) {
        val t = x * 2
        t + 1
    } else {
        val t = -x
        t * 3
    }
    return r
}
fun noElseUnit(x: Int): Int {
    var r = x
    if (x > 3) {
        r += 1
    }
    return r
}
