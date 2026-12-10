// achates-fixture
// source: jvm-spec
// feature: TvConstants
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-constants, rule:statics

package spec

// Twin of the Java file (M12-F1): a `const val` (inlined), a `const val` of Long, and array constants in a top-level `val`, which kotlinc
// keeps as a private static final field of the file's facade class, built in <clinit>.
const val K: Int = 1000
const val BIG: Long = 1L shl 40
private val TABLE: IntArray = intArrayOf(3, 1, 4, 1, 5, 9, 2, 6)
private val WIDE: LongArray = longArrayOf(Long.MIN_VALUE, -1L, 0L, Long.MAX_VALUE)

fun scale(x: Int): Int = x * K
fun big(x: Long): Long = x + BIG
fun tableSum(): Int {
    var s = 0
    var i = 0
    while (i < TABLE.size) {
        s += TABLE[i]
        i++
    }
    return s
}
fun tableAt(i: Int): Int = TABLE[i]
fun tableLen(): Int = TABLE.size
fun wideAt(i: Int): Long = WIDE[i and 3]
fun lookup(x: Int): Int {
    var best = 0
    var i = 0
    while (i < TABLE.size) {
        if (TABLE[i] <= x && TABLE[i] > best) best = TABLE[i]
        i++
    }
    return best
}
