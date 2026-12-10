// achates-fixture
// source: ownership-rule
// feature: OwnTabIJ
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package ownership

// Twin of the Java file: `t[i] = t[j]` copies an element value, not a reference.
fun tab(t: IntArray, i: Int, j: Int) {
    t[i] = t[j]
}

fun tab2(m: Array<IntArray>, i: Int, j: Int) {
    m[i][0] = m[j][0]
}

fun tabLong(t: LongArray, i: Int, j: Int) {
    t[i] = t[j]
}
