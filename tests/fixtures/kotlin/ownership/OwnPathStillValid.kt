// achates-fixture
// source: ownership-rule
// feature: OwnPathStillValid
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths

package ownership

// Twin of the Java file: a path stays usable while the slots on it and the locals in its expressions are as they were.
fun otherSlot(m: Array<IntArray>) {
    val t = m[0]
    m[1] = IntArray(2)
    t[0] = 1
}

fun deadPath(m: Array<IntArray>) {
    val t = m[0]
    t[0] = 1
    m[0] = IntArray(2)
}

fun scalarWrite(m: Array<IntArray>) {
    val t = m[0]
    m[0][1] = 5
    t[0] = 1
}
