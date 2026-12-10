// Round 2 of M6-T1c's review (docs/reviews/M6-T1c.md, "Round 2"): group N's constructs after the activation, each a place where a
// flag that the lifter writes decides what the checker and the emitter do (docs/ir-spec.md 6a; docs/ownership.md 4, 5.0 and 9, KN4
// and E1 to E3). No fixture marker: run.sh check 6 compiles it, lifts every concrete method with the flags the lifter writes, holds
// the flags to the reader, pins each verdict (expected/act1c.txt, read against the texts in the record), and --deep runs every
// accepted method's model against the JVM (tools/act1c.tsv: null at each flagged slot, and a value).
package review1c2

class Cell(@JvmField var v: IntArray?) {
    constructor() : this(null)
}

class Pair2(@JvmField var a: IntArray?, @JvmField var b: IntArray) {
    constructor() : this(null, IntArray(1))
}

// `!!` on a nullable parameter: check.nonnull (L29), NullPointerException on null.
fun bang(a: IntArray?): Int = a!!.size

fun bangCell(c: Cell?): Int = c!!.v!!.size

fun bangRow(m: Array<IntArray>?, i: Int): Int = m!![i].size

// Safe calls, elvis and a test: the refinement of a maybe-null (KN4 (c)).
fun safeLen(a: IntArray?): Int = a?.size ?: -1

fun firstOr(a: IntArray?): Int = if (a != null && a.size > 0) a[0] else -2

fun letLen(a: IntArray?): Int = a?.let { it.size + 1 } ?: 0

fun fieldLen(c: Cell): Int = c.v?.size ?: -3

fun twoFields(p: Pair2): Int = (p.a?.size ?: 10) + p.b.size

// A nullable result, and its callers (the call boundary: results).
fun maybeArr(n: Int): IntArray? = if (n > 0) IntArray(n) else null

fun useMaybe(n: Int): Int = maybeArr(n)?.size ?: 0

fun useMaybeBang(n: Int): Int = maybeArr(n)!!.size

// E2's boundary uses of an M(p) binding: an argument, a return, a stored value.
fun passOn(a: IntArray?): Int = safeLen(a)

fun passNull(): Int = safeLen(null)

fun idN(a: IntArray?): IntArray? = a

fun storeN(c: Cell, n: Int) {
    c.v = if (n > 0) IntArray(n) else null
}

fun clearV(c: Cell) {
    c.v = null
}

fun clearB(p: Pair2) {
    p.b = IntArray(0)
}

// A default argument of null (M6-T3b's callable `$default`, which has no fact: KN2).
fun dflt(a: IntArray? = null, n: Int = 1): Int = (a?.size ?: 0) + n

fun callsDflt(): Int = dflt()

fun callsDfltArg(a: IntArray): Int = dflt(a)

// A nullable unsigned value is boxed: `nullable`, never `unsigned` (6a, Placement).
fun uBox(u: UInt?): Int = if (u == null) 0 else 1

// plan/M6.md's adversarial question for M6-T1c: metadata that says non-null (or says nothing) while the bytecode can deliver null.
// Each must be refused, or accepted under an assumption that excludes the null (nonnull(p)'s second part; D12; KN3).
object Statics1c {
    @JvmField val NIL: IntArray? = null
}

fun readNil(): Int = Statics1c.NIL?.size ?: 0

// Array<IntArray?>: elements carry no flag (D12); the rows are assumed non-null, and a null row written or passed is refused.
fun rowLen(m: Array<IntArray?>, i: Int): Int = m[i]?.size ?: 0

fun callsRowNull(): Int = rowLen(arrayOf(null), 0)

fun storeRowNull(m: Array<IntArray?>) {
    m[0] = null
}

// A type parameter bounded by a nullable type: no flag (6a, Placement).
fun <T : IntArray?> bounded(x: T): Int = x?.size ?: 0

fun callsBoundedNull(): Int = bounded<IntArray?>(null)

// A value class whose underlying reference is nullable, itself not marked nullable: no flag (6a, Placement).
@JvmInline
value class NV(val a: IntArray?)

fun nvLen(v: NV): Int = v.a?.size ?: 0

fun callsNvNull(): Int = nvLen(NV(null))

// A platform type: the inferred return is `IntArray!`, its lower bound non-null, so no flag; kotlinc adds no check.
fun plat(a: IntArray) = java.util.Arrays.copyOf(a, 2)

// lateinit: the field's type is non-null, the field is null until it is set.
class Late1c {
    lateinit var w: IntArray

    fun isSet(): Boolean = this::w.isInitialized
}

// Java interop: a public non-null parameter is checked by kotlinc (checkNotNullParameter, L29's check.nonnull).
fun pub(a: IntArray): Int = a.size
