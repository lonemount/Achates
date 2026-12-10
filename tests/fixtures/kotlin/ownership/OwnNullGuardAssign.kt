// achates-fixture
// source: ownership-rule
// feature: OwnNullGuardAssign
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths

package ownership

// Twin of the Java file: the defensive default is refused, since the arm in which the parameter is null is analysed as it stands.
fun guardAssign(a: IntArray?): Int {
    var b = a
    if (b == null) b = IntArray(1)
    return b[0]
}
