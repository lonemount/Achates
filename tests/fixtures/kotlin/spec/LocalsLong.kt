// achates-fixture
// source: jvm-spec
// feature: LocalsLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: lload/lstore: a Long takes two slots, so the second Long parameter of chain is in slot 2 and its locals
// start at slot 4. `overwrite` copies its parameters into `var`s, since a Kotlin parameter cannot be assigned.
fun chain(a: Long, b: Long): Long {
    val c = a + b
    val d = c * a
    val e = d - b
    return e xor c
}

fun five(a: Long, b: Long, c: Long): Long {
    val d = a + b
    val e = b + c
    val f = d * e
    val g = f - a
    val h = g xor c
    return h + d + e + f + g
}

fun overwrite(p: Long, q: Long): Long {
    var a = p
    var b = q
    var t = a
    t = t + b
    a = t * 2
    t = a - b
    b = t xor a
    return a + b + t
}
