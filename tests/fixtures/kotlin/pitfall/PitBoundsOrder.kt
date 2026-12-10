// achates-fixture
// source: pitfall
// feature: PitBoundsOrder
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks, pitfall:null
// method: valueBeforeCheck
// method: indexBeforeValue
// method: compoundLoadFirst
// method: nullStoreValueFirst
// method: nullLoadIndexFirst
// method: nullBeforeBounds
// method: nullLength
// method: sizeBeforeIndex
// bound: n in -3..40
// method: loadsLeftToRight
// method: storeLeftIndexFirst

package pitfall

// Twin of the Java file. A null local is a nullable `IntArray?` asserted with `!!`, which kotlinc writes as a null test that
// throws NullPointerException *where `!!` stands*: before the right side of `n!![0] = 100 / d` and before the index of
// `n!![10 / d]`, so the two methods throw NullPointerException for every d, where Java's order gives ArithmeticException for d = 0.
// The other methods are as in Java.
fun valueBeforeCheck(a: IntArray, i: Int, d: Int) {
    a[i] = 100 / d
}

fun indexBeforeValue(a: IntArray, i: Int, d: Int) {
    a[i / d] = a[i]
}

fun compoundLoadFirst(a: IntArray, i: Int, d: Int) {
    a[i] += 100 / d
}

fun nullStoreValueFirst(d: Int): Int {
    val n: IntArray? = null
    n!![0] = 100 / d
    return 0
}

fun nullLoadIndexFirst(d: Int): Int {
    val n: IntArray? = null
    return n!![10 / d]
}

fun nullBeforeBounds(i: Int): Int {
    val n: IntArray? = null
    return n!![i]
}

fun nullLength(d: Int): Int {
    val n: IntArray? = null
    return n!!.size + d
}

fun sizeBeforeIndex(a: IntArray, i: Int, n: Int): Int {
    val b = IntArray(n)
    return a[i] + b.size
}

fun loadsLeftToRight(a: IntArray, b: IntArray, i: Int, j: Int): Int = a[i] + b[j]

fun storeLeftIndexFirst(a: IntArray, b: IntArray, i: Int, j: Int) {
    a[i] = b[j]
}
