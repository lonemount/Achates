// achates-fixture
// source: jvm-spec
// feature: StaticTable2D
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics

package spec

// Twin of the Java file: an `Array<IntArray>` of three rows of three, built by `arrayOf(intArrayOf(...), ...)`, which kotlinc
// compiles to `anewarray [I` and `aastore`. No row is shared and none is null.
private val GRID: Array<IntArray> = arrayOf(intArrayOf(1, 2, 3), intArrayOf(4, 5, 6), intArrayOf(7, 8, 9))

fun at(r: Int, c: Int): Int = GRID[r][c]

fun rowSum(r: Int): Int {
    val row = GRID[r]
    var s = 0
    for (i in 0 until row.size) {
        s += row[i]
    }
    return s
}

fun trace(): Int {
    var s = 0
    for (i in 0 until GRID.size) {
        s += GRID[i][i]
    }
    return s
}

fun rows(): Int = GRID.size
