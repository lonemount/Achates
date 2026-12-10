// achates-fixture
// source: ownership-rule
// feature: OwnConstantArrayWritten
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnConstantArrayWrittenDriver#run
// covers: rule:statics
// method: write(II)V
// method: viaLocal(II)V
// method: writeCell(III)V
// method: replaceRow(I)V

package ownership

// Twin of the Java file: stores through a path rooted at a table in a static field: an element, an element through a local alias, a cell
// of a row and a whole row replaced. Each is `STATIC_ARRAY_WRITE`.
private val TABLE = intArrayOf(1, 2, 3, 4)

private val GRID = arrayOf(intArrayOf(1, 2, 3), intArrayOf(4, 5, 6))

fun write(i: Int, x: Int) {
    TABLE[i] = x
}

fun viaLocal(i: Int, x: Int) {
    val t = TABLE
    t[i] = x
}

fun writeCell(i: Int, j: Int, x: Int) {
    GRID[i][j] = x
}

fun replaceRow(i: Int) {
    GRID[i] = IntArray(3)
}

object OwnConstantArrayWrittenDriver {
    @JvmStatic
    fun run() {
        write(1, 50)
        viaLocal(2, 77)
        writeCell(1, 2, 99)
        replaceRow(0)
    }
}
