// achates-fixture
// source: ownership-rule
// feature: OwnFreshDefensiveCopy
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations

package ownership

// Twin of the Java file: copy a parameter's elements into a fresh array, element by element, and return or store the copy.
fun copy(a: IntArray): IntArray {
    val c = IntArray(a.size)
    var i = 0
    while (i < a.size) {
        c[i] = a[i]
        i++
    }
    return c
}

fun replaceByCopy(m: Array<IntArray>, i: Int) {
    val src = m[i]
    val c = IntArray(src.size)
    var j = 0
    while (j < src.size) {
        c[j] = src[j]
        j++
    }
    m[i] = c
}

fun copyLong(a: LongArray): LongArray {
    val c = LongArray(a.size)
    var i = 0
    while (i < a.size) {
        c[i] = a[i]
        i++
    }
    return c
}
