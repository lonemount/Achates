// achates-fixture
// source: jvm-spec
// feature: LocalsInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: iload/istore in the _0.._3 forms and the indexed form: the functions keep up to ten Int locals live, so
// slots 4 and above use iload n / istore n. A Kotlin parameter cannot be assigned, so `overwrite` and `swapThroughLocal` copy
// it into a `var` first (the copy takes the next free slot).
fun sum6(a: Int, b: Int): Int {
    val c = a + b
    val d = c * 2
    val e = d - a
    val f = e xor b
    val g = f + c
    return g + d + e
}

fun ten(a: Int, b: Int, c: Int): Int {
    val d = a + b
    val e = b + c
    val f = c + a
    val g = d * e
    val h = e * f
    val i = f * d
    val j = g - h
    val k = h - i
    val l = i - j
    return j + k + l + g + h + i
}

// a local assigned twice, and a parameter copy overwritten
fun overwrite(p: Int, q: Int): Int {
    var a = p
    var b = q
    var t = a
    t = t + b
    a = t * 2
    t = a - b
    b = t xor a
    return a + b + t
}

fun swapThroughLocal(p: Int, q: Int): Int {
    var a = p
    var b = q
    val t = a
    a = b
    b = t
    return a * 31 + b
}
