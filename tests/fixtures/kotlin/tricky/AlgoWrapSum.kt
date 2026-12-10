// achates-fixture
// source: tricky-source
// feature: AlgoWrapSum
// compilers: kotlinc
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-wrap-sum, pitfall:overflow@int, pitfall:overflow@long, rule:params-borrowed
// method: sum([I)I
// method: sumLong([J)J
// method: sumWiden([I)J
// method: product([I)I
// method: productLong([J)J
// method: sumSquares(I)I
// bound: n in -2..2000
// method: powInt(II)I
// bound: e in -2..70
// method: powLong(JI)J
// bound: e in -2..70

package tricky

// Twin of the Java file (M8-F1).
fun sum(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun sumLong(a: LongArray): Long {
    var s = 0L
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun sumWiden(a: IntArray): Long {
    var s = 0L
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun product(a: IntArray): Int {
    var p = 1
    var i = 0
    while (i < a.size) {
        p *= a[i]
        i++
    }
    return p
}

fun productLong(a: LongArray): Long {
    var p = 1L
    var i = 0
    while (i < a.size) {
        p *= a[i]
        i++
    }
    return p
}

fun sumSquares(n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        s += i * i
        i++
    }
    return s
}

fun powInt(b: Int, e: Int): Int {
    var r = 1
    var i = 0
    while (i < e) {
        r *= b
        i++
    }
    return r
}

fun powLong(b: Long, e: Int): Long {
    var r = 1L
    var i = 0
    while (i < e) {
        r *= b
        i++
    }
    return r
}
