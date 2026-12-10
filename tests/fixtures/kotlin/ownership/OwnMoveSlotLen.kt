// achates-fixture
// source: ownership-rule
// feature: OwnMoveSlotLen
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership

// Twin of the Java file: the slot's index reads the length of the array that moves.
fun moveSlotLen(m: Array<IntArray>) {
    val t = IntArray(2)
    m[t.size and 1] = t
    t[0] = 1
}
