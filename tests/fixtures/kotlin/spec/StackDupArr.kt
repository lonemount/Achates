// achates-fixture
// source: jvm-spec
// feature: StackDupArr
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file, for the forms Kotlin can write: an element compound assignment (dup2 on the array and the index)
// and an increment or decrement of an element used as a value (the value goes under the pair, as dup_x2 for an Int
// element and dup2_x2 for a Long one, or kotlinc's own sequence of locals). Kotlin has no assignment as an expression, so the
// chained forms are not here.
fun dup2Int(a: IntArray, i: Int, x: Int) {
    a[i] += x
}

fun dup2Long(a: LongArray, i: Int, x: Long) {
    a[i] += x
}

fun dupX2PostDec(a: IntArray, i: Int): Int = a[i]--

fun dupX2PreInc(a: IntArray, i: Int): Int = ++a[i]

fun dup2X2PostInc(a: LongArray, i: Int): Long = a[i]++

fun dup2X2PreDec(a: LongArray, i: Int): Long = --a[i]
