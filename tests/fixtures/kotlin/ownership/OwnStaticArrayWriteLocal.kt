// achates-fixture
// source: ownership-rule
// feature: OwnStaticArrayWriteLocal
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: viaLocal

package ownership

// Twin of the Java file: a local that holds the static's array derives from the static, so the Java file's store through it is
// `STATIC_ARRAY_WRITE` all the same. The `object`'s `<clinit>` also builds `INSTANCE` (`new`, a call: outside L38.3), so each read is `CLINIT_SIDE_EFFECT`, a reason of step 1.
// The store's `STATIC_ARRAY_WRITE` is a row of step 3 (M5-T2-f1, J6), asked only of a method that steps 1 and 2 let through, so it is not listed here and there is no evidence to give. The driver is kept as the Java file's twin and witnesses nothing.
object OwnStaticArrayWriteLocal {
    @JvmField
    val TABLE: IntArray = IntArray(4)

    @JvmStatic
    fun viaLocal(x: Int) {
        val t = TABLE
        t[0] = x
    }
}

object OwnStaticArrayWriteLocalDriver {
    @JvmStatic
    fun run() {
        OwnStaticArrayWriteLocal.viaLocal(5)
    }
}
