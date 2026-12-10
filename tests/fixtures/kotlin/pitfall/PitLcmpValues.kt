// achates-fixture
// source: pitfall
// feature: PitLcmpValues
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:lcmp-values@long, pitfall:overflow@long

package pitfall

// Twin of the Java file: `lcmp` pushes -1, 0 or 1, never the difference, and a comparison of two `Long`s is not one of their `Int`
// truncations or of their difference. `viaDiff` and `viaTrunc` wrap when the operands are far apart.
fun sign3(a: Long, b: Long): Int {
    if (a < b) return -1
    if (a == b) return 0
    return 1
}
fun viaDiff(a: Long, b: Long): Boolean = a - b > 0L
fun viaTrunc(a: Long, b: Long): Boolean = (a - b).toInt() > 0
fun direct(a: Long, b: Long): Boolean = a > b
fun farApart(a: Long, b: Long): Boolean = a - b > 2147483647L || b - a > 2147483647L
fun cmpSum(a: Long, b: Long, c: Long): Int = sign3(a, b) * 9 + sign3(b, c) * 3 + sign3(a, c)
fun twoWay(a: Long, b: Long): Int = sign3(a, b) * 10 + sign3(b, a)
fun truncOnly(a: Long, b: Long): Int {
    if (a.toInt() < b.toInt()) return -1
    if (a.toInt() == b.toInt()) return 0
    return 1
}
