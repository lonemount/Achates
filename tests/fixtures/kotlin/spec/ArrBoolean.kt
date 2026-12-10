// achates-fixture
// source: jvm-spec
// feature: ArrBoolean
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:boolean-array
// method: fresh
// bound: n in -3..40
// method: load
// method: store
// method: set
// method: flip
// method: xorIn
// method: count
// method: andAll

package spec

// Twin of the Java file: BooleanArray is newarray boolean; a[i] is baload / bastore on a boolean[] (0 or 1).
fun fresh(n: Int): BooleanArray {
    val a = BooleanArray(n)
    var i = 0
    while (i < n) {
        a[i] = (i and 1) == 0
        i++
    }
    return a
}

fun load(a: BooleanArray, i: Int): Boolean = a[i]

fun store(a: BooleanArray, i: Int, v: Boolean) {
    a[i] = v
}

fun set(a: BooleanArray, i: Int) {
    a[i] = true
}

fun flip(a: BooleanArray, i: Int) {
    a[i] = !a[i]
}

fun xorIn(a: BooleanArray, i: Int, v: Boolean) {
    a[i] = a[i] xor v
}

fun count(a: BooleanArray): Int {
    var c = 0
    var i = 0
    while (i < a.size) {
        if (a[i]) {
            c++
        }
        i++
    }
    return c
}

fun andAll(a: BooleanArray): Boolean {
    var r = true
    var i = 0
    while (i < a.size) {
        r = r and a[i]
        i++
    }
    return r
}
