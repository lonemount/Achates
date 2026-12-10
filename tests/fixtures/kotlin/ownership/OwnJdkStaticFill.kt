// achates-fixture
// source: ownership-rule
// feature: OwnJdkStaticFill
// compilers: kotlinc
// milestone: M6
// covers: rule:statics, rule:callee-models
// method: fillTable(I)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: fillRow(II)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: copyInto(I)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: shiftTable(I)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: shiftRow(II)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: clearViaWrapper(I)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: fillAny([II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: readInto([II)V
// verdict: ACCEPT
// evidence: diff+monitor

package ownership

// Twin of the Java file (docs/ownership.md 5.2, "Writes into statics"): the JDK models write through the frozen tables of the file's
// facade class, or through a row of one. The tables are private top-level `val`s, which kotlinc compiles to private static final
// fields that the file's own functions read with `getstatic`. `java.util.Arrays.fill` is called by name: Kotlin's `IntArray.fill` is
// a standard-library call, not a JDK row.
private val TABLE: IntArray = intArrayOf(1, 2, 3, 4)
private val SRC: IntArray = intArrayOf(5, 6, 7, 8)
private val GRID: Array<IntArray> = arrayOf(intArrayOf(1, 2), intArrayOf(3, 4))

fun fillTable(v: Int) {
    java.util.Arrays.fill(TABLE, v)
}

fun fillRow(r: Int, v: Int) {
    java.util.Arrays.fill(GRID[r], v)
}

fun copyInto(n: Int) {
    System.arraycopy(SRC, 0, TABLE, 0, n)
}

fun shiftTable(n: Int) {
    System.arraycopy(TABLE, 0, TABLE, 1, n)
}

fun shiftRow(r: Int, n: Int) {
    System.arraycopy(GRID[r], 0, GRID[r], 1, n)
}

fun fillAny(a: IntArray, v: Int) {
    java.util.Arrays.fill(a, v)
}

fun clearViaWrapper(v: Int) {
    fillAny(TABLE, v)
}

fun readInto(dst: IntArray, n: Int) {
    System.arraycopy(TABLE, 0, dst, 0, n)
}

object OwnJdkStaticFillDriver {
    @JvmStatic
    fun run() {
        fillTable(9)
        copyInto(2)
        shiftTable(0)
        shiftTable(2)
        fillRow(1, 4)
        shiftRow(0, 1)
        clearViaWrapper(3)
    }
}
