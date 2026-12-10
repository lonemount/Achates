// review probe (M5-deeprow-f1): run.sh puts the marker on line 1 in a scratch root
// source: promoted:review-M5-deeprow-f1
// feature: KElems
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: ints([I)I
// bound: elem(a) in -2..40
// method: ext([I)I
// bound: elem($this$ext) in 1..3
// method: varargs([J)J
// bound: elem(xs) in -1..1
// method: digits([[C)I
// bound: elem(g) in 48..57

package review

// M5-deeprow-f1's probes of `elem(p)` under kotlinc: an IntArray, an extension receiver (named `$this$ext` in the local variable table),
// a vararg of longs and an Array<CharArray>.
fun ints(a: IntArray): Int {
    var s = 0
    for (x in a) s += x
    return s
}
fun IntArray.ext(): Int = this.size
fun varargs(vararg xs: Long): Long = xs.size.toLong()
fun digits(g: Array<CharArray>): Int = g.size
