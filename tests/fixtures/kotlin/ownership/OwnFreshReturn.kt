// achates-fixture
// source: ownership-rule
// feature: OwnFreshReturn
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:null-elements
// method: fresh
// bound: n in -3..40
// method: freshLong
// bound: n in -3..40
// method: freshByte
// bound: n in -3..40
// method: freshConst

package ownership

// Twin of the Java file: a fresh array that is returned.
fun fresh(n: Int): IntArray = IntArray(n)

fun freshLong(n: Int): LongArray = LongArray(n)

fun freshByte(n: Int): ByteArray = ByteArray(n)

fun freshConst(): IntArray = IntArray(5)
