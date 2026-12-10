// achates-fixture
// source: tricky-source
// feature: TrickyCompoundShift
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:compound-shift@int, tricky:compound-shift@long

package tricky

// Twin of the Java file. Kotlin has no `<<=`, `>>=` or `>>>=`: `x = x shl n` is the same shift. The count is masked to 5 bits
// for an Int and 6 for a Long (the JVM does it; Kotlin's `shl` takes an `Int` count), and a `Long` count on an `Int` operand is
// narrowed with `toInt()` first, an l2i (`shlByLong`).
fun shlConst(x: Int): Int {
    var r = x
    r = r shl 33
    return r
}
fun shrN(x: Int, n: Int): Int {
    var r = x
    r = r shr n
    return r
}
fun ushrN(x: Int, n: Int): Int {
    var r = x
    r = r ushr n
    return r
}
fun shlConstLong(x: Long): Long {
    var r = x
    r = r shl 65
    return r
}
fun shrNLong(x: Long, n: Int): Long {
    var r = x
    r = r shr n
    return r
}
fun ushrNLong(x: Long, n: Int): Long {
    var r = x
    r = r ushr n
    return r
}
fun shlByLong(x: Int, n: Long): Int {
    var r = x
    r = r shl n.toInt()
    return r
}
fun shlLongByLong(x: Long, n: Long): Long {
    var r = x
    r = r shl n.toInt()
    return r
}
fun combo(x: Int, n: Int): Int {
    var r = x
    r = r shl n
    r = r shr n
    r = r ushr n
    return r
}
fun oneShl(n: Int): Int {
    var x = 1
    x = x shl n
    return x
}
fun ushrByLong(x: Long, n: Long): Long {
    var r = x
    r = r ushr n.toInt()
    return r
}
