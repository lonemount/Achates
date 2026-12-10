// achates-fixture
// source: ownership-rule
// feature: OwnNullFieldUnset
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// covers: rule:field-nonnull
// method: <init>(IZ)V

package ownership;

// One constructor path leaves the field `w` unassigned: it is `null` there (JVMS 6.5 `new`: every field starts at its default).
// `DA` meets by intersection at the join after the `if`, so `w` is not in it at the `return`, and rule 3 of docs/ownership.md
// section 4, "Definite assignment", reports `NULLABLE_FIELD`. The other path assigns it, and `n` is a scalar: no rule asks about it.
public final class OwnNullFieldUnset {
    int[] w;
    int n;
    OwnNullFieldUnset(int n, boolean b) {
        if (b) {
            this.w = new int[2];
        }
        this.n = n;
    }
}
