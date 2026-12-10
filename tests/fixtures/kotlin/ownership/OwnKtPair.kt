// achates-fixture
// source: ownership-rule
// feature: OwnKtPair
// compilers: kotlinc
// milestone: M6
// covers: rule:type-classes
// method: boundsArray
// verdict: ACCEPT
// evidence: diff+monitor
// method: bounds
// verdict: REJECT
// reason: UNSUPPORTED_TYPE, UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none

package ownership

// Kotlin's way to return two values is a `Pair<Int, Int>`: `kotlin.Pair` is a class of the Kotlin standard library, a platform
// class, so the return type is `UNSUPPORTED_TYPE:Lkotlin/Pair;` (docs/ir-spec.md section 7, first rows), `new Pair` is
// `UNSUPPORTED_INSN:new`, and `Integer.valueOf` (the boxing) and `Pair.<init>` are callees with no model (`UNKNOWN_EXTERNAL`).
// `boundsArray` returns the two values in a fresh `IntArray`.
fun boundsArray(a: IntArray): IntArray = intArrayOf(a[0], a[a.size - 1])

fun bounds(a: IntArray): Pair<Int, Int> = Pair(a[0], a[a.size - 1])
