// achates-fixture
// source: tricky-source
// feature: AlgoGcdIter
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-gcd@int, tricky:algo-gcd@long
// method: gcdEuclid
// method: gcdEuclidLong
// method: gcdSubtract
// bound: a in 1..2000, b in 1..2000
// method: gcdBinary
// bound: a in 0..100000, b in 0..100000
// method: lcmSmall
// bound: a in 1..2000, b in 1..2000

package tricky

// Twin of the Java file. Iterative gcd. Euclid with `%` ends for every input, MIN included (`MIN % -1` is 0, it does not
// throw); the subtraction form takes up to `max(a, b)` turns, so its parameters are bounded to positive values; the binary form
// shifts out common factors of 2 first and ends for non-negative inputs. `lcmSmall` calls `gcdEuclid`, a static call
// (`invokestatic`).
fun gcdEuclid(a: Int, b: Int): Int {
    var x = a
    var y = b
    while (y != 0) {
        val t = x % y
        x = y
        y = t
    }
    return x
}
fun gcdEuclidLong(a: Long, b: Long): Long {
    var x = a
    var y = b
    while (y != 0L) {
        val t = x % y
        x = y
        y = t
    }
    return x
}
fun gcdSubtract(a: Int, b: Int): Int {
    var x = a
    var y = b
    while (x != y) {
        if (x > y) x -= y
        else y -= x
    }
    return x
}
fun gcdBinary(a: Int, b: Int): Int {
    var x = a
    var y = b
    if (x == 0) return y
    if (y == 0) return x
    var shift = 0
    while (((x or y) and 1) == 0) {
        x = x shr 1
        y = y shr 1
        shift++
    }
    while ((x and 1) == 0) x = x shr 1
    do {
        while ((y and 1) == 0) y = y shr 1
        if (x > y) {
            val t = x
            x = y
            y = t
        }
        y -= x
    } while (y != 0)
    return x shl shift
}
fun lcmSmall(a: Int, b: Int): Int = a / gcdEuclid(a, b) * b
