// achates-fixture
// source: tricky-source
// feature: AlgoGcdEdge
// compilers: kotlinc
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-gcd-edge, tricky:recursion-direct, pitfall:remainder-sign@int, pitfall:remainder-sign@long, corner:min-div-minus-one@int

package tricky

// Twin of the Java file (M8-F1): the same Euclid loop and recursion; `%` is `irem`/`lrem` with the dividend's sign.
fun gcdIter(a0: Int, b0: Int): Int {
    var a = a0
    var b = b0
    while (b != 0) {
        val t = a % b
        a = b
        b = t
    }
    return a
}

fun gcdIterLong(a0: Long, b0: Long): Long {
    var a = a0
    var b = b0
    while (b != 0L) {
        val t = a % b
        a = b
        b = t
    }
    return a
}

fun gcdAbs(a: Int, b: Int): Int = Math.abs(gcdIter(a, b))

fun gcdRec(a: Int, b: Int): Int {
    if (b == 0) {
        return a
    }
    return gcdRec(b, a % b)
}

fun gcdRecLong(a: Long, b: Long): Long {
    if (b == 0L) {
        return a
    }
    return gcdRecLong(b, a % b)
}

fun gcdSame(a: Int, b: Int): Int = if (gcdIter(a, b) == gcdRec(a, b)) 1 else 0
