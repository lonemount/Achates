// achates-fixture
// source: jvm-spec
// feature: ExitReturnRef
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: fresh
// bound: n in -3..40
// method: copy
// method: single
// method: bytesOf
// bound: n in -3..40
// method: earlyFresh
// bound: n in -3..40
// method: zeros
// method: reverseCopy

package spec

// Twin of the Java file: areturn of an array the function allocated (`IntArray(n)`, a copy of a parameter's elements). Kotlin
// has no multianewarray from source, so `grid` is only in the Java file.
fun fresh(n: Int): IntArray = IntArray(n)

fun copy(a: IntArray): IntArray {
    val c = IntArray(a.size)
    var i = 0
    while (i < a.size) {
        c[i] = a[i]
        i++
    }
    return c
}

fun single(x: Int): IntArray {
    val r = IntArray(1)
    r[0] = x
    return r
}

fun bytesOf(n: Int): ByteArray {
    val r = ByteArray(n)
    var i = 0
    while (i < n) {
        r[i] = i.toByte()
        i++
    }
    return r
}

fun earlyFresh(n: Int): IntArray {
    if (n < 0) {
        return IntArray(0)
    }
    val a = IntArray(n)
    var i = 0
    while (i < n) {
        a[i] = i * i
        i++
    }
    return a
}

fun zeros(): IntArray = IntArray(3)

fun reverseCopy(a: IntArray): IntArray {
    val c = IntArray(a.size)
    var i = 0
    while (i < a.size) {
        c[a.size - 1 - i] = a[i]
        i++
    }
    return c
}
