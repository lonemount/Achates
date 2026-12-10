// achates-fixture
// source: jvm-spec
// feature: StackPop
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: bump
// method: bumpLong
// method: quot
// method: quotLong
// method: popInt
// method: popLong
// method: discardDiv
// method: discardDivLong
// method: popTwice
// method: popMixed
// method: popAmongLive
// method: popInLoop
// bound: n in -5..2000

package spec

// Twin of the Java file: a call used as a statement leaves its result on the stack and kotlinc drops it: `pop` for an `Int`,
// `pop2` for a `Long`. The call still happens, so `discardDiv` throws for a zero divisor although the quotient is not used.
fun bump(x: Int): Int = x * 3 + 1
fun bumpLong(x: Long): Long = x * 3L + 1L
fun quot(a: Int, b: Int): Int = a / b
fun quotLong(a: Long, b: Long): Long = a / b
fun popInt(x: Int): Int {
    bump(x)
    return x
}
fun popLong(x: Long): Long {
    bumpLong(x)
    return x
}
fun discardDiv(a: Int, b: Int): Int {
    quot(a, b)
    return a
}
fun discardDivLong(a: Long, b: Long): Long {
    quotLong(a, b)
    return a
}
fun popTwice(x: Int): Int {
    bump(x)
    bump(x + 1)
    return x + 2
}
fun popMixed(x: Int, y: Long): Int {
    bump(x)
    bumpLong(y)
    return x - 1
}
fun popAmongLive(x: Int, y: Long): Long {
    val keep = y + x
    val r = keep + bump(x).toLong()
    bumpLong(keep)
    bump(keep.toInt())
    return r + keep
}
fun popInLoop(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        bump(i)
        bumpLong(i.toLong())
        s += i
    }
    return s
}
