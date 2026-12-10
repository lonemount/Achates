// achates-fixture
// source: pitfall
// feature: PitBoundsWriteThenThrow
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks

package pitfall

// Twin of the Java file. `writeForever` is `while (true)` with no break: its only exit is the exception.
fun fillUpTo(a: IntArray, n: Int) {
    var i = 0
    while (i < n) {
        a[i] = i + 1
        i++
    }
}

fun writeThenRead(a: IntArray, n: Int): Int {
    var i = 0
    while (i < n) {
        a[i] = i
        i++
    }
    return a[n]
}

fun copyInto(dst: IntArray, src: IntArray): Int {
    var i = 0
    while (i < src.size) {
        dst[i] = src[i]
        i++
    }
    return dst.size
}

fun writeForever(a: ByteArray, from: Int) {
    var i = from
    while (true) {
        a[i] = 0
        i++
    }
}

fun sumToBadIndex(a: IntArray, n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        s += a[i]
        i++
    }
    return s
}

fun swapThenRead(a: IntArray, i: Int, j: Int) {
    val t = a[i]
    a[i] = a[j]
    a[j] = t
}

fun incrementAll(a: IntArray, n: Int): Int {
    var done = 0
    var i = 0
    while (i < n) {
        a[i]++
        done++
        i++
    }
    return done
}
