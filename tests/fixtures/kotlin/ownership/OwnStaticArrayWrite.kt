// achates-fixture
// source: ownership-rule
// feature: OwnStaticArrayWrite
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: write
// method: bump

package ownership

// Twin of the Java file: `TABLE[i] = x` writes an element of an array that a static holds. The `object`'s `<clinit>` also builds `INSTANCE` (`new`, a call: outside L38.3), so each read is `CLINIT_SIDE_EFFECT`, a reason of step 1.
// The store's `STATIC_ARRAY_WRITE` is a row of step 3 (M5-T2-f1, J6), asked only of a method that steps 1 and 2 let through, so it is not listed here and there is no evidence to give. The driver is kept as the Java file's twin and witnesses nothing.
object OwnStaticArrayWrite {
    @JvmField
    val TABLE: IntArray = IntArray(4)

    @JvmStatic
    fun write(i: Int, x: Int) {
        TABLE[i] = x
    }

    @JvmStatic
    fun bump(i: Int) {
        TABLE[i] = TABLE[i] + 1
    }
}

object OwnStaticArrayWriteDriver {
    @JvmStatic
    fun run() {
        OwnStaticArrayWrite.write(1, 5)
        OwnStaticArrayWrite.bump(2)
    }
}
