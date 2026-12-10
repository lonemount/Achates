// achates-fixture
// source: tricky-source
// feature: ShortCircuitMixed
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:short-circuit-and, tricky:short-circuit-or

package tricky

// Twin of the Java file: `&&` binds tighter than `||`: `a && b || c && !d`, parenthesised mixes, and the same on comparisons.
fun mixed(a: Boolean, b: Boolean, c: Boolean, d: Boolean): Boolean = a && b || c && !d
fun mixedCondition(a: Int, b: Int, c: Int, d: Int): Int {
    if (a > 0 && b > 0 || c > 0 && !(d > 0)) return 1
    return 0
}
fun deMorgan(a: Boolean, b: Boolean): Boolean = !(a && b) == (!a || !b)
fun parenthesised(a: Boolean, b: Boolean, c: Boolean): Int = if ((a || b) && c) 1 else 0
fun exclusive(a: Boolean, b: Boolean): Boolean = (a || b) && !(a && b)
fun ladder(x: Int): Int {
    if (x < 0 || x > 100 && x < 200) return 1
    if (x == 0 && x != 1 || x == 300) return 2
    return 3
}
fun longMix(a: Long, b: Long, c: Int): Boolean = a > b && c > 0 || a < b && c < 0
