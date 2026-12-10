// achates-fixture
// source: tricky-source
// feature: KtLetApplyAlso
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:let-apply-also
// method: letInt
// method: letLong
// method: letArray
// method: letNested
// method: alsoWrite
// method: alsoAccumulate
// method: applyFresh
// method: applyCell
// method: runBlock
// method: runReceiver
// method: runLocalsTwice

package tricky

// The scope functions `let`, `also`, `apply` and `run` are `inline` with a lambda that is inlined at the call (the lambda is not an
// object: no `invokedynamic`, no `Function1`, no boxing). kotlinc leaves in the bytecode only what the lambda's body does, with the
// lambda's parameter (`it`, `this`) as a local and the captured variables as the caller's own locals, so each method here is plain
// integer, array and field code of the M4 subset: ACCEPT, as `KtRepeat` and `KtInlineFun` are. The file is about how the inlined body
// reads: a captured `var` that the body assigns (`alsoAccumulate`), a value passed through `also` and `apply` that the program does not
// return (returning the parameter itself would be `ALIAS_RETURN`), the same local names in two inlined bodies (`runLocalsTwice`), and
// bodies nested in bodies (`letNested`). Whether kotlinc adds a `nop` or a line number for an inlined lambda is its own affair
// (docs/ir-spec.md L21: `nop` is translated).
class Cell(@JvmField var v: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell = Cell(seed)
    }
}

fun letInt(x: Int): Int = x.let { it * 2 + 1 }

fun letLong(x: Long, k: Int): Long = x.let { it + k }

fun letArray(a: IntArray): Int = a.let { it[0] + it.size }

fun letNested(a: IntArray): Int = a.let { b -> b.also { it[0] += 1 }.let { c -> c[0] * 2 } }

fun alsoWrite(a: IntArray, v: Int): Int = a.also { it[0] = v }.size

fun alsoAccumulate(a: IntArray): Int {
    var s = 0
    for (x in a) {
        x.also { s += it }
    }
    return s
}

fun applyFresh(v: Int): IntArray = IntArray(3).apply {
    this[0] = v
    this[2] = v + 1
}

fun applyCell(v: Int): Int = Cell(v).apply { this.v += 1 }.v

fun runBlock(a: IntArray, i: Int): Int = run {
    val k = i and 1
    a[k] + 1
}

fun runReceiver(a: IntArray): Int = a.run { this[0] + size }

fun runLocalsTwice(a: IntArray, i: Int): Int {
    val x = run {
        val t = a[0] + i
        t * 2
    }
    val y = run {
        val t = a[1] - i
        t * 3
    }
    return x + y
}
