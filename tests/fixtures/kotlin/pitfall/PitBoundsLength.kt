// achates-fixture
// source: pitfall
// feature: PitBoundsLength
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks
// method: atLength
// method: storeAtLength
// method: fresh
// bound: n in -3..40
// method: lastPlusOne
// method: loopOneTooFar
// method: fillOneTooFar
// method: otherLength
// method: longAtLength
// method: byteAtLength
// method: charAtLength

package pitfall

// Twin of the Java file.
fun atLength(a: IntArray): Int = a[a.size]

fun storeAtLength(a: IntArray) {
    a[a.size] = 1
}

fun fresh(n: Int): Int {
    val a = IntArray(n)
    return a[n]
}

fun lastPlusOne(a: IntArray, i: Int): Int = a[i + 1]

fun loopOneTooFar(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i <= a.size) {
        s += a[i]
        i++
    }
    return s
}

fun fillOneTooFar(a: IntArray) {
    var i = 0
    while (i <= a.size) {
        a[i] = i
        i++
    }
}

fun otherLength(a: IntArray, b: IntArray): Int = a[b.size]

fun longAtLength(a: LongArray): Long = a[a.size]

fun byteAtLength(a: ByteArray): Int = a[a.size].toInt()

fun charAtLength(a: CharArray): Int = a[a.size].code
