// achates-fixture
// source: ownership-rule
// feature: OwnMutableStaticCounter
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// evidence: static-write
// witness: OwnMutableStaticCounterDriver#run
// covers: rule:statics
// method: inc
// reason: MUTABLE_STATIC
// method: set
// reason: MUTABLE_STATIC

package ownership

// Twin of the Java file: a `putstatic` outside `<clinit>` is `MUTABLE_STATIC`. A `@JvmField` property of an `object` is a static field
// of its class; `counter++` also reads it, and a read of a field that is not final is `MUTABLE_STATIC` too (L38.2).
object OwnMutableStaticCounter {
    @JvmField
    var counter: Int = 0

    @JvmStatic
    fun inc() {
        counter++
    }

    @JvmStatic
    fun set(v: Int) {
        counter = v
    }
}

object OwnMutableStaticCounterDriver {
    @JvmStatic
    fun run() {
        OwnMutableStaticCounter.inc()
        OwnMutableStaticCounter.set(7)
    }
}
