// achates-fixture
// source: tricky-source
// feature: KtRangeInExpr
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:range-in
// method: inLiteral
// method: notInLiteral
// method: inVariables
// method: notInVariables
// method: inLong
// method: notInLong
// method: flagsAdded
// method: andOfTwo

package tricky

// `x in 5..10` and `x !in a..b` used as expressions that have a `Boolean` value, not as the condition of an `if` or a `when`
// arm. kotlinc writes `5 <= x && x <= 10` (no `IntRange` object, no call) and leaves 0 or 1 on the stack, with the bounds
// evaluated first, once, in order, when they are not constants. `!in` negates the test. An empty range (`a > b`) has no
// member, so `x in a..b` is false and `x !in a..b` is true for every x.
fun inLiteral(x: Int): Boolean = x in 5..10
fun notInLiteral(x: Int): Boolean = x !in 5..10
fun inVariables(x: Int, a: Int, b: Int): Boolean = x in a..b
fun notInVariables(x: Int, a: Int, b: Int): Boolean = x !in a..b
fun inLong(x: Long, a: Long, b: Long): Boolean = x in a..b
fun notInLong(x: Long): Boolean = x !in -3L..4294967296L
// Two such values kept in locals, then used by `if`.
fun flagsAdded(x: Int, a: Int, b: Int): Int {
    val f = x in a..b
    val g = x !in 0..3
    return (if (f) 1 else 0) + (if (g) 2 else 0)
}
// Two range tests joined by `&&`, as a value.
fun andOfTwo(x: Int, y: Int): Boolean = x in 1..9 && y !in 1..9
