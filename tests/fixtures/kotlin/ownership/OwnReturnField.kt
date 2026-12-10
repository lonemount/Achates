// achates-fixture
// source: ownership-rule
// feature: OwnReturnField
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnFieldDriver#run
// covers: rule:params-borrowed
// method: getW
// method: inner

package ownership

// Twin of the Java file: `return this.w` returns the object's own array, and `inner` returns an array two fields deep.
class OwnReturnField {
    @JvmField var w: IntArray = IntArray(4)
    @JvmField var b: Box = Box()

    fun getW(): IntArray = this.w

    fun inner(): IntArray = this.b.w
}

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}

object OwnReturnFieldDriver {
    @JvmStatic
    fun run() {
        val o = OwnReturnField()
        val r = o.getW()
        r[0] = 9
        if (o.w[0] != 9) throw IllegalStateException("not shared")
        val s = o.inner()
        s[1] = 5
        if (o.b.w[1] != 5) throw IllegalStateException("not shared")
    }
}
