// achates-fixture
// source: tricky-source
// feature: AlgoEarlyReturn
// compilers: kotlinc
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-early-return, tricky:return-in-nested-loops, rule:params-borrowed
// method: firstNeg([I)I
// method: indexOfLong([JJ)I
// method: findPair([II)I
// method: guarded(II)I
// bound: n in -3..200

package tricky

// Twin of the Java file (M8-F1): the guard and the `return`s inside the loops are the same.
fun firstNeg(a: IntArray): Int {
    if (a.size == 0) {
        return Int.MIN_VALUE
    }
    var i = 0
    while (i < a.size) {
        if (a[i] < 0) {
            return i
        }
        i++
    }
    return -1
}

fun indexOfLong(a: LongArray, x: Long): Int {
    var i = 0
    while (i < a.size) {
        if (a[i] == x) {
            return i
        }
        i++
    }
    return -1
}

fun findPair(a: IntArray, t: Int): Int {
    if (t == Int.MIN_VALUE) {
        return -2
    }
    var i = 0
    while (i < a.size) {
        var j = i + 1
        while (j < a.size) {
            if (a[i] + a[j] == t) {
                return (i shl 16) or j
            }
            j++
        }
        i++
    }
    return -1
}

fun guarded(n: Int, k: Int): Int {
    if (n <= 0) {
        return 0
    }
    if (k == 0) {
        return n
    }
    var i = 0
    while (i < n) {
        if (i * i > k) {
            return i
        }
        i++
    }
    return -n
}
