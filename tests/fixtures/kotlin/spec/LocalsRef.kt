// achates-fixture
// source: jvm-spec
// feature: LocalsRef
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: aload / astore of array references, the short forms and the indexed form (`sumFive` has five array
// parameters). A Kotlin parameter cannot be assigned, so `reassignParam` and `swapLocals` copy it to a `var` first; the
// root of a parameter is still not the local that holds it.
fun first(a: IntArray): Int {
    val b = a
    return b[0]
}

fun sumFive(a: IntArray, b: IntArray, c: IntArray, d: IntArray, e: IntArray): Int = a[0] + b[0] + c[0] + d[0] + e[0]

fun chain(a: IntArray): Int {
    val b = a
    val c = b
    val d = c
    val e = d
    e[0] = 7
    return a[0]
}

fun reassignParam(a0: IntArray, b: IntArray): Int {
    var a = a0
    a = b
    a[0] = 1
    return b[0]
}

fun swapLocals(a0: IntArray, b0: IntArray) {
    var a = a0
    var b = b0
    val t = a
    a = b
    b = t
    a[0] = 1
    b[0] = 2
}

fun twoTypes(a: IntArray, b: LongArray) {
    run {
        val x = a
        x[0] = 1
    }
    run {
        val y = b
        y[0] = 2L
    }
}
