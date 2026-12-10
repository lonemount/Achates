// achates-fixture
// source: ownership-rule
// feature: OwnNullFieldReadEarly
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// covers: rule:field-nonnull
// method: <init>(I)V

package ownership;

// The constructor reads the field `w` of the object it is building before it assigns it: `this.w` is `null` there, and the
// model's field is unset (docs/ownership.md section 4, rule 1 of "Definite assignment": a read of a field of an array or class type of
// the receiver while the field is not in `DA`). The assignment that follows puts `w` in `DA`, so rule 3 has nothing to report.
public final class OwnNullFieldReadEarly {
    int[] w;
    int n;
    OwnNullFieldReadEarly(int a) {
        this.n = this.w.length + a;
        this.w = new int[2];
    }
}
