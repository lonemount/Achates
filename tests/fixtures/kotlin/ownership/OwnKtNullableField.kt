// achates-fixture
// source: ownership-rule
// feature: OwnKtNullableField
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull
// method: <init>()V

package ownership

// A Kotlin `var w: IntArray?` that starts as `null`. Whether kotlinc writes `w = null` into the constructor or leaves the field at
// its default, the field is `null` when the constructor returns. The metadata marks the property `IntArray?`, so the lifter flags the
// field `nullable` (docs/ir-spec.md 6a, KN1 and KN2: the field signature `w:[I` matches, `isNullable` is true); a flagged field is
// outside `DA` and a store of `const null` into it reports nothing (docs/ownership.md 5.0). The constructor is accepted: its
// model may hold `none` in `w`. Before the flag (M4) this was `NULLABLE_FIELD`, and Java's `int[] w = null` still is.
class OwnKtNullableField {
    @JvmField var w: IntArray? = null
}
