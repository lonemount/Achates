// achates-fixture
// source: tricky-source
// feature: TrickyIncDec
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:inc-dec-value@int, tricky:inc-dec-value@long

package tricky

// Twin of the Java file. `x++` and `++x` used as values. A post-increment yields the old value, a pre-increment the new one;
// `x = x++` leaves `x` as it was, and `x = x++ + ++x` reads x, adds 1 and stores, adds 1 again, then stores the sum. Kotlin has
// no chained assignment and no assignment as a value, so `multiAssign` and `compoundValue` write the statements apart; kotlinc
// writes `iinc` and no branch.
fun selfInc(x: Int): Int {
    var r = x
    r = r++ + ++r
    return r
}
fun postAsValue(x: Int): Int {
    var r = x
    val y = r++
    return y * 1000 + r
}
fun preAsValue(x: Int): Int {
    var r = x
    val y = ++r
    return y * 1000 + r
}
fun postDec(x: Int): Int {
    var r = x
    val y = r--
    return y * 1000 + r
}
fun preDec(x: Int): Int {
    var r = x
    val y = --r
    return y + r
}
fun mixed(x: Int): Int {
    var r = x
    return r++ * 2 + --r * 3 + r
}
fun assignInc(x: Int): Int {
    var r = x
    r = r++
    return r
}
fun chainedInc(x: Int): Int {
    var r = x
    val y = r++ + r++ + r++
    return y + r
}
fun overflowInc(x: Int): Int {
    var r = x
    return ++r
}
fun compoundValue(x: Int): Int {
    var r = x
    r += 3
    val y = r * 2
    r -= 1
    val z = r + y
    return z
}
fun multiAssign(x: Int): Int {
    var r = x
    val b = r++
    val a = b
    return a + b + r
}
fun namesLikeTemporaries(a: Int): Int {
    var s0 = a
    val t1 = s0++ + s0
    return t1 * 10 + s0
}
fun longInc(x: Long): Long {
    var r = x
    val y = r++
    val z = ++r
    return y * 10 + z
}
fun longDec(x: Long): Long {
    var r = x
    val y = r-- - --r
    return y
}
