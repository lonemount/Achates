// achates-fixture
// source: jvm-spec
// feature: LongCmp
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `lcmp` and an `if<cond>` against zero, the six relations on `Long`, one function per condition. An `Int`
// is compared with a `Long` through `compareTo` (`i2l` before `lcmp`). `viaInt` compares the truncated values and `viaLong` the
// full ones.
fun eq(a: Long, b: Long): Int {
    if (a == b) return 10
    return 20
}
fun ne(a: Long, b: Long): Int {
    if (a != b) return 10
    return 20
}
fun lt(a: Long, b: Long): Int {
    if (a < b) return 10
    return 20
}
fun ge(a: Long, b: Long): Int {
    if (a >= b) return 10
    return 20
}
fun gt(a: Long, b: Long): Int {
    if (a > b) return 10
    return 20
}
fun le(a: Long, b: Long): Int {
    if (a <= b) return 10
    return 20
}
fun viaInt(a: Long, b: Long): Int {
    if (a.toInt() == b.toInt()) return 1
    return 0
}
fun viaLong(a: Long, b: Long): Int {
    if (a == b) return 1
    return 0
}
fun intLong(a: Int, b: Long): Int {
    if (a < b) return -1
    if (a > b) return 1
    return 0
}
fun zeroRight(x: Long): Int {
    if (x < 0L) return -1
    if (x == 0L) return 0
    return 1
}
fun bigConst(x: Long): Int {
    if (x > 5000000000L) return 1
    if (x <= -5000000000L) return -1
    return 0
}
fun maxLong(a: Long, b: Long): Long {
    var m = a
    if (b > a) m = b
    return m
}
fun ltBool(a: Long, b: Long): Boolean = a < b
