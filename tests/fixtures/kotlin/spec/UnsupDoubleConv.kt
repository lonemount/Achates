// achates-fixture
// source: jvm-spec
// feature: UnsupDoubleConv
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec

// Twin of the Java file: `toDouble().toInt()` is `i2d` and `d2i`, `toFloat().toInt()` on a Long is `l2f` and `f2i`, and so on.
// The signatures use Int and Long only, so every reason is the FLOAT of an instruction.
fun intViaDouble(x: Int): Int = x.toDouble().toInt()
fun longViaFloat(x: Long): Int = x.toFloat().toInt()
fun longViaDouble(x: Long): Long = x.toDouble().toLong()
fun intViaFloatToLong(x: Int): Long = x.toFloat().toLong()
