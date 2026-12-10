// achates-fixture
// source: ownership-rule
// feature: OwnStaticArrayRead
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: at(I)I
// method: sumTo(I)I
// method: size()I

package ownership

// Twin of the Java file: a top-level `private val` is a `private static final` field of the facade class, filled by `<clinit>`, and the
// functions of the file read it by `getstatic`. The table is read and never written.
private val TABLE = intArrayOf(2, 3, 5, 7, 11)

fun at(i: Int): Int = TABLE[i]

fun sumTo(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        s += TABLE[i]
    }
    return s
}

fun size(): Int = TABLE.size
