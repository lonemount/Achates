// achates-fixture
// source: ownership-rule
// feature: OwnNullFieldUnset
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// covers: rule:field-nonnull
// method: <init>(IZ)V

package ownership

// Twin of the Java file: one constructor path leaves the field `w` unassigned. A `val` must be assigned on every path in Kotlin, so
// the field is `lateinit`, which is exactly a field that a constructor may leave unset; it is `private`, so that kotlinc writes the
// assignment as a `putfield` of the field and not as a call of a setter. The rule is docs/ownership.md section 4, rule 3 of
// "Definite assignment": `w` is not in `DA` at the `return`.
class OwnNullFieldUnset {
    private lateinit var w: IntArray
    @JvmField var n: Int

    constructor(n: Int, b: Boolean) {
        if (b) {
            w = IntArray(2)
        }
        this.n = n
    }
}
