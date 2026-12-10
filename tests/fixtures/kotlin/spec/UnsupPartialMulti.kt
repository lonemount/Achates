// achates-fixture
// source: jvm-spec
// feature: UnsupPartialMulti
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none

package spec

// Twin of the Java file: `arrayOfNulls<IntArray>(n)` is the outer array of an int[][] with null rows (anewarray [I), the
// Kotlin spelling of `new int[n][]`. Kotlin has no partial multianewarray from source, so the two-count forms are only in the
// Java file. (The size of the array is not asked: kotlinc would add a checkcast, the reason of another rule.)
fun rowsLocal(n: Int, x: Int): Int {
    val r = arrayOfNulls<IntArray>(n)
    return x
}
fun rowsOnlyReturned(n: Int): Array<IntArray?> = arrayOfNulls<IntArray>(n)
