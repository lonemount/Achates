// achates-fixture
// source: jvm-spec
// feature: CallCalleeThrows
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: div(II)I
// method: viaCall(II)I
// method: viaTwo(II)I
// method: guarded(II)I
// method: divLong(JJ)J
// method: viaLong(JJ)J
// method: deep(I)I
// bound: n in -3..200

package spec

// Twin of the Java file: a callee that throws ArithmeticException (division by zero) through one, two and `n` frames.
fun div(a: Int, b: Int): Int = a / b
fun viaCall(a: Int, b: Int): Int = div(a, b) + 7
fun viaTwo(a: Int, b: Int): Int = viaCall(a, b) * 2

fun guarded(a: Int, b: Int): Int {
    if (a > 0) return div(a, b)
    return a
}

fun divLong(a: Long, b: Long): Long = a / b
fun viaLong(a: Long, b: Long): Long = divLong(a, b) - 1L

fun deep(n: Int): Int {
    if (n <= 0) return 10 / n
    return deep(n - 1) + 1
}
