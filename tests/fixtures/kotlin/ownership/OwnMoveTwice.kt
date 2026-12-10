// achates-fixture
// source: ownership-rule
// feature: OwnMoveTwice
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnMoveTwiceDriver#run
// covers: rule:fresh-allocations
// method: twiceThis
// method: OwnMoveTwiceKt#twice
// method: OwnMoveTwiceKt#makeTwice

package ownership

// Twin of the Java file: a fresh array or object moved a second time. After `a.w = t` the local names the slot, so `b.w = t` shares
// one array between two objects; `makeTwice` moves a fresh `Box` into two cells.
class OwnMoveTwice {
    @JvmField var w: IntArray = IntArray(4)

    fun twiceThis(o: Box) {
        val t = IntArray(4)
        this.w = t
        o.w = t
    }
}

fun twice(a: Box, b: Box) {
    val t = IntArray(4)
    a.w = t
    b.w = t
}

fun makeTwice(c: Cell, d: Cell, n: Int) {
    val t = Box(n, n)
    c.b = t
    d.b = t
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

object OwnMoveTwiceDriver {
    @JvmStatic
    fun run() {
        val a = Box()
        val b = Box()
        twice(a, b)
        a.w[0] = 7
        if (b.w[0] != 7) throw IllegalStateException("not shared")
        val o = OwnMoveTwice()
        val p = Box()
        o.twiceThis(p)
        o.w[1] = 5
        if (p.w[1] != 5) throw IllegalStateException("not shared")
        val c = Cell()
        val d = Cell()
        makeTwice(c, d, 3)
        c.b.x = 9
        if (d.b.x != 9) throw IllegalStateException("not shared")
    }
}
