// achates-fixture
// source: ownership-rule
// feature: OwnAmbigParamTernary
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths

package ownership

// Twin of the Java file: `if (c) a else b` has two paths, and the write uses the join.
fun pick(a: IntArray, b: IntArray, c: Boolean) {
    val t = if (c) a else b
    t[0] = 1
}
