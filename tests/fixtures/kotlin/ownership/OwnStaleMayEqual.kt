// achates-fixture
// source: ownership-rule
// feature: OwnStaleMayEqual
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership

// Twin of the Java file: two slots that may be one (`m[i]` and `m[j]`).
fun mayEqual(m: Array<IntArray>, i: Int, j: Int) {
    val t = m[i]
    m[j] = IntArray(2)
    t[0] = 1
}
