// achates-fixture
// source: jvm-spec
// feature: ArrLong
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
// method: lowWord

package spec

// Twin of the Java file: LongArray is newarray long, laload, lastore.
fun zeroInit(n: Int): Long {
    val a = LongArray(n)
    var s = 0L
    var i = 0
    while (i < a.size) {
        s = s or a[i]
        i++
    }
    return s + a.size
}

fun fill(n: Int, v: Long): LongArray {
    val a = LongArray(n)
    var i = 0
    while (i < n) {
        a[i] = v + i
        i++
    }
    return a
}

fun load(a: LongArray, i: Int): Long = a[i]

fun store(a: LongArray, i: Int, v: Long) {
    a[i] = v
}

fun storeLoad(a: LongArray, i: Int, v: Long): Long {
    a[i] = v
    return a[i]
}

fun sum(a: LongArray): Long {
    var s = 0L
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun swap(a: LongArray, i: Int, j: Int) {
    val t = a[i]
    a[i] = a[j]
    a[j] = t
}

fun lowWord(a: LongArray, x: Long): Long = a[x.toInt()]
