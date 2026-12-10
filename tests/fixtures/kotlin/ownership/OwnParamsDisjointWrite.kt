// achates-fixture
// source: ownership-rule
// feature: OwnParamsDisjointWrite
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package ownership

// Twin of the Java file: writes to two different array parameters; the arguments are disjoint (`disjoint(a, b)`).
fun copyFirst(a: IntArray, b: IntArray) {
    a[0] = b[0]
    b[1] = a[1]
}

fun swapAt(a: IntArray, b: IntArray, i: Int) {
    val t = a[i]
    a[i] = b[i]
    b[i] = t
}

fun addInto(a: IntArray, b: IntArray) {
    var i = 0
    while (i < a.size && i < b.size) {
        a[i] += b[i]
        i++
    }
}
