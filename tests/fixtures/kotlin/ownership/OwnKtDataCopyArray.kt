// achates-fixture
// source: ownership-rule
// feature: OwnKtDataCopyArray
// compilers: kotlinc
// milestone: M6
// covers: rule:params-borrowed, rule:callee-models
// method: <init>([I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnKtDataCopyArrayDriver#run
// method: copy([I)Lownership/OwnKtDataCopyArray;
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: OwnKtDataCopyArrayKt#withArray
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: OwnKtDataCopyArrayKt#dup
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none

package ownership

// A `data class` with an array property. Its primary constructor stores the parameter into the field, as `OwnKtCtorPropParam`'s
// does: `ALIAS_STORE`. `copy` is generated as `new OwnKtDataCopyArray(w)` and so shares the array between the original and the copy: the
// method calls a constructor that the checker rejected, so it has no model for the call (`UNKNOWN_EXTERNAL`, docs/ownership.md
// section 8, "Callees"). `dup` is `b.copy()` with no argument, which kotlinc writes as the static `copy$default(b, null, 1, null)`.
// That method is a marker method (docs/ir-spec.md L40: synthetic, static, named `$default`, last parameter `Object` that no
// instruction reads), so it is lifted and the call is linked: the `aconst_null` before the `invokestatic` is the marker's and is
// dropped from the call. The `null` in the slot of `w` is not: L40 says the other parameters are ordinary, and docs/ownership.md
// 5.1, rule 1 (5.0, "call argument for a callee parameter with `nullable`") reports `NULL_ELEMENTS` for a `const null` passed to
// a parameter that has no `nullable` flag; `w` is a non-null `IntArray`. `dup` therefore fails its own judgement, is outside S,
// and has exactly its own reason (section 8, "Callees": the closure adds `UNKNOWN_EXTERNAL` only to a method of S). The mask `1`
// says the null is never read, but no text waives the report for a defaulted slot. `a === b.w` is the thing a reader of `copy`
// would want shown: the witness shows it for the
// constructor, which is where the sharing is made.
//
// The primary class is the file's own: the data class carries the name of the file.
data class OwnKtDataCopyArray(val w: IntArray)

fun withArray(b: OwnKtDataCopyArray, a: IntArray): OwnKtDataCopyArray = b.copy(a)

fun dup(b: OwnKtDataCopyArray): OwnKtDataCopyArray = b.copy()

object OwnKtDataCopyArrayDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(3)
        val b = OwnKtDataCopyArray(a)
        a[0] = 5
        if (b.w[0] != 5) throw IllegalStateException("not shared")
        val c = b.copy()
        c.w[1] = 6
        if (b.w[1] != 6) throw IllegalStateException("copy does not share")
    }
}
