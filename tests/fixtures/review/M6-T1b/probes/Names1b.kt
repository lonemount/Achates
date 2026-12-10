package review1bn

// Round 1 of M6-T1b's review (O3), a helper program (no fixture marker): Kotlin classes whose backticked or non-ASCII names are
// outside the value format's grammar (docs/value-format.md 7; docs/ownership.md 3), and controls whose names are inside it.
class `Ham-let`(val x: Int)
class Ünï(val x: Int)
class `9Lives`(val x: Int)
class KtPlain(val x: Int)
class Kt_Under(val x: Int)
class Box(val inner: `Ham-let`)

fun useHam(h: `Ham-let`): Int = h.x
fun useUni(u: Ünï): Int = u.x
fun useNine(n: `9Lives`): Int = n.x
fun usePlain(p: KtPlain): Int = p.x
fun useUnder(p: Kt_Under): Int = p.x
fun useBox(b: Box): Int = b.inner.x
