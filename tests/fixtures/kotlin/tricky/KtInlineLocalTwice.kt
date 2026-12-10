// achates-fixture
// source: tricky-source
// feature: KtInlineLocalTwice
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:inline-fun
// method: twiceInOne
// method: threeInOne
// method: longTwice
// method: branchTwice
// method: nestedArgument

package tricky

// A user `inline fun` that has locals of its own, called twice (or more) in one expression. Each inlined copy of the body
// stores its arguments in fresh slots and keeps its own `t`, `u` and `$i$f$name`. The two copies have the same names for
// different slots, and the second call starts while the first call's result is on the operand stack, so the locals of the
// second copy sit above a stack that is not empty. Straight-line arithmetic: no call, no object.
inline fun scramble(a: Int): Int {
    val t = a * 3
    val u = t xor (t shr 2)
    return u + t
}
inline fun spread(a: Long): Long {
    val t = a * 31L
    return t xor (t ushr 7)
}
inline fun clampAdd(a: Int, b: Int): Int {
    val s = a + b
    return if (s < 0) 0 else s
}
fun twiceInOne(x: Int): Int = scramble(x) + scramble(x + 1)
fun threeInOne(a: Int, b: Int): Int = scramble(a) * scramble(b) - scramble(a + b)
fun longTwice(a: Long, b: Long): Long = spread(a) + spread(b) * 3L
// The body of `clampAdd` has a branch; the function has two copies of it, so two sets of labels in one expression.
fun branchTwice(a: Int, b: Int): Int = clampAdd(a, b) - clampAdd(b, -a)
fun nestedArgument(a: Int, b: Int): Int = clampAdd(scramble(a), scramble(b)) + scramble(a - b)
