// achates-fixture
// source: ownership-rule
// feature: OwnJoinIndexOnly
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:merge-paths

package ownership

// Twin of the Java file: `if (c) m[i] else m[i]` is the same path on both arms.
fun sameIndex(m: Array<IntArray>, i: Int, c: Boolean) {
    val t = if (c) m[i] else m[i]
    t[0] = 1
}
