// achates-fixture
// source: jvm-spec
// feature: ArrNested
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: set
// method: rowLen
// method: sumRows
// method: fillRows
// method: swapCells
// method: incrementRow
// method: setFirst
// method: replaceRow
// bound: k in -2..8
// method: moveThenWrite
// method: rows
// method: sumAll
// method: fillAll

//
//
//
//
//
//
//
//
//
package spec

// Twin of the Java file: Array<IntArray> is an int[][]; m[i][j] is aaload then iaload. The only row a function may store is a fresh IntArray
// (`replaceRow`, `moveThenWrite`). `m.size` on the outer Array<IntArray> is preceded by `checkcast [Ljava/lang/Object;` (kotlinc's generic Array<T>).
// From M4 ir-spec L36 lifts it: the operand is an array of arrays (`[[I`), which is an array of `Object`, so the cast cannot throw and writes no
// statement. `rows`, `sumAll` and `fillAll` use it and are ACCEPT parts; `sumRows` and `fillRows` do the same work with the row count as a parameter.
fun get(m: Array<IntArray>, i: Int, j: Int): Int = m[i][j]

fun set(m: Array<IntArray>, i: Int, j: Int, v: Int) {
    m[i][j] = v
}

fun rows(m: Array<IntArray>): Int = m.size

fun rowLen(m: Array<IntArray>, i: Int): Int = m[i].size

fun sumRows(m: Array<IntArray>, n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        var j = 0
        while (j < m[i].size) {
            s += m[i][j]
            j++
        }
        i++
    }
    return s
}

fun fillRows(m: Array<IntArray>, n: Int, v: Int) {
    var i = 0
    while (i < n) {
        var j = 0
        while (j < m[i].size) {
            m[i][j] = v + i + j
            j++
        }
        i++
    }
}

fun sumAll(m: Array<IntArray>): Int {
    var s = 0
    var i = 0
    while (i < m.size) {
        var j = 0
        while (j < m[i].size) {
            s += m[i][j]
            j++
        }
        i++
    }
    return s
}

fun fillAll(m: Array<IntArray>, v: Int) {
    var i = 0
    while (i < m.size) {
        var j = 0
        while (j < m[i].size) {
            m[i][j] = v + i + j
            j++
        }
        i++
    }
}

fun swapCells(m: Array<IntArray>, i: Int, j: Int, k: Int, l: Int) {
    val t = m[i][j]
    m[i][j] = m[k][l]
    m[k][l] = t
}

fun incrementRow(m: Array<IntArray>, i: Int) {
    val r = m[i]
    var j = 0
    while (j < r.size) {
        r[j]++
        j++
    }
}

fun setFirst(m: Array<IntArray>, i: Int, v: Int) {
    val r = m[i]
    r[0] = v
}

fun replaceRow(m: Array<IntArray>, i: Int, k: Int) {
    m[i] = IntArray(k)
}

fun moveThenWrite(m: Array<IntArray>, i: Int) {
    val t = IntArray(4)
    m[i] = t
    t[0] = 1
}
