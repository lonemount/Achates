// achates-fixture
// source: ownership-rule
// feature: OwnNullElemsNew2D
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements

package ownership

// Twin of the Java file: `arrayOfNulls<IntArray>(n)` is an anewarray, an array of null rows. The length of an
// Array<IntArray?> is read with a `checkcast [Ljava/lang/Object;` first (the note of M3-F5, `ArrNested.kt`), a second code, so
// these functions use the count `n` and never `g.size`.
fun rowsOnly(n: Int): Int {
    val g = arrayOfNulls<IntArray>(n)
    return n
}

fun rowsReturned(n: Int): Array<IntArray?> = arrayOfNulls<IntArray>(n)

fun filled(n: Int): Array<IntArray?> {
    val g = arrayOfNulls<IntArray>(n)
    var i = 0
    while (i < n) {
        g[i] = IntArray(3)
        i++
    }
    return g
}
