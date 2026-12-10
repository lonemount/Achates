// achates-fixture
// source: jvm-spec
// feature: ConstInlined
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: top-level `const val` of Int, Long and Boolean. kotlinc inlines each at the use site. The constants are
// private, so the facade class has no getter for them and the judged methods are the functions below.
private const val K = 40000
private const val NEG = -7
private const val DERIVED = K * 2 + NEG
private const val BIG = 1L shl 40
private const val DERIVED_L = BIG + K
private const val YES = true
private const val NO = false
private const val BOTH = YES and NO

fun k(): Int = K
fun neg(): Int = NEG
fun derived(): Int = DERIVED
fun big(): Long = BIG
fun derivedL(): Long = DERIVED_L
fun yes(): Boolean = YES
fun no(): Boolean = NO
fun both(): Boolean = BOTH
fun addK(x: Int): Int = x + K
fun addBig(x: Long): Long = x + BIG
fun widenK(x: Int): Long = x + K.toLong()
fun andYes(b: Boolean): Boolean = b and YES
fun orNo(b: Boolean): Boolean = b or NO
