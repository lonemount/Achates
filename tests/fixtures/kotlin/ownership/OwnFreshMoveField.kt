// achates-fixture
// source: ownership-rule
// feature: OwnFreshMoveField
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations
// method: reset
// bound: n in -3..40
// method: OwnFreshMoveFieldKt#setNew
// bound: n in -3..40
// method: OwnFreshMoveFieldKt#makeStore
// bound: n in -3..40
// method: OwnFreshMoveFieldKt#make
// bound: n in -3..40

package ownership

// Twin of the Java file: a fresh array or object moved into a field once. A negative `n` is a NegativeArraySizeException on both sides.
class OwnFreshMoveField {
    @JvmField var w: IntArray = IntArray(4)

    fun reset(n: Int) {
        this.w = IntArray(n)
    }
}

fun setNew(b: Box, n: Int) {
    b.w = IntArray(n)
}

fun makeStore(c: Cell, n: Int) {
    c.b = Box(n, n)
}

fun make(n: Int): Box = Box(n, n)

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray

    constructor() {
        this.w = IntArray(4)
    }

    constructor(x: Int, n: Int) {
        this.x = x
        this.w = IntArray(n)
    }
}

class Cell {
    @JvmField var b: Box = Box()
}
