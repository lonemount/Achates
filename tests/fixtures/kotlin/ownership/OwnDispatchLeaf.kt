// achates-fixture
// source: ownership-rule
// feature: OwnDispatchLeaf
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch, rule:type-classes, rule:call-sites
// method: tick
// method: twice
// method: run
// method: Ctr#next()I
// method: Ctr#bumpTwice()I

package ownership

// Twin of the Java file: `invokevirtual` of an `open fun`, which is neither private nor final, on an `open class` that nothing
// extends. The selection gives the one method `Ctr.next`, so the call is `dispatch: cha` (docs/ir-spec.md L34), the checker accepts
// it, and each method lists `closed_world` (docs/ownership.md section 8, item 7).
fun tick(c: Ctr): Int = c.next()

fun twice(c: Ctr): Int = c.next() + c.next()

fun run(n: Int): Int {
    val c = Ctr(n)
    return c.next() * 2
}

open class Ctr(@JvmField var n: Int) {
    @JvmField var w: IntArray = IntArray(2)

    open fun next(): Int {
        n = n + 1
        return n
    }

    open fun bumpTwice(): Int {
        next()
        return next()
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Ctr = Ctr(seed - 2)
    }
}
