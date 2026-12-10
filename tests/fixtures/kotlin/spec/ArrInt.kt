// achates-fixture
// source: jvm-spec
// feature: ArrInt
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: zeroInit
// bound: n in -3..40
// method: fill
// bound: n in -3..40
// method: load
// method: store
// method: storeLoad
// method: sum
// method: swap

package spec

// Twin of the Java file: IntArray(n) is newarray int, a[i] is iaload / iastore. The parameters are non-null IntArray, so
// kotlinc starts each function with Intrinsics.checkNotNullParameter (a no-op under `nonnull`).
fun zeroInit(n: Int): Int {
    val a = IntArray(n)
    var s = 0
    var i = 0
    while (i < a.size) {
        s = s or a[i]
        i++
    }
    return s + a.size
}

fun fill(n: Int, v: Int): IntArray {
    val a = IntArray(n)
    var i = 0
    while (i < n) {
        a[i] = v + i
        i++
    }
    return a
}

fun load(a: IntArray, i: Int): Int = a[i]

fun store(a: IntArray, i: Int, v: Int) {
    a[i] = v
}

fun storeLoad(a: IntArray, i: Int, v: Int): Int {
    a[i] = v
    return a[i]
}

fun sum(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun swap(a: IntArray, i: Int, j: Int) {
    val t = a[i]
    a[i] = a[j]
    a[j] = t
}
