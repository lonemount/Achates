// achates-fixture
// source: ownership-rule
// feature: OwnFreshMoveThenWrite
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:access-paths
// method: resetWrite
// method: OwnFreshMoveThenWriteKt#setThenWrite
// method: OwnFreshMoveThenWriteKt#makeThenWrite
// bound: n in -3..40

package ownership

// Twin of the Java file: after the move the local follows the slot, so the write through `t` is a write at `this.w`.
class OwnFreshMoveThenWrite {
    @JvmField var w: IntArray = IntArray(4)

    fun resetWrite() {
        val t = IntArray(4)
        this.w = t
        t[0] = 1
    }
}

fun setThenWrite(b: Box, v: Int) {
    val t = IntArray(4)
    b.w = t
    t[1] = v
}

fun makeThenWrite(c: Cell, n: Int) {
    val t = Box(n, n)
    c.b = t
    t.x = 9
}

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
