package ownership

// The reviewer's Kotlin probes of M6-F5 (no marker; see Probes9.java). The notes of the Kotlin twins say that `IntArray.fill` is
// a call of the standard library, not a JDK row; `IntArray.copyOf()` is inline and compiles to java.util.Arrays.copyOf.
private val TABLE: IntArray = intArrayOf(1, 2, 3)

fun ktFill(v: Int) {
    TABLE.fill(v)
}

fun ktCopy(): IntArray = TABLE.copyOf()

fun ktCopyWrite(v: Int): Int {
    val c = TABLE.copyOf()
    c[0] = v
    return c[0] + TABLE[0]
}
