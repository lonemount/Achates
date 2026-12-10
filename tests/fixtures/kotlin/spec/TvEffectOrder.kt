// achates-fixture
// source: jvm-spec
// feature: TvEffectOrder
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-effect-order

package spec

// Twin of the Java file (M12-F1): the order of effects of docs/ir-spec.md section 5. A call in an argument position that writes a field another
// argument reads, a store before a throw, two checks of different classes in one expression, a null local read after an index check.
fun sum(a: Int, b: Int): Int = a * 10 + b
fun bump(c: Counter): Int {
    c.n += 1
    return c.n
}
fun argsRead(c: Counter): Int = sum(bump(c), c.n)
fun argsReadReversed(c: Counter): Int = sum(c.n, bump(c))
fun argsTwice(c: Counter): Int = sum(bump(c), bump(c))
fun storeThenThrow(c: Counter, d: Int): Int {
    c.n = 5
    val q = 10 / d
    c.n = q
    return q
}
fun storeThenIndex(c: Counter, a: IntArray, i: Int): Int {
    c.n = a[0]
    c.n = a[i]
    return c.n
}
fun divThenIndex(a: IntArray, i: Int, d: Int): Int = a[i] / d
fun indexThenDiv(a: IntArray, i: Int, d: Int): Int = d / a[i]
fun nullThenIndex(a: IntArray, i: Int, z: Boolean): Int {
    val t: IntArray? = if (z) null else a
    return t!![i]
}
fun thisCheck(c: Counter) { c.touch() }
fun divInArg(c: Counter, a: Int, b: Int): Int = sum(bump(c), a / b)

class Counter {
    @JvmField var n: Int = 0

    fun touch(): Int = n

    companion object {
        @JvmStatic
        fun gen(seed: Int): Counter {
            val c = Counter()
            c.n = seed - 2
            return c
        }
    }
}
