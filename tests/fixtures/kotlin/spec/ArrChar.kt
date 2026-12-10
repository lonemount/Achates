// achates-fixture
// source: jvm-spec
// feature: ArrChar
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width
// method: fresh
// bound: n in -3..40
// method: load
// method: loadChar
// method: store
// method: storeChar
// method: roundTrip
// method: increment
// method: sum
// method: upperInPlace

package spec

// Twin of the Java file: CharArray is newarray char; a[i] reads with caload (zero-extended: `.code` is never negative).
fun fresh(n: Int, v: Int): CharArray {
    val a = CharArray(n)
    var i = 0
    while (i < n) {
        a[i] = (v + i).toChar()
        i++
    }
    return a
}

fun load(a: CharArray, i: Int): Int = a[i].code

fun loadChar(a: CharArray, i: Int): Char = a[i]

fun store(a: CharArray, i: Int, v: Int) {
    a[i] = v.toChar()
}

fun storeChar(a: CharArray, i: Int, c: Char) {
    a[i] = c
}

fun roundTrip(a: CharArray, i: Int, v: Int): Int {
    a[i] = v.toChar()
    return a[i].code
}

fun increment(a: CharArray, i: Int) {
    a[i]++
}

fun sum(a: CharArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i].code
        i++
    }
    return s
}

fun upperInPlace(a: CharArray) {
    var i = 0
    while (i < a.size) {
        val c = a[i]
        if (c >= 'a' && c <= 'z') {
            a[i] = (c.code - 32).toChar()
        }
        i++
    }
}
