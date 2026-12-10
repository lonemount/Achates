// achates-fixture
// source: ownership-rule
// feature: OwnLocalReborrow
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:access-paths

package ownership

// Twin of the Java file: locals are reborrows of the parameter's array or of a row of it.
fun reborrow(a: IntArray) {
    val t = a
    t[0] = 1
}

fun rowReborrow(m: Array<IntArray>, i: Int) {
    val r = m[i]
    r[0] = 1
    val s = r
    s[1] = 2
}

fun readThroughLocal(m: Array<IntArray>, i: Int, j: Int): Int {
    val r = m[i]
    r[j] = r[j] + 1
    return r[j]
}
