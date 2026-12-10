// achates-fixture
// source: jvm-spec
// feature: IfIcmp
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: the six `if_icmp<cond>`, one function per condition, with both operands parameters, so equal operands,
// neighbours and MIN against MAX are reached. The comparison is signed. `diffLess` compares `a - b` with 0 after the subtraction
// wrapped.
fun eq(a: Int, b: Int): Int {
    if (a == b) return 10
    return 20
}
fun ne(a: Int, b: Int): Int {
    if (a != b) return 10
    return 20
}
fun lt(a: Int, b: Int): Int {
    if (a < b) return 10
    return 20
}
fun ge(a: Int, b: Int): Int {
    if (a >= b) return 10
    return 20
}
fun gt(a: Int, b: Int): Int {
    if (a > b) return 10
    return 20
}
fun le(a: Int, b: Int): Int {
    if (a <= b) return 10
    return 20
}
fun diffLess(a: Int, b: Int): Int {
    if (a - b < 0) return 1
    return 0
}
fun constRight(x: Int): Int {
    if (x > 100000) return 1
    if (x < -100000) return -1
    return 0
}
fun constLeft(x: Int): Int {
    if (7 <= x) return 1
    return 0
}
fun exprBoth(a: Int, b: Int, c: Int): Int {
    if (a + b > b + c) return 1
    if (a * 2 == c) return 2
    return 3
}
fun max(a: Int, b: Int): Int {
    var m = a
    if (b > a) m = b
    return m
}
fun clamp(x: Int, lo: Int, hi: Int): Int {
    if (x < lo) return lo
    if (x > hi) return hi
    return x
}
fun cmp3(a: Int, b: Int): Int {
    if (a < b) return -1
    if (a > b) return 1
    return 0
}
