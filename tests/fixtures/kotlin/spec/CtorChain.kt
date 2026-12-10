// achates-fixture
// source: jvm-spec
// feature: CtorChain
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: Chain#<init>(III)V
// method: Chain#<init>(II)V
// method: Chain#<init>(I)V
// method: Chain#<init>()V
// method: sumOf
// method: viaDefault
// method: viaTwo
// method: total

package spec

// Twin of the Java file: `this(...)` constructor chaining, `invokespecial` of the own class's `<init>` with the receiver `this`
// (docs/ir-spec.md L33). The primary constructor writes the three final fields (`@JvmField val`); each secondary one
// delegates to the next with one more argument. A value class: final, three final fields.
fun sumOf(a: Int): Int {
    val c = Chain(a)
    return c.a + c.b + c.c
}

fun viaDefault(): Int {
    val c = Chain()
    return c.a * 100 + c.b * 10 + c.c
}

fun viaTwo(a: Int, b: Int): Int {
    val c = Chain(a, b)
    return c.c
}

fun total(c: Chain): Int = c.a + c.b + c.c

class Chain(@JvmField val a: Int, @JvmField val b: Int, @JvmField val c: Int) {
    constructor(a: Int, b: Int) : this(a, b, a + b)

    constructor(a: Int) : this(a, a * 2)

    constructor() : this(7)

    companion object {
        @JvmStatic
        fun gen(seed: Int): Chain = Chain(seed, seed - 5, seed * 3)
    }
}
