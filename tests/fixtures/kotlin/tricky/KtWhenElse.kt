// achates-fixture
// source: tricky-source
// feature: KtWhenElse
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:when-int
// method: pick
// method: pickLong
// method: nested
// method: asArgument
// method: returnedInBranch

package tricky

// `when` as an expression: every path must give a value, so it ends in `else` (an `Int` subject has no exhaustive set of
// cases). The value is carried on the operand stack to the join, like a conditional expression's.
fun pick(x: Int): Int = when (x) {
    1 -> 10
    2 -> 20
    else -> 0
}
fun pickLong(x: Int): Long = when (x) {
    1 -> 10L
    2 -> 4294967296L
    else -> -1L
}
fun nested(a: Int, b: Int): Int = when (a) {
    0 -> when (b) {
        0 -> 1
        1 -> 2
        else -> 3
    }
    1 -> 4
    else -> 5
}
fun asArgument(x: Int): Int = 3 * when (x) {
    0 -> 1
    1 -> 2
    else -> 7
} + 1
// A branch that returns, so that it gives no value, beside branches that do.
fun returnedInBranch(x: Int): Int {
    val v = when (x) {
        0 -> return -100
        1 -> 5
        2 -> 6
        else -> 7
    }
    return v * 2
}
