// achates-fixture
// source: jvm-spec
// feature: JdkArraycopyOverlap
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: shiftRight
// method: shiftLeft
// method: shiftBy
// method: selfEqual
// method: shiftRightLong
// method: shiftLeftByte
// method: insertAt
// method: removeAt
// method: rowShift
// method: freshShift
// bound: n in -3..40
// method: freshShiftLeft
// bound: n in -3..40

package spec

// Twin of the Java file: `System.arraycopy` with one array as source and destination, overlapping in both directions, at equal
// positions, on a parameter, on a row of a parameter and on a fresh array (docs/ownership.md 5.2, "The equal-path arraycopy
// exception").
fun shiftRight(a: IntArray, n: Int) {
    System.arraycopy(a, 0, a, 1, n)
}

fun shiftLeft(a: IntArray, n: Int) {
    System.arraycopy(a, 1, a, 0, n)
}

fun shiftBy(a: IntArray, sp: Int, dp: Int, n: Int) {
    System.arraycopy(a, sp, a, dp, n)
}

fun selfEqual(a: IntArray, p: Int, n: Int) {
    System.arraycopy(a, p, a, p, n)
}

fun shiftRightLong(a: LongArray, n: Int) {
    System.arraycopy(a, 0, a, 2, n)
}

fun shiftLeftByte(a: ByteArray, n: Int) {
    System.arraycopy(a, 2, a, 0, n)
}

fun insertAt(a: IntArray, i: Int) {
    System.arraycopy(a, i, a, i + 1, a.size - i - 1)
}

fun removeAt(a: IntArray, i: Int) {
    System.arraycopy(a, i + 1, a, i, a.size - i - 1)
}

fun rowShift(m: Array<IntArray>, i: Int, n: Int) {
    System.arraycopy(m[i], 0, m[i], 1, n)
}

fun freshShift(n: Int): IntArray {
    val t = IntArray(n)
    for (i in 0 until n) {
        t[i] = i + 1
    }
    System.arraycopy(t, 0, t, 1, n - 1)
    return t
}

fun freshShiftLeft(n: Int): IntArray {
    val t = IntArray(n)
    for (i in 0 until n) {
        t[i] = i + 1
    }
    System.arraycopy(t, 1, t, 0, n - 1)
    return t
}
