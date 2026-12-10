// achates-fixture
// source: tricky-source
// feature: KtNamedArgs
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:named-args
// method: namedReorder
// method: namedMixed
// method: namedEvalOrder
// method: namedEvalOrderSecond
// method: namedLong
// method: tick
// method: weigh
// method: scale

package tricky

// Named arguments are resolved by the compiler: the call is an ordinary `invokestatic` of the callee with its arguments in the
// callee's order. What the program can see is the order in which the argument expressions run, and Kotlin runs them in the order in
// which they are written at the call, not in the order of the parameters (Kotlin language specification, "Function calls": named
// arguments are evaluated in the order of the call). kotlinc keeps the values of the reordered arguments in temporaries so that the
// call has them in the callee's order. `tick` writes the array it is given and returns what it wrote, so the order shows in both the
// array at return and the result. All methods are ACCEPT: the calls are M4's (a callee with a summary, scalar arguments, the array
// passed in separate calls and never twice in one).
fun weigh(a: Int, b: Int, c: Int): Int = a - b * 2 + c * 3

fun tick(t: IntArray, v: Int): Int {
    t[0] = t[0] * 10 + v
    return t[0]
}

fun namedReorder(x: Int, y: Int, z: Int): Int = weigh(c = x, a = y, b = z)

fun namedMixed(x: Int, y: Int, z: Int): Int = weigh(x, c = y, b = z)

fun namedEvalOrder(t: IntArray): Int = weigh(c = tick(t, 1), a = tick(t, 2), b = tick(t, 3))

fun namedEvalOrderSecond(t: IntArray): Int = weigh(tick(t, 4), c = tick(t, 5), b = tick(t, 6))

fun namedLong(x: Long, k: Int): Long = scale(factor = k, value = x)

fun scale(value: Long, factor: Int): Long = value * factor
