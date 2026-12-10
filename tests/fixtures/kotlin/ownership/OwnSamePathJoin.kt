// achates-fixture
// source: ownership-rule
// feature: OwnSamePathJoin
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:merge-paths

package ownership

// Twin of the Java file: both arms assign the same path, so the join is one path.
fun same(a: IntArray, c: Boolean) {
    val t: IntArray
    if (c) {
        t = a
    } else {
        t = a
    }
    t[0] = 1
}

fun sameTernary(a: IntArray, c: Boolean) {
    val t = if (c) a else a
    t[1] = 2
}
