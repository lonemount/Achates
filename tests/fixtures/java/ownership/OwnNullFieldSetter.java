// achates-fixture
// source: ownership-rule
// feature: OwnNullFieldSetter
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// covers: rule:field-nonnull
// method: set([IZ)V

package ownership;

// A setter that stores a value that may be `null` into the field `w`. A parameter is non-null by `nonnull(p)`, so `this.w = a`
// would be `ALIAS_STORE` (a parameter stored into a field, the evidence `monitor`): what makes this one `NULLABLE_FIELD` is the
// `null` arm of the conditional, which leaves the stored local maybe-null (docs/ownership.md section 5, `store field := load t` with `t`
// maybe-null: nothing is stored, so no alias is made).
public final class OwnNullFieldSetter {
    int[] w = new int[1];
    void set(int[] a, boolean keep) { this.w = keep ? a : null; }
}
