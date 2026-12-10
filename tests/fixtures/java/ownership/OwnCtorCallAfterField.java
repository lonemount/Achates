// achates-fixture
// source: ownership-rule
// feature: OwnCtorCallAfterField
// compilers: javac, ecj
// milestone: M7
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull
// method: <init>()V

package ownership;

// The mirror of `OwnCtorCallBeforeField`: the array field `w` is assigned first, so it is in `DA` when `this` is passed to
// `size()` (docs/ownership.md section 4, "Definite assignment": a store `field(this, C, w) := v` with `v` a `Ref` puts `w` in `DA`;
// rule 2 has nothing left to report, and rule 3's return finds every field assigned). The Java twin of `Late` in
// kotlin/ownership/OwnKtInitOrder.kt. The constructed object is the result of the entry (docs/fixture-format.md section 9).
public final class OwnCtorCallAfterField {
    final int n;
    final int[] w;

    OwnCtorCallAfterField() {
        w = new int[4];
        n = size();
    }

    int size() { return 4; }
}
