// achates-fixture
// source: jvm-spec
// feature: KtCompanionConst
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: pack
// method: distance
// method: room
// method: flagged
// method: narrow
// method: tableAt
// method: rowAt
// method: wideAt
// method: codeAt
// method: tableSum

package spec

// Constants held by a companion object. `const val` of `Int`, `Long`, `Boolean`, `Byte`, `Short` and `Char` are `ConstantValue` fields
// that kotlinc inlines at each use (`pack`, `distance`, `room`, `flagged`, `narrow`): the methods read no field. A `@JvmField val` of an
// array type (`TABLE`, `ROWS` and `WIDE` in `Limits`, `CODES` in the named companion `Registry.Names`) is a `public static final`
// field of the outer class, set in its `<clinit>`, which has the companion production of docs/ir-spec.md L38.3 (KD2) beside the
// array allocations of the grammar (`newarray`, `anewarray` of `[I`, `iastore`, `aastore`, `lastore`; fewer than N = 1024 elements).
// D extends Object, has no superinterface, and C is final, fieldless, with the two constructors of the production; the production does not
// test the name `Companion`. So every read of those tables is an extracted constant (`extracted_constants`; docs/ownership.md 6,
// `statics`): ACCEPT, and the model must match the JVM's result and its `ArrayIndexOutOfBoundsException` on a bad index.

class Limits {
    companion object {
        const val MAX_I = 2147483647
        const val MIN_L = Long.MIN_VALUE
        const val SHIFT = 5
        const val MASK = 0xFF
        const val FLAG = true
        const val BYTE_C: Byte = -3
        const val SHORT_C: Short = 300
        const val CHAR_C: Char = 'A'

        @JvmField
        val TABLE: IntArray = intArrayOf(5, 6, 7, 8)

        @JvmField
        val ROWS: Array<IntArray> = arrayOf(intArrayOf(1, 2), intArrayOf(3, 4))

        @JvmField
        val WIDE: LongArray = longArrayOf(1L, -1L, Long.MAX_VALUE)
    }
}

class Registry {
    companion object Names {
        @JvmField
        val CODES: IntArray = intArrayOf(10, 20, 30)
    }
}

fun pack(a: Int, b: Int): Int = ((a and Limits.MASK) shl Limits.SHIFT) or (b and Limits.MASK)

fun distance(x: Long): Long = x - Limits.MIN_L

fun room(x: Int): Int = Limits.MAX_I - x

fun flagged(x: Int): Int = if (Limits.FLAG) x else -x

fun narrow(b: Int): Int = Limits.BYTE_C + b + Limits.SHORT_C + Limits.CHAR_C.code

fun tableAt(i: Int): Int = Limits.TABLE[i]

fun rowAt(i: Int, j: Int): Int = Limits.ROWS[i][j]

fun wideAt(i: Int): Long = Limits.WIDE[i]

fun codeAt(i: Int): Int = Registry.CODES[i]

fun tableSum(): Int {
    var s = 0
    var i = 0
    while (i < Limits.TABLE.size) {
        s += Limits.TABLE[i]
        i++
    }
    return s
}
