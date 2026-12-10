// achates-fixture
// source: pitfall
// feature: PitCompareWidening
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:compare-widening@int, pitfall:compare-widening@long

package pitfall

// Twin of the Java file. Kotlin does not widen an `Int` for `==` against a `Long` (it is an error), so the widening is written
// out (`a.toLong() == b`, `i2l` then `lcmp`); `<` between the two goes through `compareTo` and widens by itself. Narrowing the
// `Long` (`l2i`) throws the high bits away. `unsignedEq` masks the `Int` to its 32 bits.
fun eqWiden(a: Int, b: Long): Boolean = a.toLong() == b
fun eqNarrow(a: Int, b: Long): Boolean = a == b.toInt()
fun unsignedEq(a: Int, b: Long): Boolean = (a.toLong() and 0xFFFFFFFFL) == b
fun ltWiden(a: Int, b: Long): Boolean = a < b
fun ltNarrow(a: Int, b: Long): Boolean = a < b.toInt()
fun sumWide(a: Int, b: Int): Boolean = a.toLong() + b > Int.MAX_VALUE
fun sumNarrow(a: Int, b: Int): Boolean = a + b > Int.MAX_VALUE - 1
fun sumNarrowLong(a: Int, b: Int): Boolean = (a + b).toLong() > Int.MAX_VALUE - 1L
fun fitsInt(x: Long): Boolean = x.toInt().toLong() == x
fun negIsHigh(a: Int): Boolean = a < 0 && (a.toLong() and 0xFFFFFFFFL) > Int.MAX_VALUE
fun order(a: Int, b: Long): Int {
    if (a > b) return 1
    if (a.toLong() == b) return 0
    return -1
}
