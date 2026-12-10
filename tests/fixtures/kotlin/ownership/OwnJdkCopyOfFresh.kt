// achates-fixture
// source: ownership-rule
// feature: OwnJdkCopyOfFresh
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics, rule:callee-models
// method: snapshot(I)[I
// bound: n in -3..40
// method: snapshotRow(II)[I
// bound: n in -3..40
// method: dropped(I)I
// bound: n in -3..40
// method: independent(I)I
// method: sameLength(I)I
// method: emptyCopy()[I
// method: twoCopies(I)I

package ownership

// Twin of the Java file (docs/ownership.md 5.2, "Fresh copyOf results"): `java.util.Arrays.copyOf` of a private top-level table
// returns a fresh array at every length. The result of the Java call is a platform type, which kotlinc tests with
// `Intrinsics.checkNotNullExpressionValue` (L29). A dropped result is still evaluated, so `dropped` keeps the call.
private val TABLE: IntArray = intArrayOf(2, 3, 5, 7)
private val GRID: Array<IntArray> = arrayOf(intArrayOf(1, 2, 3), intArrayOf(4, 5, 6))

fun snapshot(n: Int): IntArray = java.util.Arrays.copyOf(TABLE, n)

fun snapshotRow(r: Int, n: Int): IntArray = java.util.Arrays.copyOf(GRID[r], n)

fun dropped(n: Int): Int {
    java.util.Arrays.copyOf(TABLE, n)
    return n
}

fun independent(v: Int): Int {
    val c = java.util.Arrays.copyOf(TABLE, 4)
    c[0] = v
    return c[0] * 16 + TABLE[0]
}

fun sameLength(v: Int): Int {
    val c = java.util.Arrays.copyOf(TABLE, TABLE.size)
    c[1] = v
    return c[1] * 16 + TABLE[1]
}

fun emptyCopy(): IntArray = java.util.Arrays.copyOf(TABLE, 0)

fun twoCopies(v: Int): Int {
    val a = java.util.Arrays.copyOf(TABLE, 4)
    val b = java.util.Arrays.copyOf(TABLE, 4)
    a[2] = v
    return a[2] * 16 + b[2]
}
