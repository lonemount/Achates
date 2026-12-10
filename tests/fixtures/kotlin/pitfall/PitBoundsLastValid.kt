// achates-fixture
// source: pitfall
// feature: PitBoundsLastValid
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks

package pitfall

// Twin of the Java file; `a[a.size - 1]++` on an IntArray is the same load-add-store.
fun last(a: IntArray): Int = a[a.size - 1]

fun lastLong(a: LongArray): Long = a[a.size - 1]

fun setLast(a: IntArray, v: Int) {
    a[a.size - 1] = v
}

fun setLastByte(a: ByteArray, v: Int) {
    a[a.size - 1] = v.toByte()
}

fun incLast(a: IntArray) {
    a[a.size - 1]++
}

fun copyFirstToLast(a: IntArray) {
    a[a.size - 1] = a[0]
}

fun lastOr(a: IntArray, d: Int): Int = if (a.size == 0) d else a[a.size - 1]

fun sumFromEnd(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[a.size - 1 - i]
        i++
    }
    return s
}

fun firstPlusLast(a: IntArray): Int = a[0] + a[a.size - 1]

fun guardedLast(a: IntArray, i: Int): Int = if (i == a.size - 1) a[i] else -1
