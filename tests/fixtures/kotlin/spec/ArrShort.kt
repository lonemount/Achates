// achates-fixture
// source: jvm-spec
// feature: ArrShort
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes
// method: fresh
// bound: n in -3..40
// method: load
// method: loadUnsigned
// method: store
// method: storeConst
// method: roundTrip
// method: addTo
// method: sum

package spec

// Twin of the Java file: ShortArray is newarray short; a[i] reads with saload (sign-extended from 16 bits).
fun fresh(n: Int, v: Int): ShortArray {
    val a = ShortArray(n)
    var i = 0
    while (i < n) {
        a[i] = (v + i).toShort()
        i++
    }
    return a
}

fun load(a: ShortArray, i: Int): Int = a[i].toInt()

fun loadUnsigned(a: ShortArray, i: Int): Int = a[i].toInt() and 0xFFFF

fun store(a: ShortArray, i: Int, v: Int) {
    a[i] = v.toShort()
}

fun storeConst(a: ShortArray, i: Int) {
    a[i] = 40000.toShort()
}

fun roundTrip(a: ShortArray, i: Int, v: Int): Int {
    a[i] = v.toShort()
    return a[i].toInt()
}

fun addTo(a: ShortArray, i: Int, x: Int) {
    a[i] = (a[i] + x).toShort()
}

fun sum(a: ShortArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}
