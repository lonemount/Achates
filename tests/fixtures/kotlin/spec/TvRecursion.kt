// achates-fixture
// source: jvm-spec
// feature: TvRecursion
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-recursion, tricky:recursion
// method: sumTo
// bound: n in -5..200
// method: fact
// bound: n in -5..40
// method: fib
// bound: n in -3..18
// method: gcd
// bound: a in -50..50, b in -50..50
// method: isEven
// bound: n in 0..200
// method: isOdd
// bound: n in 0..200
// method: throwsAtZero
// bound: n in 0..100
// method: sumArray
// method: ackLike
// bound: m in 0..2, n in 0..6

package spec

// Twin of the Java file (M12-F1): recursion, direct and mutual, each with a base case (or a throw as the base case).
fun sumTo(n: Int): Int = if (n <= 0) 0 else n + sumTo(n - 1)
fun fact(n: Int): Int = if (n <= 1) 1 else n * fact(n - 1)
fun fib(n: Int): Int = if (n < 2) n else fib(n - 1) + fib(n - 2)
fun gcd(a: Int, b: Int): Int = if (b == 0) a else gcd(b, a % b)
fun isEven(n: Int): Boolean = if (n == 0) true else isOdd(n - 1)
fun isOdd(n: Int): Boolean = if (n == 0) false else isEven(n - 1)
fun throwsAtZero(n: Int): Int {
    if (n == 0) throw IllegalStateException()
    return throwsAtZero(n - 1) + 1
}
fun depth(a: IntArray, i: Int): Int = if (i >= a.size) 0 else a[i] + depth(a, i + 1)
fun sumArray(a: IntArray): Int = depth(a, 0)
fun ackLike(m: Int, n: Int): Int {
    if (m == 0) return n + 1
    if (n == 0) return ackLike(m - 1, 1)
    return ackLike(m - 1, ackLike(m, n - 1))
}
