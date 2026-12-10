// achates-fixture
// source: ownership-rule
// feature: OwnLenReassigned
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership

// Twin of the Java file. A Kotlin parameter cannot be assigned, so `x` is a local that holds the parameter's own array (a copy
// of the binding, `Ref((P(1)))`), the path of `t` reads its length, and the assignment to `x` ends the path.
fun lenReassigned(m: Array<IntArray>, a: IntArray, b: IntArray) {
    var x = a
    val t = m[x.size and 1]
    x = b
    t[0] = 1
}
