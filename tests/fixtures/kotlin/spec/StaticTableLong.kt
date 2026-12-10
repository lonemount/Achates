// achates-fixture
// source: jvm-spec
// feature: StaticTableLong
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics

package spec

// Twin of the Java file: a `long[]` with the edges of `long` among its elements, summed with wrap-around.
private val TABLE = longArrayOf(1L shl 40, -5L, 0L, Long.MAX_VALUE, Long.MIN_VALUE, 1L)

fun sum(n: Int): Long {
    var s = 0L
    for (i in 0 until n) {
        s += TABLE[i]
    }
    return s
}

fun at(i: Int): Long = TABLE[i]

fun maxOf(): Long {
    var m = TABLE[0]
    for (i in 1 until TABLE.size) {
        if (TABLE[i] > m) {
            m = TABLE[i]
        }
    }
    return m
}

fun size(): Int = TABLE.size
