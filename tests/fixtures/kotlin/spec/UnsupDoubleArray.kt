// achates-fixture
// source: jvm-spec
// feature: UnsupDoubleArray
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec

// Twin of the Java file: DoubleArray and FloatArray as parameter, return or allocation are refused with FLOAT. (The size of an
// `Array<DoubleArray>` is not asked: it would add a checkcast, the reason of another rule.)
fun lenDouble(a: DoubleArray): Int = a.size
fun lenFloat(a: FloatArray): Int = a.size
fun ignoreRowsDouble(m: Array<DoubleArray>, x: Int): Int = x
fun lenNewDouble(n: Int): Int = DoubleArray(n).size
fun lenNewFloat(n: Int): Int = FloatArray(n).size
fun makeDoubles(n: Int): DoubleArray = DoubleArray(n)
fun ignoreDoubles(x: Int, a: DoubleArray): Int = x
