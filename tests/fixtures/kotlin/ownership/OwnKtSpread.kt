// achates-fixture
// source: ownership-rule
// feature: OwnKtSpread
// compilers: kotlinc
// milestone: M6
// covers: rule:fresh-allocations, rule:callee-models
// method: total
// verdict: ACCEPT
// evidence: diff+monitor
// method: direct
// verdict: ACCEPT
// evidence: diff+monitor
// method: spread
// verdict: ACCEPT
// evidence: diff+monitor
// method: spreadTwo
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none
// method: spreadMixed
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none

package ownership

// A `vararg` parameter is an `int[]`, and the spread operator builds the array for the call. With one spread argument and nothing
// else kotlinc copies it with `Arrays.copyOf` (a row of docs/ir-spec.md 7.2 that gives a fresh array, so the callee cannot share it
// with the caller: `spread` is ACCEPT, where Java's `total(a)` passes the caller's array). With two spreads, or a spread and a
// literal, kotlinc uses `kotlin.jvm.internal.IntSpreadBuilder` (`new`, `addSpread`, `toArray`), a platform class: `new` is
// `UNSUPPORTED_INSN:new` and its calls have no model (`UNKNOWN_EXTERNAL`). `direct` is `newarray` and stores.
fun total(vararg x: Int): Int {
    var s = 0
    for (v in x) s += v
    return s
}

fun direct(): Int = total(1, 2, 3)

fun spread(a: IntArray): Int = total(*a)

fun spreadTwo(a: IntArray, b: IntArray): Int = total(*a, *b)

fun spreadMixed(a: IntArray): Int = total(1, *a)
