// achates-fixture
// source: pitfall
// feature: PitBoundsEmpty
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks
// method: emptyLocal
// method: emptyLength
// method: first
// method: sum
// method: minOf
// method: fillAndEnds
// bound: n in -3..30
// method: emptyBytes
// method: clear
// method: atAny
// method: storeAny

package pitfall

// Twin of the Java file.
fun emptyLocal(i: Int): Int {
    val a = IntArray(0)
    return a[i]
}

fun emptyLength(): Int = IntArray(0).size

fun first(a: IntArray): Int = a[0]

fun sum(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun minOf(a: IntArray): Int {
    var m = Int.MAX_VALUE
    var i = 0
    while (i < a.size) {
        if (a[i] < m) {
            m = a[i]
        }
        i++
    }
    return m
}

fun fillAndEnds(n: Int): Int {
    val a = IntArray(n)
    var i = 0
    while (i < n) {
        a[i] = i + 1
        i++
    }
    return if (a.size == 0) 0 else a[0] + a[n - 1]
}

fun emptyBytes(i: Int): Int = ByteArray(0).size + i

fun clear(a: IntArray) {
    var i = 0
    while (i < a.size) {
        a[i] = 0
        i++
    }
}

fun atAny(a: IntArray, i: Int): Int = a[i]

fun storeAny(a: IntArray, i: Int) {
    a[i] = 7
}
