// achates-fixture
// source: jvm-spec
// feature: BoolBranch
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: pick
// method: pickNot
// method: two
// method: passThroughIf
// method: loopWhile
// bound: n in -5..2000
// method: cmpInt
// method: cmpLong
// method: cmpMixed
// method: rangeCheck
// method: eitherNeg
// method: cond

package spec

// Twin of the Java file: a `Boolean` parameter as the condition of an `if`, of a `while`, and of `&&` and `||`; and a `Boolean`
// returned from a comparison of each width. Kotlin compares an `Int` with a `Long` through `compareTo` (`i2l` and `lcmp`), and
// does not allow `==` between the two, so `cmpMixed` uses `!=` on `a.toLong()`. `loopWhile` is bounded by `n`.
fun pick(b: Boolean, x: Int, y: Int): Int {
    if (b) return x
    return y
}
fun pickNot(b: Boolean, x: Int, y: Int): Int {
    if (!b) return x - 1
    return y + 1
}
fun two(a: Boolean, b: Boolean): Int {
    if (a) {
        if (b) return 11
        return 10
    }
    if (b) return 1
    return 0
}
fun passThroughIf(b: Boolean): Boolean {
    if (b) return true
    return false
}
fun loopWhile(up: Boolean, n: Int): Int {
    var s = 0
    var go = n > 0
    var i = 0
    while (go) {
        s += if (up) i else -i
        i++
        go = i < n
    }
    return s
}
fun cmpInt(a: Int, b: Int): Boolean = a < b
fun cmpLong(a: Long, b: Long): Boolean = a >= b
fun cmpMixed(a: Int, b: Long): Boolean = a.toLong() != b
fun rangeCheck(x: Int, lo: Int, hi: Int): Boolean = x >= lo && x < hi
fun eitherNeg(a: Int, b: Int): Boolean = a < 0 || b < 0
fun cond(b: Boolean, x: Long): Int = if (b && x > 0L) 1 else 2
