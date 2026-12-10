// achates-fixture
// source: jvm-spec
// feature: StaticTableSharedRow
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: soloAt(I)I
// method: distinctAt(II)I
// method: gridAt(II)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// method: aAt(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// method: bAt(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none

package spec

// Twin of the Java file. GRID's rows 0 and 1 are one array (`arrayOf(r, r)`), A and B name one array (`B = A`), SOLO is reached
// by nothing else, DISTINCT has two rows with equal contents and two arrays. R is a field of its own because a Kotlin property
// initializer has no local variable, and the rows of GRID are R. Sharing is refused rather than expanded (docs/ir-spec.md 2.7,
// L38.5): the reads of GRID, A and B are `CLINIT_SIDE_EFFECT`, those of SOLO and DISTINCT are accepted.
private val R: IntArray = intArrayOf(1, 2)
private val GRID: Array<IntArray> = arrayOf(R, R)
private val A: IntArray = intArrayOf(7, 7)
private val B: IntArray = A
private val SOLO: IntArray = intArrayOf(9, 9, 9)
private val DISTINCT: Array<IntArray> = arrayOf(intArrayOf(1, 2), intArrayOf(1, 2))

fun gridAt(r: Int, c: Int): Int = GRID[r][c]

fun aAt(i: Int): Int = A[i]

fun bAt(i: Int): Int = B[i]

fun soloAt(i: Int): Int = SOLO[i]

fun distinctAt(r: Int, c: Int): Int = DISTINCT[r][c]
