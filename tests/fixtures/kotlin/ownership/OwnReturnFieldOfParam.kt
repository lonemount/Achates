// achates-fixture
// source: ownership-rule
// feature: OwnReturnFieldOfParam
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnFieldOfParamDriver#run
// covers: rule:params-borrowed
// method: wOf
// method: nestedW
// method: viaLocal

package ownership

// Twin of the Java file: `return o.w` for a parameter `o` is a part of the argument's tree; `nestedW` is two fields deep.
fun wOf(o: Box): IntArray = o.w

fun nestedW(c: Cell): IntArray = c.b.w

fun viaLocal(o: Box): IntArray {
    val t = o.w
    return t
}

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}

class Cell {
    @JvmField var b: Box = Box()
}

object OwnReturnFieldOfParamDriver {
    @JvmStatic
    fun run() {
        val o = Box()
        val r = wOf(o)
        r[0] = 9
        if (o.w[0] != 9) throw IllegalStateException("not shared")
        val c = Cell()
        val s = nestedW(c)
        s[1] = 5
        if (c.b.w[1] != 5) throw IllegalStateException("not shared")
        val t = viaLocal(o)
        t[2] = 3
        if (o.w[2] != 3) throw IllegalStateException("not shared")
    }
}
