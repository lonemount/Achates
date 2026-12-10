// achates-fixture
// source: ownership-rule
// feature: OwnSummaryMutualRead
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:summaries
// method: evenSum
// bound: n in -3..40
// method: oddSum
// bound: n in -3..40
// method: evenDot
// bound: n in -3..40
// method: oddDot
// bound: n in -3..40
// method: selfDot
// bound: n in -3..40

package ownership

// Twin of the Java file: mutual recursion with reads only; `selfDot` passes one array twice to the pair, which is accepted
// because neither member writes.
fun evenSum(a: IntArray, n: Int): Int {
    if (n <= 0) {
        return 0
    }
    return a[0] + oddSum(a, n - 1)
}

fun oddSum(a: IntArray, n: Int): Int {
    if (n <= 0) {
        return 0
    }
    return a[0] * 2 + evenSum(a, n - 1)
}

fun evenDot(a: IntArray, b: IntArray, n: Int): Int {
    if (n <= 0) {
        return 0
    }
    return a[0] * b[0] + oddDot(a, b, n - 1)
}

fun oddDot(a: IntArray, b: IntArray, n: Int): Int {
    if (n <= 0) {
        return 0
    }
    return a[0] - b[0] + evenDot(a, b, n - 1)
}

fun selfDot(a: IntArray, n: Int): Int = evenDot(a, a, n)
