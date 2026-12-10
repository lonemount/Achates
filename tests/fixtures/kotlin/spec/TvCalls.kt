// achates-fixture
// source: jvm-spec
// feature: TvCalls
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-calls, rule:call-sites, rule:dispatch

package spec

// Twin of the Java file (M12-F1): a static call, an instance call on a final class (Kotlin's default), on a leaf class that is `open` with no
// analysed subclass (dispatch cha), the constructors of both, a callee that throws, and arguments of narrow types.
fun twice(x: Int): Int = 2 * x
fun viaStatic(x: Int): Int = twice(x) + twice(x + 1)
fun nested(x: Int): Int = twice(twice(twice(x)))
fun viaFinal(f: Fin, x: Int): Int = f.add(x)
fun viaLeaf(l: Leaf, x: Int): Int = l.add(x)
fun newFinal(x: Int): Int = Fin(x).add(1)
fun newLeaf(x: Int): Int = Leaf(x).add(1)
fun voidCall(f: Fin, x: Int): Int {
    f.set(x)
    return f.v
}
fun thrower(x: Int): Int {
    if (x < 0) throw IllegalArgumentException()
    return x
}
fun callThrows(x: Int): Int = thrower(x) + 1
fun dropped(x: Int) { thrower(x) }
fun takesChar(c: Char): Int = c.code + 1
fun takesByte(b: Byte): Int = b - 1
fun takesBool(z: Boolean): Int = if (z) 5 else 6
fun narrowArgs(x: Int): Int = takesChar(x.toChar()) + takesByte(x.toByte()) + takesBool(x > 0)
fun argsInOrder(f: Fin, x: Int): Int = pair(f.add(x), f.add(x + 1))
fun pair(a: Int, b: Int): Int = a * 7 + b
fun wide(a: Long, b: Int): Long = a + b
fun callWide(x: Int): Long = wide(x.toLong(), x) + wide(1L shl 40, x)

class Fin(@JvmField var v: Int) {
    fun add(d: Int): Int = v + d

    fun set(d: Int) { v = d }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Fin = Fin(seed * 11)
    }
}

open class Leaf(@JvmField var v: Int) {
    open fun add(d: Int): Int = v + d

    companion object {
        @JvmStatic
        fun gen(seed: Int): Leaf = Leaf(seed * 13)
    }
}
