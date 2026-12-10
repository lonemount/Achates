// achates-fixture
// source: ownership-rule
// feature: OwnNullFieldNull
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// covers: rule:field-nonnull
// method: <init>()V

package ownership;

// `this.w = null`: a field of an array type never holds `null` in the model (docs/ownership.md section 4: a `store` of `const null`
// into such a field is `NULLABLE_FIELD` and assigns nothing, and the constructor then returns with `w` not in `DA`, rule 3: the
// same code). The `null` is a constant here, with no local in between.
public final class OwnNullFieldNull {
    int[] w;
    OwnNullFieldNull() { this.w = null; }
}
