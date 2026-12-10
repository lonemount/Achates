// achates-fixture
// source: ownership-rule
// feature: OwnMutableStaticClinitOk
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: scale(I)I
// method: widen(J)J
// method: narrow(I)I

package ownership

// Twin of the Java file: three `static final` fields of the facade class that `<clinit>` assigns by `putstatic`, and readers. The
// initializers read a private table so that kotlinc cannot fold them into a `ConstantValue` (a top-level `val` with a literal can be
// one): `N` is 12, `BIG` is 2^40 and `B` is the byte -56.
private val SEED = intArrayOf(5, 7)

private val N: Int = SEED[0] + SEED[1]

private val BIG: Long = 1L shl 40

private val B: Byte = (200).toByte()

fun scale(x: Int): Int = x * N

fun widen(x: Long): Long = x + BIG

fun narrow(x: Int): Int = x + B
