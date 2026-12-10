// achates-fixture
// source: ownership-rule
// feature: OwnMutableStaticStore
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: OwnMutableStaticStoreDriver#run
// covers: rule:statics
// method: store
// method: storeBox

package ownership

// Twin of the Java file: `cache = a` stores a parameter into a static field, a `putstatic` outside `<clinit>`.
class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}

object OwnMutableStaticStore {
    @JvmField
    var cache: IntArray = IntArray(2)

    @JvmField
    var saved: Box = Box()

    @JvmStatic
    fun store(a: IntArray) {
        cache = a
    }

    @JvmStatic
    fun storeBox(b: Box) {
        saved = b
    }
}

object OwnMutableStaticStoreDriver {
    @JvmStatic
    fun run() {
        OwnMutableStaticStore.store(intArrayOf(1, 2, 3))
        val b = Box()
        b.x = 9
        OwnMutableStaticStore.storeBox(b)
    }
}
