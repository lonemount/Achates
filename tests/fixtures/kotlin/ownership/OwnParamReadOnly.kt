// achates-fixture
// source: ownership-rule
// feature: OwnParamReadOnly
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package ownership

// Twin of the Java file: reads only, so no parameter is written. `sumRows` takes the row count as a parameter: `m.size` on an
// Array<IntArray> is preceded by a checkcast that the lifter refuses (the note of M3-F5, `ArrNested.kt`).
fun sum(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun sumRows(m: Array<IntArray>, n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        var j = 0
        while (j < m[i].size) {
            s += m[i][j]
            j++
        }
        i++
    }
    return s
}

fun sumLong(a: LongArray): Long {
    var s = 0L
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}
