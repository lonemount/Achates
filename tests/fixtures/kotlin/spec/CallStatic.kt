// achates-fixture
// source: jvm-spec
// feature: CallStatic
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: twice(I)I
// method: callInt(I)I
// method: addInts(II)I
// method: callNested(II)I
// method: cube(J)J
// method: callLong(J)J
// method: mix(IJI)J
// method: callMix(IJ)J
// method: callMixConst(J)J
// method: narrow(J)I
// method: callNarrow(II)I
// method: isPos(I)Z
// method: callBool(II)Z
// method: pick(ZII)I
// method: callPick(II)I

//
//
//
package spec

// Twin of the Java file: invokestatic with int, long and mixed descriptors, top-level functions in `CallStaticKt`. `callPick` calls `pick`, which has a
// `Boolean` parameter, with the result of `isPos`, a callee that returns `Z`: that value is in range of `Z` (ir-spec L19 (d), 3.2.3 rule 6), so the call is linked and `callPick` is an ACCEPT.
fun twice(x: Int): Int = x + x
fun callInt(x: Int): Int = twice(x) + 1
fun addInts(a: Int, b: Int): Int = a + b
fun callNested(a: Int, b: Int): Int = addInts(twice(a), b)
fun cube(x: Long): Long = x * x * x
fun callLong(x: Long): Long = cube(x) - 1L
fun mix(a: Int, b: Long, c: Int): Long = a * 1000000L + b - c
fun callMix(a: Int, b: Long): Long = mix(a, b, a + 1)
fun callMixConst(b: Long): Long = mix(3, b, -4)
fun narrow(x: Long): Int = (x shr 3).toInt()
fun callNarrow(a: Int, b: Int): Int = narrow((a.toLong() shl 16) + b)
fun isPos(x: Int): Boolean = x > 0
fun callBool(a: Int, b: Int): Boolean = isPos(a - b)
fun pick(c: Boolean, a: Int, b: Int): Int = if (c) a else b
fun callPick(a: Int, b: Int): Int = pick(isPos(a), a, b)
