// achates-fixture
// source: ownership-rule
// feature: OwnJoinThenReassign
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:merge-paths

package ownership

// Twin of the Java file: the rule is on uses, so a join that is assigned again before it is read, or never read, is fine.
fun rejoined(a: IntArray, b: IntArray, c: Boolean) {
    var t = if (c) a else b
    t = a
    t[0] = 1
}

fun unusedJoin(a: IntArray, b: IntArray, c: Boolean): Int {
    val t = if (c) a else b
    return if (c) 1 else 0
}
