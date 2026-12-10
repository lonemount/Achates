// achates-fixture
// source: tricky-source
// feature: TernaryMixedWidth
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@long

package tricky

// Twin of the Java file. Kotlin does not widen an `Int` arm to `Long` by itself (the type of `if (f) a else b` with an `Int`
// and a `Long` is not `Long`): the int arm is widened by hand with `toLong()`, an i2l before the join. The last two
// functions narrow the long result back.
fun intLong(f: Boolean, a: Int, b: Long): Long = if (f) a.toLong() else b
fun longInt(f: Boolean, a: Long, b: Int): Long = if (f) a else b.toLong()
fun mixedCondition(a: Int, b: Long): Long = if (a > 0) a.toLong() else b
fun sumArms(a: Int, b: Int, c: Long): Long = if (a < b) a + c else b + c
fun constArms(f: Boolean): Long = if (f) 1L else 2L
fun narrowed(f: Boolean, a: Int, b: Long): Int = (if (f) a.toLong() else b).toInt()
fun narrowedSum(a: Int, b: Long): Int = (if (a > 0) a + b else b).toInt()
