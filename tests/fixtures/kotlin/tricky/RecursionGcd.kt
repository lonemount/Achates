// achates-fixture
// source: tricky-source
// feature: RecursionGcd
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct
// method: gcd(II)I
// method: gcdLong(JJ)J
// method: gcdAbs(II)I
// method: lcm(II)I
// bound: a in -2000..2000, b in -2000..2000

package tricky

// Twin of the Java file: gcd by recursion (plain recursion, not `tailrec`).
fun gcd(a: Int, b: Int): Int {
    if (b == 0) return a
    return gcd(b, a % b)
}

fun gcdLong(a: Long, b: Long): Long {
    if (b == 0L) return a
    return gcdLong(b, a % b)
}

fun gcdAbs(a: Int, b: Int): Int {
    var x = a
    var y = b
    if (x < 0) x = -x
    if (y < 0) y = -y
    return gcd(x, y)
}

fun lcm(a: Int, b: Int): Int {
    val g = gcd(a, b)
    if (g == 0) return 0
    return a / g * b
}
