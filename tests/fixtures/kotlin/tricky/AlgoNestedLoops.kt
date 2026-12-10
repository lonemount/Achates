// achates-fixture
// source: tricky-source
// feature: AlgoNestedLoops
// compilers: kotlinc
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-nested-loops, pitfall:overflow@int, pitfall:overflow@long, rule:params-borrowed
// method: triSum(I)I
// bound: n in 0..300
// method: triSumLong(J)J
// bound: n in 0..300
// method: pairXor([I)I
// method: countPairs([JJ)I
// method: gridMax([II)I
// bound: w in 1..8

package tricky

// Twin of the Java file (M8-F1): the same methods over `Int`, `Long`, `IntArray` and `LongArray`, with `while` loops.
fun triSum(n: Int): Int {
    var acc = 0
    var i = 0
    while (i < n) {
        var j = 0
        while (j < i) {
            acc += i * j
            j++
        }
        i++
    }
    return acc
}

fun triSumLong(n: Long): Long {
    var acc = 0L
    var i = 0L
    while (i < n) {
        var j = 0L
        while (j < i) {
            acc += i * j
            j++
        }
        i++
    }
    return acc
}

fun pairXor(a: IntArray): Int {
    var acc = 0
    var i = 0
    while (i < a.size) {
        var j = i + 1
        while (j < a.size) {
            acc = acc xor (a[i] + a[j])
            j++
        }
        i++
    }
    return acc
}

fun countPairs(a: LongArray, t: Long): Int {
    var c = 0
    var i = 0
    while (i < a.size) {
        var j = i + 1
        while (j < a.size) {
            if (a[i] + a[j] == t) {
                c++
            }
            j++
        }
        i++
    }
    return c
}

fun gridMax(a: IntArray, w: Int): Int {
    var best = 0
    var row = 0
    while (row + w <= a.size) {
        var s = 0
        var k = 0
        while (k < w) {
            s += a[row + k]
            k++
        }
        if (row == 0 || s > best) {
            best = s
        }
        row += w
    }
    return best
}
