// achates-fixture
// source: tricky-source
// feature: TernaryInCondition
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@int

package tricky

// Twin of the Java file: an `if` expression as an operand of the comparison that is itself a condition, and an `if`
// expression of booleans as a condition. (`i < (if …)` would parse as a generic call in Kotlin, so the loop tests read
// `(if …) > i`.)
fun operandOfIf(a: Int, b: Int, c: Int): Int {
    if ((if (a > 0) b else c) > 10) return 1
    return 0
}
fun booleanArms(f: Boolean, a: Int, b: Int): Int {
    if (if (f) a > b else b > a) return a
    return b
}
fun minNegative(a: Int, b: Int): Int = if ((if (a < b) a else b) < 0) 1 else 2
fun insideLoopTest(n: Int): Int {
    var s = 0
    var i = 0
    while (i < 10) {
        if ((if (n > 0) n else 5) > i) s++
        i++
    }
    return s
}
fun bothSides(a: Int, b: Int, c: Int, d: Int): Int =
    if ((if (a > b) a else b) == (if (c > d) c else d)) 1 else 0
fun whileTest(a: Int): Int {
    var i = 0
    while ((if (a > 20) 20 else 7) > i) i++
    return i
}
