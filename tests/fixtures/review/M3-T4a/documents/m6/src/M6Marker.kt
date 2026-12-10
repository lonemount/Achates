package review3t4a6m

// M6-T1c reviewer step, review/M3-T4a check 10 (no fixture marker: a helper program, lifted into documents/M6Marker.ir.json). M6-T3b's
// marker helpers (docs/naming.md, "Default-argument markers (M6)" and "Which methods"; docs/ownership.md 5.1 and 8): a helper in S* with no
// body of M3 (Reemit3 writes it), two overloaded helpers (the suffix from the full descriptor, the marker included), a helper outside S*
// (its callee rejected: UNKNOWN_EXTERNAL beside the marker reason), and a constructor marker in S*.
fun dflt(x: Int, y: Int = 3): Int = x * y

fun useDflt(x: Int): Int = dflt(x)

fun ov(x: Int = 1): Int = x + 1

fun ov(x: Long, y: Int = 2): Long = x + y

fun useOv(): Long = ov() + ov(5L)

fun bad(a: IntArray, i: Int = 0): IntArray = if (i > 0) a else a

fun useBad(a: IntArray): Int = bad(a).size

class KC(@JvmField val a: Int = 7)

fun useKC(): Int = KC().a
