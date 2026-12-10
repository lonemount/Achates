// achates-fixture
// source: ownership-rule
// feature: MutualBoundRefCycle3
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: entry([II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40

package ownership

// A cycle of three methods, each carrying one array reference and writing a cell of it; `entry` is outside the cycle.
fun f(a: IntArray, n: Int): Int {
    if (n <= 0) return a[0]
    a[0] = a[0] + n
    return g(a, n - 1)
}

fun g(a: IntArray, n: Int): Int {
    if (n <= 0) return a[1]
    a[1] = a[1] xor n
    return h(a, n - 1)
}

fun h(a: IntArray, n: Int): Int {
    if (n <= 0) return a[2]
    a[2] = a[2] + 2 * n
    return f(a, n - 1)
}

fun entry(a: IntArray, n: Int): Int {
    return f(a, n)
}
