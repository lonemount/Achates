package review3t4a6k

// review/M3-T4a check 7 (M6-T4e reviewer step on F1's text; no fixture marker: a helper program, lifted into documents/m6n/PathsK.ir.json):
// a nullable node at a boundary (E2's maybe line and a maybe-null argument's write-back, each through a node).
sealed class S
class A(@JvmField var x: Int) : S() { constructor() : this(0) }
class B : S()
class HN(@JvmField var s: S?) { constructor() : this(null) }
class HAN(@JvmField var a: A?) { constructor() : this(null) }

fun setS(s: S?) { if (s is A) s.x = s.x + 1 }
fun passNul(h: HN) { setS(h.s) }
fun retNul(h: HN): S? = h.s
fun passNulA(h: HN): Int { val s = h.s; if (s is A) { setS(s); return s.x }; return 0 }
// M6-T4e reviewer step after F2's repair: E2's guard around a node-free write-back whose written result is projected back to the variant
fun passNulVar(h: HAN) { setS(h.a) }
