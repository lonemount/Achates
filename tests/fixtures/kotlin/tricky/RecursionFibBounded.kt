// achates-fixture
// source: tricky-source
// feature: RecursionFibBounded
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded
// method: fib(I)I
// bound: n in -2..18
// method: fibFuel(II)I
// bound: n in -2..20, fuel in -2..12
// method: fibAcc(IJJ)J
// bound: n in -2..120
// method: fibLong(I)J
// bound: n in -2..120

package tricky

// Twin of the Java file: tree recursion, recursion with a fuel counter, and recursion with two accumulators.
fun fib(n: Int): Int {
    if (n < 2) return if (n < 0) 0 else n
    return fib(n - 1) + fib(n - 2)
}

fun fibFuel(n: Int, fuel: Int): Int {
    if (fuel <= 0) return -1
    if (n < 2) return if (n < 0) 0 else n
    return fibFuel(n - 1, fuel - 1) + fibFuel(n - 2, fuel - 1)
}

fun fibAcc(n: Int, a: Long, b: Long): Long {
    if (n <= 0) return a
    return fibAcc(n - 1, b, a + b)
}

fun fibLong(n: Int): Long = fibAcc(n, 0L, 1L)
