// achates-fixture
// source: tricky-source
// feature: RecursionDepthCounter
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-bounded, tricky:recursion-direct
// method: countdown(III)I
// bound: n in -3..2000, depth in -2..5, max in -2..100
// method: halvings(II)I
// method: limited(II)I
// bound: n in -3..2000, limit in -2..50
// method: start(II)I
// bound: n in -3..2000, limit in -2..50

package tricky

// Twin of the Java file: recursion that carries its own depth and stops at a limit.
fun countdown(n: Int, depth: Int, max: Int): Int {
    if (n <= 0 || depth >= max) return depth
    return countdown(n - 1, depth + 1, max)
}

fun halvings(n: Int, depth: Int): Int {
    if (n == 0) return depth
    return halvings(n / 2, depth + 1)
}

fun limited(n: Int, limit: Int): Int {
    if (limit <= 0) return n
    if (n % 2 == 0) return limited(n / 2, limit - 1) + 1
    return limited(3 * n + 1, limit - 1) - 1
}

fun start(n: Int, limit: Int): Int = limited(n, limit) + halvings(n, 0)
