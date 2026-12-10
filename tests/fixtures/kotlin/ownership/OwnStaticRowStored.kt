// achates-fixture
// source: ownership-rule
// feature: OwnStaticRowStored
// compilers: kotlinc
// milestone: M5
// covers: rule:statics
// method: copyRow(I)[I
// verdict: ACCEPT
// evidence: diff+monitor
// method: installTwice([[II)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStaticRowStoredDriver#run

package ownership

// Twin of the Java file, without `wrapTwice`: Kotlin has no way to build a fresh two-dimensional array whose rows are all non-null
// in the form the lifter takes (`Array(2) { IntArray(2) }` and `arrayOf(IntArray(2), IntArray(2))` both leave a moment with null
// rows: `NULL_ELEMENTS`, as `OwnNullElemsNew2D` says). A row of the table stored into two slots of a parameter's array
// (`installTwice`) is `ALIAS_STORE`, never a fresh move (docs/ownership.md section 6, `statics`). `copyRow` fills a fresh array
// with the row's scalar values: accepted.
private val M = arrayOf(intArrayOf(1, 2), intArrayOf(3, 4), intArrayOf(5, 6))

fun copyRow(i: Int): IntArray {
    val f = IntArray(2)
    f[0] = M[i][1]
    f[1] = M[i][0]
    return f
}

fun installTwice(m: Array<IntArray>, i: Int) {
    m[0] = M[i]
    m[1] = M[i]
}

object OwnStaticRowStoredDriver {
    @JvmStatic
    fun run() {
        val m = arrayOf(IntArray(2), IntArray(2))
        installTwice(m, 2)
    }
}
