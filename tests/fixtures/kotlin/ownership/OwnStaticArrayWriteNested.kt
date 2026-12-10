// achates-fixture
// source: ownership-rule
// feature: OwnStaticArrayWriteNested
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: write

package ownership

// Twin of the Java file: `TABLE2[i][j] = x`; the row is an `aaload` of the static's array, so it derives from the static. The `object`'s `<clinit>` also builds `INSTANCE` (`new`, a call: outside L38.3), so each read is `CLINIT_SIDE_EFFECT`, a reason of step 1.
// The store's `STATIC_ARRAY_WRITE` is a row of step 3 (M5-T2-f1, J6), asked only of a method that steps 1 and 2 let through, so it is not listed here and there is no evidence to give. The driver is kept as the Java file's twin and witnesses nothing.
object OwnStaticArrayWriteNested {
    @JvmField
    val TABLE2: Array<IntArray> = arrayOf(IntArray(3), IntArray(3))

    @JvmStatic
    fun write(i: Int, j: Int, x: Int) {
        TABLE2[i][j] = x
    }
}

object OwnStaticArrayWriteNestedDriver {
    @JvmStatic
    fun run() {
        OwnStaticArrayWriteNested.write(1, 2, 5)
    }
}
