// achates-fixture
// source: promoted:review-M3-T4b
// feature: Arrs
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: fillTwo([I[II)V
// bound: n in -2..6
// method: rows([[II)I
// method: sizeOrNeg([I)I
// method: whenElem([II)I
// method: early([II)I
// bound: n in -2..6
// method: bytes([BI)I
// method: unitWrite([II)V
// method: fresh(I)[I
// bound: n in -2..6
// method: swapRows([[I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: ArrsDriver#run

package review

// Reviewer fixture (M3-T4b, kotlinc's shapes of the M3 statements: Intrinsics.checkNotNullParameter as the check.nonnull of every
// non-null array parameter at entry, L29). Two parameters written in one loop (fillTwo), a row reborrowed and written then read through
// the matrix (rows), a nullable parameter's size (sizeOrNeg), a `when` over an element with writes in its arms (whenElem), a return from
// inside a loop that writes (early), a ByteArray read and written with toByte (bytes), a function returning Unit that writes (unitWrite),
// a fresh array filled and returned (fresh). swapRows stores a row of the parameter into another slot: ALIAS_STORE.
fun fillTwo(a: IntArray, b: IntArray, n: Int) { for (i in 0 until n) { a[i and 1] = i; b[i and 1] = a[i and 1] + 1 } }
fun rows(m: Array<IntArray>, k: Int): Int { val r = m[k and 1]; r[0] = k; return m[k and 1][0] * 10 + r.size }
fun sizeOrNeg(a: IntArray?): Int = a?.size ?: -1
fun whenElem(a: IntArray, i: Int): Int = when (a[i]) { 0 -> { a[i] = 1; 10 } 1 -> 20 else -> { a[i] = a[i] - 1; 30 } }
fun early(a: IntArray, n: Int): Int { for (i in 0 until n) { if (a[i and 1] > 5) return i; a[i and 1] += 2 }; return -1 }
fun bytes(b: ByteArray, i: Int): Int { b[i] = (b[i] + 1).toByte(); return b[i].toInt() }
fun unitWrite(a: IntArray, v: Int) { a[0] = v }
fun fresh(n: Int): IntArray { val t = IntArray(if (n < 0) 0 else n); for (i in 0 until n) { t[i] = i }; return t }
fun swapRows(m: Array<IntArray>) { m[0] = m[1] }

object ArrsDriver {
    @JvmStatic fun run() { val m = arrayOf(IntArray(1), IntArray(1)); swapRows(m); m[0][0] = 1; m[1][0] = m[0][0] + 1 }
}
