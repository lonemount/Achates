// achates-fixture
// source: tricky-source
// feature: ShortCircuitEffect
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:short-circuit-and, tricky:short-circuit-or, tricky:short-circuit-effect, pitfall:bounds-checks

package tricky

// Twin of the Java file. An assignment is not an expression in Kotlin, so the right operand with a write is an inline
// `run { a[0] = x; a[0] }`: a block whose last value is the stored one (kotlinc inlines it; no call remains). `&&` and `||`
// short-circuit as in Java, so the writes and the throws sit on the same side of each test.
fun andWrite(a: IntArray, x: Int): Int {
    val r = x > 0 && run { a[0] = x; a[0] } > 5
    return if (r) 1 else 0
}

fun orWrite(a: IntArray, x: Int): Boolean = x > 0 || run { a[0] = -x; a[0] } < 0

fun nested(a: IntArray, x: Int, y: Int): Boolean =
    (x > 0 && run { a[0] = 1; a[0] } > 0) || (y > 0 && run { a[1] = 2; a[1] } > 0)

fun notAnd(a: IntArray, x: Int): Int = if (!(x > 0 && run { a[0] = x; a[0] } > 0)) 1 else 0

fun branchOnWrite(a: IntArray, x: Int): Int {
    if (x != 0 && run { a[0] += x; a[0] } > 10) {
        return 1
    }
    return 0
}

fun guardedDivide(x: Int, d: Int): Boolean = d != 0 && x / d > 2

fun guardedRem(x: Int, d: Int): Boolean = d == 0 || x % d == 0

fun unguarded(x: Int, d: Int): Boolean = x > 0 && x / d > 2

fun inRangePositive(a: IntArray, i: Int): Boolean = i >= 0 && i < a.size && a[i] > 0

fun outOfRangeOrZero(a: IntArray, i: Int): Boolean = i < 0 || i >= a.size || a[i] == 0

fun wrongOrder(a: IntArray, i: Int): Boolean = a[i] > 0 && i >= 0

fun ternaryWrite(a: IntArray, c: Boolean): Int = if (c) run { a[0] = 1; 1 } else run { a[1] = 2; 2 }

fun writeBool(b: BooleanArray, i: Int, x: Int): Boolean {
    b[i] = x > 0 && x < 10
    return b[i]
}

fun countWhile(a: IntArray, n: Int): Int {
    var i = 0
    while (i < n && a[i] != 0) {
        i++
    }
    return i
}
