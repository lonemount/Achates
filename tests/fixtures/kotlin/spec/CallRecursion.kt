// achates-fixture
// source: jvm-spec
// feature: CallRecursion
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct
// method: gcd(II)I
// method: gcdLong(JJ)J
// method: sumTo(I)I
// bound: n in -5..1000
// method: pow(JI)J
// bound: e in -3..70

package spec

// Twin of the Java file: direct recursion with a base case (plain recursion, not `tailrec`, so the call stays in the bytecode).
fun gcd(a: Int, b: Int): Int {
    if (b == 0) return a
    return gcd(b, a % b)
}

fun gcdLong(a: Long, b: Long): Long {
    if (b == 0L) return a
    return gcdLong(b, a % b)
}

fun sumTo(n: Int): Int {
    if (n <= 0) return 0
    return n + sumTo(n - 1)
}

fun pow(b: Long, e: Int): Long {
    if (e <= 0) return 1L
    return b * pow(b, e - 1)
}
