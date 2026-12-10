// achates-fixture
// source: pitfall
// feature: PitEvalOrderOperands
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:eval-order, pitfall:bounds-checks

package pitfall

// Twin of the Java file. Kotlin has no assignment expression, so a write in an operand is an inline `run { a[0] = 5; 5 }`.
// `a[i]++` and `++a[i]` are expressions in Kotlin and read and write as Java's do. Operands are evaluated left to right.
fun readThenWrite(a: IntArray): Int = a[0] + run { a[0] = 5; 5 }

fun writeThenRead(a: IntArray): Int = run { a[0] = 5; 5 } + a[0]

fun postIncElem(a: IntArray, i: Int): Int = a[i]++ + a[i]

fun preIncElem(a: IntArray, i: Int): Int = ++a[i] + a[i]

fun bothSides(a: IntArray, b: IntArray): Int =
    run { a[0] = 1; 1 } + run { b[0] = a[0] + 1; b[0] } + a[0] + b[0]

fun storeInOperand(a: IntArray, b: IntArray, i: Int): Int =
    run { b[i] = a[i] + 1; b[i] } * 2 + b[i]

fun productWrite(a: IntArray): Int = a[0] * run { a[0] = 4; 4 }

fun divisorWrite(a: IntArray, x: Int): Int = x / run { a[0] = x - 1; x - 1 }

fun condWrite(a: IntArray, x: Int): Int = if (run { a[0] = x; x } > 0) a[0] else -a[0]

fun aliasWrite(a: IntArray): Int {
    val t = a
    return a[0] * 10 + run { t[0] = 3; 3 } + a[0]
}

fun longOperand(a: LongArray, x: Long): Long = a[0] + run { a[0] = x; x } * a[0]

fun byteOperand(a: ByteArray, x: Int): Int = a[0] + run { a[0] = x.toByte(); a[0] }
