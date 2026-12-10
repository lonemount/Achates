// achates-fixture
// source: promoted:review-M3-T1c
// feature: Kt
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: first([I)I
// method: firstOrNeg([I)I
// method: lenOrZero([I)I
// method: bang([I)I
// method: fill([II)V
// method: sumTo([II)I
// bound: n in -3..12
// method: mk(I)[I
// bound: n in -3..12
// method: swap([III)V
// method: lastByte([B)I
// method: countTrue([Z)I
// method: cell([[III)I
// method: elvisChain([I[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: whenNull([I)I
// method: copyFirst([I[I)V
// method: nothing([I)V

// Reviewer fixture (M3-T1c, L29 with kotlinc 2.4.20's array code). checkNotNullParameter at the start of every public function with a non-null array parameter (a text entry and the call: one check.nonnull), `a!!` (checkNotNull, no text), nullable parameters with `?.`, `?:`, `when (a) { null -> }`, `a?.size`, a for over indices, `IntArray(n)`, a swap through a temporary, a ByteArray read (baload), a BooleanArray count, a row of an Array<IntArray> read by index (aaload, no checkcast: the row's type is IntArray), an elvis chain of two nullable arrays, a copy between two arrays, and a function that returns Unit (V). The bound is on the two parts with an `n` (M3-T4b review). `elvisChain` is lifted and the checker rejects it (docs/ownership.md `merge-paths`): the stack variable at the join of `a ?: b` is `Ref((P(0))) ⊔ Ref((P(1)))`, two paths, and the `arraylength` uses it: AMBIGUOUS_PATH. One comment line, so that no line number moves.
fun first(a: IntArray): Int = a[0]
fun firstOrNeg(a: IntArray?): Int = if (a == null) -1 else a[0]
fun lenOrZero(a: IntArray?): Int = a?.size ?: 0
fun bang(a: IntArray?): Int = a!!.size
fun fill(a: IntArray, v: Int) { for (i in a.indices) { a[i] = v } }
fun sumTo(a: IntArray, n: Int): Int { var s = 0; var i = 0; while (i < n && i < a.size) { s += a[i]; i++ }; return s }
fun mk(n: Int): IntArray = IntArray(if (n < 0) 0 else n)
fun swap(a: IntArray, i: Int, j: Int) { val t = a[i]; a[i] = a[j]; a[j] = t }
fun lastByte(b: ByteArray): Int = b[b.size - 1].toInt()
fun countTrue(z: BooleanArray): Int { var c = 0; for (x in z) { if (x) c++ }; return c }
fun cell(m: Array<IntArray>, i: Int, j: Int): Int = m[i][j]
fun elvisChain(a: IntArray?, b: IntArray?): Int = (a ?: b ?: return -1).size
fun whenNull(a: IntArray?): Int = when (a) { null -> 0; else -> a.size }
fun copyFirst(a: IntArray, b: IntArray) { b[0] = a[0] }
fun nothing(a: IntArray) { if (a.isEmpty()) return; a[0] = 0 }
