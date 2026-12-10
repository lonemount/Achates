// achates-fixture
// source: ownership-rule
// feature: MutualBoundRefLoopBody
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: run([III)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, c in -5..5
// method: entry([III)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, c in -5..5

package ownership

// One method: a loop that carries two references; two branches merge inside the loop's body and lead back to the repeat. `entry` is outside.
fun run(a: IntArray, n: Int, c: Int): Int {
    val t = IntArray(4)
    var s = c
    var i = 0
    while (i < n) {
        if ((i and 1) == 0) {
            t[0] = t[0] + a[0]
            s = s + 1
        } else {
            a[1] = a[1] + t[1]
            s = s + 2
        }
        i = i + 1
    }
    return s + t[0] + a[1]
}

fun entry(a: IntArray, n: Int, c: Int): Int {
    return run(a, n, c)
}
