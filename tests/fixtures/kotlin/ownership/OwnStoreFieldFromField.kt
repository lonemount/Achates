// achates-fixture
// source: ownership-rule
// feature: OwnStoreFieldFromField
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreFieldFromFieldDriver#run
// covers: rule:params-borrowed
// method: takeW
// method: OwnStoreFieldFromFieldKt#copyW

package ownership

// Twin of the Java file: `a.w = b.w` puts the array that `b` holds into a field of `a`, and the two fields are one object.
class OwnStoreFieldFromField {
    @JvmField var w: IntArray = IntArray(4)

    fun takeW(other: OwnStoreFieldFromField) {
        this.w = other.w
    }
}

fun copyW(a: Box, b: Box) {
    a.w = b.w
}

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}

object OwnStoreFieldFromFieldDriver {
    @JvmStatic
    fun run() {
        val a = Box()
        val b = Box()
        copyW(a, b)
        b.w[0] = 7
        if (a.w[0] != 7) throw IllegalStateException("not shared")
        val p = OwnStoreFieldFromField()
        val q = OwnStoreFieldFromField()
        p.takeW(q)
        q.w[1] = 9
        if (p.w[1] != 9) throw IllegalStateException("not shared")
    }
}
