// achates-fixture
// source: ownership-rule
// feature: OwnParamWriteArray
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package ownership

// Twin of the Java file: a write into a parameter's array at an index, in place.
fun write(a: IntArray, i: Int, x: Int) {
    a[i] = x
}

fun writeLong(a: LongArray, i: Int, x: Long) {
    a[i] = x
}

fun increment(a: IntArray, i: Int) {
    a[i]++
}

fun fill(a: IntArray, v: Int) {
    var i = 0
    while (i < a.size) {
        a[i] = v + i
        i++
    }
}
