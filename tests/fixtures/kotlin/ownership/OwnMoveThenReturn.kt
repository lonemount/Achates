// achates-fixture
// source: ownership-rule
// feature: OwnMoveThenReturn
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnMoveThenReturnDriver#run
// covers: rule:fresh-allocations
// method: moveRet
// method: OwnMoveThenReturnKt#storeRet
// method: OwnMoveThenReturnKt#makeRet

package ownership

// Twin of the Java file: `t = IntArray(4); this.w = t; return t` returns the object's own array, because the move rebound `t` to the slot.
class OwnMoveThenReturn {
    @JvmField var w: IntArray = IntArray(4)

    fun moveRet(): IntArray {
        val t = IntArray(4)
        this.w = t
        return t
    }
}

fun storeRet(b: Box): IntArray {
    val t = IntArray(4)
    b.w = t
    return t
}

fun makeRet(c: Cell, n: Int): Box {
    val t = Box(n, n)
    c.b = t
    return t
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

object OwnMoveThenReturnDriver {
    @JvmStatic
    fun run() {
        val o = OwnMoveThenReturn()
        val r = o.moveRet()
        r[0] = 7
        if (o.w[0] != 7) throw IllegalStateException("not shared")
        val b = Box()
        val s = storeRet(b)
        s[1] = 5
        if (b.w[1] != 5) throw IllegalStateException("not shared")
        val c = Cell()
        val t = makeRet(c, 3)
        t.x = 9
        if (c.b.x != 9) throw IllegalStateException("not shared")
    }
}
