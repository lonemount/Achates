// achates-fixture
// source: promoted:review-M4-R2
// feature: KRejects
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// evidence: none
// method: KRPt#<init>(ILreview/KRHold;)V
// reason: NULLABLE_FIELD
// method: KRHold#<init>()V
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: KRLate#<init>()V
// reason: NULLABLE_FIELD
// method: tickOpen(Lreview/KROpen;)I
// reason: UNRESOLVED_DISPATCH
// method: useOpen(Lreview/KROpen;)I
// reason: UNSUPPORTED_TYPE
// method: useSealed(Lreview/KRSeal;)I
// reason: UNSUPPORTED_TYPE
// method: anon()I
// reason: UNSUPPORTED_TYPE
// method: copyDefault(Lreview/KRPair;)I
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: elvis(Lreview/KRBox;)I
// reason: AMBIGUOUS_PATH
// method: swap(Lreview/KRBox;Lreview/KRBox;)V
// reason: UNKNOWN_EXTERNAL
package review
// Reviewer fixtures (M4-R2, kotlinc): the cautious rejects of kotlinc's shapes. `init { h.p = this }` before a property
// initializer writes a `val` (rule 5: NULLABLE_FIELD); `lateinit` (the field unassigned); an `open class` a class of the file
// extends (UNRESOLVED_DISPATCH, UNSUPPORTED_TYPE), a `sealed class`, an object expression; `b ?: KRBox()` (a parameter and a
// fresh object join); a swap through accessors (UNKNOWN_EXTERNAL). Since M6-T3b `copy(y = 5)` is accepted: `copy$default` is a
// marker method (IR L40), callable, its own entry rejected; KRPair's `gen` builds its inputs. `KRHold`'s `p: KRPt? = null` is a
// `nullable` field since M6-T1c's flags, outside DA: its constructor is accepted (5.0).
class KRPt(val x: Int, h: KRHold) { init { h.p = this }; val y = x + 1 }
class KRHold { var p: KRPt? = null }
class KRLate { lateinit var w: IntArray }
open class KROpen(var n: Int) { open fun next(): Int { n += 1; return n } }
class KROpenSub : KROpen(0) { override fun next(): Int = 99 }
sealed class KRSeal { class A : KRSeal(); var n = 0 }
data class KRPair(val x: Int, val y: Int) { companion object { @JvmStatic fun gen(seed: Int): KRPair = KRPair(seed, seed * 3) } }
class KRBox { var w = IntArray(2); var x = 0 }

fun tickOpen(o: KROpen): Int = o.next()
fun useOpen(o: KROpen): Int = o.n
fun useSealed(s: KRSeal): Int = s.n
fun anon(): Int { val o = object : KROpen(1) { override fun next() = 5 }; return o.next() }
fun copyDefault(p: KRPair): Int = p.copy(y = 5).y
fun elvis(b: KRBox?): Int = (b ?: KRBox()).x
fun swap(a: KRBox, b: KRBox) { val t = a.w; a.w = b.w; b.w = t }
