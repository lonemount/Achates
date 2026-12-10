// achates-fixture
// source: ownership-rule
// feature: OwnStoreToTwoFields
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreToTwoFieldsDriver#run
// covers: rule:params-borrowed
// method: <init>([I)V
// method: OwnStoreToTwoFieldsKt#setBoth

package ownership

// Twin of the Java file: a constructor parameter's array stored into two fields. The secondary constructor assigns both fields
// from its parameter (a primary constructor with two `val`s would be the same bytecode).
class OwnStoreToTwoFields {
    @JvmField var p: IntArray
    @JvmField var q: IntArray

    constructor(a: IntArray) {
        this.p = a
        this.q = a
    }
}

fun setBoth(t: Pair, a: IntArray) {
    t.p = a
    t.q = a
}

class Pair {
    @JvmField var p: IntArray = IntArray(2)
    @JvmField var q: IntArray = IntArray(2)
}

object OwnStoreToTwoFieldsDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(3)
        val o = OwnStoreToTwoFields(a)
        a[0] = 7
        if (o.p[0] != 7 || o.q[0] != 7) throw IllegalStateException("not shared")
        val t = Pair()
        val c = IntArray(2)
        setBoth(t, c)
        c[1] = 5
        if (t.p[1] != 5 || t.q[1] != 5) throw IllegalStateException("not shared")
    }
}
