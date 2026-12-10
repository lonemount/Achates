// achates-fixture
// source: tricky-source
// feature: TrickyCompoundLongInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:compound-widening@int, tricky:compound-widening@long

package tricky

// Twin of the Java file. Kotlin has no `i += l` for an `Int` `i` and a `Long` `l` (the sum is a `Long`, which does not
// assign to an `Int`), so the narrowing the Java compilers add by themselves is written: `i = (i + l).toInt()`, which is
// i2l, ladd, l2i, the instructions javac writes for `i += l` (JLS 15.26.2). `l += i` is allowed (`Long.plus(Int)`) and widens
// `i` only. The bit operators take `Long` operands only, so `i` is widened by hand. No branch, no call: straight-line code.
fun addLongToInt(i: Int, l: Long): Int = (i + l).toInt()
fun addIntToLong(l: Long, i: Int): Long {
    var r = l
    r += i
    return r
}
fun subLongFromInt(i: Int, l: Long): Int = (i - l).toInt()
fun mulByLong(i: Int, l: Long): Int = (i * l).toInt()
fun divByLong(i: Int, l: Long): Int = (i / l).toInt()
fun remByLong(i: Int, l: Long): Int = (i % l).toInt()
fun andLong(i: Int, l: Long): Int = (i.toLong() and l).toInt()
fun orLong(i: Int, l: Long): Int = (i.toLong() or l).toInt()
fun xorLong(i: Int, l: Long): Int = (i.toLong() xor l).toInt()
fun chain(i: Int, l: Long, j: Int): Int = (i + (l + j)).toInt()
fun intOperandsWiden(l: Long, a: Int, b: Int): Long {
    var r = l
    r += a * b
    return r
}
fun longMulInt(l: Long, i: Int): Long {
    var r = l
    r *= i
    return r
}
fun longXorInt(l: Long, i: Int): Long = l xor i.toLong()
