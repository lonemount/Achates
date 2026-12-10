// achates-fixture
// source: ownership-rule
// feature: OwnStoreParamToField
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreParamToFieldDriver#run
// covers: rule:params-borrowed
// method: keep
// method: OwnStoreParamToFieldKt#setW

package ownership

// Twin of the Java file: `this.w = a` stores the caller's array into a field, and the caller and the object hold one array.
class OwnStoreParamToField {
    @JvmField var w: IntArray = IntArray(4)

    fun keep(a: IntArray) {
        this.w = a
    }
}

fun setW(b: Box, a: IntArray) {
    b.w = a
}

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}

object OwnStoreParamToFieldDriver {
    @JvmStatic
    fun run() {
        val o = OwnStoreParamToField()
        val a = IntArray(4)
        o.keep(a)
        a[0] = 7
        if (o.w[0] != 7) throw IllegalStateException("not shared")
        val b = Box()
        val c = IntArray(4)
        setW(b, c)
        c[1] = 5
        if (b.w[1] != 5) throw IllegalStateException("not shared")
    }
}
