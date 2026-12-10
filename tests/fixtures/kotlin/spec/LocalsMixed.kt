// achates-fixture
// source: jvm-spec
// feature: LocalsMixed
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: Int and Long parameters and locals interleaved in one frame. In mixInt the slots are a=0, b=1-2, c=3,
// d=4-5, e=6, f=7-8, g=9: the slot number of a local after a Long is not its position in the source. Kotlin has no implicit
// widening, so each widening is written with `toLong()` (the same `i2l`).
fun mix(a: Int, b: Long, c: Int, d: Long): Long {
    val e = a + c
    val f = b * d
    return f + e - a + c.toLong()
}

fun mixInt(a: Int, b: Long, c: Int, d: Long): Int {
    val e = a xor c
    val f = b + d
    val g = f.toInt() + e
    return g - a
}

fun afterLong(a: Long, b: Int): Long {
    val c = b + 1
    val d = a + c.toLong()
    val e = c * 3
    return d + e.toLong()
}

fun beforeAndAfter(a: Int, b: Long, c: Int): Int {
    val t = b + a.toLong()
    val u = t.toInt() + c
    return u
}

fun widenMix(a: Int, b: Int, c: Long): Long {
    var sum = a.toLong()
    sum += b.toLong()
    sum += c
    return sum
}
