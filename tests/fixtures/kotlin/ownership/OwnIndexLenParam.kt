// achates-fixture
// source: ownership-rule
// feature: OwnIndexLenParam
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths, rule:merge-paths

package ownership

// Twin of the Java file, without `last`: `m.size` on an Array<IntArray> is preceded by a checkcast that the lifter refuses
// (the note of M3-F5, `ArrNested.kt`), and that would add a second code. The length of a parameter's own IntArray in an index is
// the rule: `lenOfParam`, and `twoParams` (docs/ownership.md section 11 example 9), where both arms make one path.
fun lenOfParam(m: Array<IntArray>, a: IntArray, x: Int) {
    m[a.size and 1][0] = x
}

fun twoParams(m: Array<IntArray>, a: IntArray, b: IntArray, c: Int) {
    var x = a
    val t: IntArray
    if ((c and 1) == 0) {
        t = m[x.size and 1]
    } else {
        x = b
        t = m[x.size and 1]
    }
    t[0] = 7
}
