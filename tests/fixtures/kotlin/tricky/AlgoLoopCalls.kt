// achates-fixture
// source: tricky-source
// feature: AlgoLoopCalls
// compilers: kotlinc
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-loop-calls, rule:params-borrowed
// method: sumSquares([I)I
// method: gcdAll([I)I
// method: popTotal([J)I
// method: iterate(II)I
// bound: n in -3..500
// method: argMax([I)I
// method: sq(I)I
// method: gcd(II)I
// method: pop(J)I
// method: step(I)I
// method: better(II)Z

package tricky

// Twin of the Java file (M8-F1).
fun sq(x: Int): Int = x * x

fun gcd(a0: Int, b0: Int): Int {
    var a = a0
    var b = b0
    while (b != 0) {
        val t = a % b
        a = b
        b = t
    }
    return a
}

fun pop(x0: Long): Int {
    var x = x0
    var c = 0
    while (x != 0L) {
        x = x and (x - 1)
        c++
    }
    return c
}

fun step(x: Int): Int = x * 1103515245 + 12345

fun better(x: Int, y: Int): Boolean = x > y

fun sumSquares(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += sq(a[i])
        i++
    }
    return s
}

fun gcdAll(a: IntArray): Int {
    var g = 0
    var i = 0
    while (i < a.size) {
        g = gcd(g, a[i])
        i++
    }
    return g
}

fun popTotal(a: LongArray): Int {
    var c = 0
    var i = 0
    while (i < a.size) {
        c += pop(a[i])
        i++
    }
    return c
}

fun iterate(x0: Int, n: Int): Int {
    var x = x0
    var i = 0
    while (i < n) {
        x = step(x)
        i++
    }
    return x
}

fun argMax(a: IntArray): Int {
    var best = -1
    var i = 0
    while (i < a.size) {
        if (best < 0 || better(a[i], a[best])) {
            best = i
        }
        i++
    }
    return best
}
