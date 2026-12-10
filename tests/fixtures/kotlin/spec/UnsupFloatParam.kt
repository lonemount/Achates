// achates-fixture
// source: jvm-spec
// feature: UnsupFloatParam
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec

// Twin of the Java file: a `Float` or `Double` that is only passed through, ignored or returned. The type of the parameter or of
// the return is FLOAT.
fun passFloat(x: Float): Float = x
fun passDouble(x: Double): Double = x
fun ignoreFloat(a: Int, f: Float): Int = a
fun ignoreDouble(d: Double, b: Long): Long = b
fun secondFloat(a: Int, f: Float): Float = f
