// achates-fixture
// source: ownership-rule
// feature: OwnNestedRowWrite
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package ownership

// Twin of the Java file: `m[i][j] = x` on an Array<IntArray> parameter is an aaload of the row and then an iastore.
fun rowWrite(m: Array<IntArray>, i: Int, j: Int, x: Int) {
    m[i][j] = x
}

fun rowAdd(m: Array<IntArray>, i: Int, j: Int, x: Int) {
    m[i][j] += x
}

fun cube(c: Array<Array<IntArray>>, i: Int, j: Int, k: Int, x: Int) {
    c[i][j][k] = x
}
