// achates-fixture
// source: tricky-source
// feature: RecursionOverflowFact
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, pitfall:overflow@int, pitfall:overflow@long
// method: factInt(I)I
// bound: n in -2..40
// method: factLong(I)J
// bound: n in -2..30
// method: factLongArg(J)J
// bound: n in -2..30
// method: factSat(I)I
// bound: n in -2..40

package tricky

// Twin of the Java file: factorial by recursion past the point where the product no longer fits.
fun factInt(n: Int): Int {
    if (n <= 1) return 1
    return n * factInt(n - 1)
}

fun factLong(n: Int): Long {
    if (n <= 1) return 1L
    return n * factLong(n - 1)
}

fun factLongArg(n: Long): Long {
    if (n <= 1L) return 1L
    return n * factLongArg(n - 1L)
}

fun factSat(n: Int): Int {
    if (n <= 1) return 1
    val r = factSat(n - 1)
    if (r > Int.MAX_VALUE / n) return Int.MAX_VALUE
    return r * n
}
