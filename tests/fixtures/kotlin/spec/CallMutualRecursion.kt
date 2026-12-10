// achates-fixture
// source: jvm-spec
// feature: CallMutualRecursion
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-mutual
// method: ping(I)I
// bound: n in -3..500
// method: pong(I)I
// bound: n in -3..500
// method: pingLong(J)J
// bound: n in -3..500
// method: pongLong(J)J
// bound: n in -3..500
// method: both(I)I
// bound: n in -3..500

package spec

// Twin of the Java file: two top-level functions that call each other, on Int and on Long.
fun ping(n: Int): Int {
    if (n <= 0) return 0
    return 1 + pong(n - 1)
}

fun pong(n: Int): Int {
    if (n <= 0) return 0
    return 2 + ping(n - 2)
}

fun pingLong(n: Long): Long {
    if (n <= 0L) return 0L
    return n + pongLong(n - 1L)
}

fun pongLong(n: Long): Long {
    if (n <= 0L) return 1L
    return n * 3L + pingLong(n - 2L)
}

fun both(n: Int): Int = ping(n) * 1000 + pong(n)
