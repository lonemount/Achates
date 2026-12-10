// achates-fixture
// source: ownership-rule
// feature: OwnKtLateinit
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// covers: rule:field-nonnull
// method: <init>()V

package ownership

// A Kotlin `lateinit var w: IntArray`: the constructor does not assign the field, so `w` is `null` until some other code sets it.
// It is not in `DA` when the constructor returns (docs/ownership.md section 4, rule 3 of "Definite assignment"; section 6,
// `field-nonnull`: "`lateinit var w: IntArray` is a constructor that does not assign it").
class OwnKtLateinit {
    lateinit var w: IntArray
}
