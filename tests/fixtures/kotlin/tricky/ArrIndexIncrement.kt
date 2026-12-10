// achates-fixture
// source: tricky-source
// feature: ArrIndexIncrement
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:index-increment, tricky:eval-order, pitfall:bounds-checks

package tricky

// Twin of the Java file. Kotlin's `i++` and `--i` are expressions and `a[i++] = a[i]` evaluates the index before the right
// side, as Java does. A parameter cannot be assigned, so each method copies it into a `var`. `a[i++] = a[i++] = 7` has no
// Kotlin form; `chainStore` writes the inner store as an inline `run`.
fun shiftOnce(a: IntArray, i: Int): Int {
    var j = i
    a[j++] = a[j]
    return j
}

fun shiftAll(a: IntArray): Int {
    var i = 0
    while (i + 1 < a.size) {
        a[i++] = a[i]
    }
    return i
}

fun preSelf(a: IntArray, i: Int): Int {
    var j = i
    a[--j] = a[j]
    return j
}

fun fillIncreasing(a: IntArray) {
    var i = 0
    while (i < a.size) {
        a[i++] = i
    }
}

fun fillDecreasing(a: IntArray) {
    var i = a.size
    while (i > 0) {
        a[--i] = i
    }
}

fun push(st: IntArray, sp: Int, v: Int): Int {
    var p = sp
    st[p++] = v
    return p
}

fun pop(st: IntArray, sp: Int): Int {
    var p = sp
    return st[--p]
}

fun compoundPost(a: IntArray, i: Int) {
    var j = i
    a[j++] += a[j]
}

fun chainStore(a: IntArray, i: Int): Int {
    var j = i
    a[j++] = run { a[j++] = 7; 7 }
    return j
}

fun pairProduct(a: ByteArray, i: Int): Int {
    var j = i
    return a[j++] * a[j++] + j
}

fun sumEveryOther(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i++]
        i++
    }
    return s
}

fun widenInc(a: LongArray, i: Int): Long {
    var j = i
    return a[j++] + a[j]
}
