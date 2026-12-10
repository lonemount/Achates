// achates-fixture
// source: jvm-spec
// feature: StaticTableRead
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics

package spec

// Twin of the Java file. A top-level `private val` array is a `private static final` field of the file's facade class, filled by
// the facade's `<clinit>` (newarray, dup, iconst, iastore, putstatic), and the functions of the same file read it directly with
// `getstatic`. The table has four elements, so a loop that runs past them throws at index 4 on the JVM and in the model alike.
private val TABLE = intArrayOf(3, 1, 4, 1)

fun sum(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        s += TABLE[i]
    }
    return s
}

fun at(i: Int): Int = TABLE[i]

fun size(): Int = TABLE.size

fun last(): Int = TABLE[TABLE.size - 1]
