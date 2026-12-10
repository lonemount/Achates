// achates-fixture
// source: ownership-rule
// feature: OwnKtLateinitIs
// compilers: kotlinc
// milestone: M6
// covers: rule:nonnull-params
// method: ready
// verdict: ACCEPT
// evidence: diff+monitor
// method: first
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none

package ownership

// `::w.isInitialized` on a `lateinit var` is `getfield w; ifnull`: a null test of a field. The text as it is (docs/ownership.md
// section 6, `nonnull-params`; `assumptions.md` section 2, `nonnull(p)` covers the fields of `this`) takes the field as non-null on
// every execution that satisfies A, so `ready` is ACCEPT and the model answers `true`: an object whose `w` was never set is
// outside A. This is the case of plan/M6.md's adversarial question (metadata says non-null, bytecode can deliver null); the header
// is the M5 text's, to be derived again from M6-T1a's. `first` calls the getter `getW`, whose `ldc` and call of
// `throwUninitializedPropertyAccessException` are refused, so its caller is `UNKNOWN_EXTERNAL` (OwnKtLateinitRead's `getW`).
class OwnKtLateinitIs {
    lateinit var w: IntArray

    fun ready(): Boolean = ::w.isInitialized

    fun first(): Int {
        if (::w.isInitialized) return w[0]
        return -1
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): OwnKtLateinitIs {
            val o = OwnKtLateinitIs()
            o.w = IntArray(4) { it + seed }
            return o
        }
    }
}
