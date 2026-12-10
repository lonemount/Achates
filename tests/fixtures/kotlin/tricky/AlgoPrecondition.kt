// achates-fixture
// source: tricky-source
// feature: AlgoPrecondition
// compilers: kotlinc
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-precondition, pitfall:bounds-checks, corner:divide-by-zero@int, corner:negative-array-size, rule:fresh-allocations, rule:params-borrowed
// method: at([II)I
// method: lastOf([J)J
// method: ratio(II)I
// method: mean([I)I
// method: filled(II)[I
// bound: n in -5..300
// method: zeros(I)[J
// bound: n in -5..300
// method: window([III)I
// method: dotPrefix([I[I)I
// method: sliceSum([III)I

package tricky

// Twin of the Java file (M8-F1): the same preconditions and the same exceptions (`IntArray(n)` is `newarray`, so a negative
// `n` is NegativeArraySizeException).
fun at(a: IntArray, i: Int): Int = a[i]

fun lastOf(a: LongArray): Long = a[a.size - 1]

fun ratio(a: Int, b: Int): Int = a / b

fun mean(a: IntArray): Int {
    var s = 0L
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return (s / a.size).toInt()
}

fun filled(n: Int, v: Int): IntArray {
    val r = IntArray(n)
    var i = 0
    while (i < n) {
        r[i] = v
        i++
    }
    return r
}

fun zeros(n: Int): LongArray = LongArray(n)

fun window(a: IntArray, off: Int, len: Int): Int {
    var s = 0
    var i = 0
    while (i < len) {
        s += a[off + i]
        i++
    }
    return s
}

fun dotPrefix(a: IntArray, b: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i] * b[i]
        i++
    }
    return s
}

fun sliceSum(a: IntArray, from: Int, to: Int): Int {
    var s = 0
    var i = from
    while (i < to) {
        s += a[i]
        i++
    }
    return s
}
