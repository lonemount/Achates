// achates-fixture
// source: jvm-spec
// feature: CallVoid
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites
// method: fill
// method: callFill
// method: fillTwice
// method: fillRow
// method: sumFilled
// bound: n in -3..40
// method: swapFirst
// method: callSwap
// method: noop
// method: callNoop
// method: zero
// method: callZero

package spec

// Twin of the Java file: a call of a `Unit` function (`void` in the class file) that writes an array that the caller passed.
fun fill(a: IntArray, v: Int) {
    for (i in a.indices) {
        a[i] = v
    }
}

fun callFill(a: IntArray, v: Int) {
    fill(a, v)
}

fun fillTwice(a: IntArray) {
    fill(a, 1)
    fill(a, 2)
}

fun fillRow(m: Array<IntArray>, v: Int) {
    fill(m[0], v)
}

fun sumFilled(n: Int, v: Int): Int {
    val t = IntArray(n)
    fill(t, v)
    var s = 0
    for (i in 0 until n) {
        s += t[i]
    }
    return s
}

fun swapFirst(a: IntArray, b: IntArray) {
    val t = a[0]
    a[0] = b[0]
    b[0] = t
}

fun callSwap(a: IntArray, b: IntArray) {
    swapFirst(a, b)
}

fun noop(x: Int) {
}

fun callNoop(x: Int): Int {
    noop(x)
    return x + 1
}

fun zero(a: ByteArray) {
    for (i in a.indices) {
        a[i] = 0
    }
}

fun callZero(a: ByteArray) {
    zero(a)
}
