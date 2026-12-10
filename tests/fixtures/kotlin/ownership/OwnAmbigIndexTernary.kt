// achates-fixture
// source: ownership-rule
// feature: OwnAmbigIndexTernary
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths

package ownership

// Twin of the Java file: two paths that differ only in an index.
fun idxTernary(m: Array<IntArray>, c: Boolean) {
    val t = if (c) m[0] else m[1]
    t[0] = 1
}
