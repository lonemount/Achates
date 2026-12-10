// Reviewer probe of review/M6-T1d (no fixture marker): a kotlinc world whose `T?` and unsigned slots get the flags of tools/flags.txt,
// as KN1 to KN3 have the lifter write them (docs/ir-spec.md 6a; V-FLAG-1 admits them: every method is kotlinc's). run.sh feeds
// `achates jvm-run --ir` explicit lines with a null root, a null field and the unsigned boundary bits (expected/jvmrun.txt, derived
// from this source by hand), and --deep runs the emitted model on the same lines and on the harness's generated lines.
package review

class Cell(w: IntArray?, @JvmField var n: Int) {
    @JvmField var v: IntArray? = null

    init {
        if (w != null) {
            v = IntArray(w.size)
            n += w.size
        }
    }

    /** The worker builds a Cell from its value through this constructor and the fields (docs/fixture-format.md 9.1, item 2). */
    constructor() : this(null, 0)
}

fun fill(a: IntArray?, k: Int) {
    if (a != null && a.size > 0) a[0] = k
}

fun touch(c: Cell?, k: Int): Int {
    if (c == null) return -1
    c.n = c.n + k
    return c.n
}

fun clear(c: Cell): Int {
    val x = c.v
    val n = if (x == null) 0 else x.size
    c.v = null
    return n
}

fun sum(c: Cell): Int {
    val x = c.v
    var s = c.n
    if (x != null) {
        var i = 0
        while (i < x.size) {
            s += x[i]
            i++
        }
    }
    return s
}

fun mk(k: Int): IntArray? = if (k > 0) IntArray(k) else null

fun ub(x: UByte, y: UInt): Int = x.toInt() + (y.toInt() and 7)

fun ul(x: ULong, y: UShort): Long = x.toLong() + y.toLong()
