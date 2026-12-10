// achates-fixture
// source: ownership-rule
// feature: OwnKtLateinitRead
// compilers: kotlinc
// milestone: M6
// covers: rule:callee-models, rule:field-nonnull
// method: first()I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// evidence: none
// method: setUp(I)V
// verdict: ACCEPT
// evidence: diff+monitor

package ownership

// A `lateinit` property that a method reads. kotlinc writes the read as a null test of the field, and on the `null` path the
// call `Intrinsics.throwUninitializedPropertyAccessException("w")`, after an `ldc` of the property's name. That is not a call
// that docs/ir-spec.md L29 turns into a `check.nonnull`: the `ldc` of a `String` is `UNSUPPORTED_INSN:ldc` (a text entry is only
// the next instruction's `checkNotNullParameter` or `checkNotNullExpressionValue`), and the call is a function of the standard
// library that has no model, `UNKNOWN_EXTERNAL`. So a read of a `lateinit` field is refused, whatever the constructor does. The
// Java twin tests the field for `null` and throws a modeled exception, and its method is accepted. `setUp` assigns the field a fresh array and is accepted in both.
class OwnKtLateinitRead {
    private lateinit var w: IntArray

    fun setUp(n: Int) {
        w = IntArray((n and 7) + 1)
    }

    fun first(): Int = w[0]

    companion object {
        @JvmStatic
        fun gen(seed: Int): OwnKtLateinitRead {
            val o = OwnKtLateinitRead()
            o.setUp(seed)
            return o
        }
    }
}
