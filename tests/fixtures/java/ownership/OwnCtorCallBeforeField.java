// achates-fixture
// source: ownership-rule
// feature: OwnCtorCallBeforeField
// compilers: javac, ecj
// milestone: M7
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// covers: rule:field-nonnull
// method: <init>()V

package ownership;

// The constructor passes `this` to a call (`size()`, an instance method: the receiver is an argument) while the array field `w` is
// not yet assigned. The class is an owned class (an array field), so the receiver is an owned object and the callee sees the object
// itself: docs/ownership.md section 4, "Definite assignment", rule 2: a use of the receiver as an argument of a call, receiver
// included, while a field of array or class type is not in `DA`. `n` is a scalar and needs nothing; `w` is not assigned until the
// next line. javac and ECJ both compile it (only a direct read of `w` is refused by the language). The Java twin of `Early` in
// kotlin/ownership/OwnKtInitOrder.kt; the mirror with the call last is `OwnCtorCallAfterField`.
public final class OwnCtorCallBeforeField {
    final int n;
    final int[] w;

    OwnCtorCallBeforeField() {
        n = size();
        w = new int[4];
    }

    int size() { return 4; }
}
