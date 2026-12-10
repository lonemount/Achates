// achates-fixture
// source: ownership-rule
// feature: OwnKtInteropField
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:field-nonnull
// method: size()I
// method: head()I

package ownership;

// Java twin of the Kotlin file: a public field that is assigned in its declaration, read by two methods. In Java nothing in the
// declaration says that the field is non-null: the rule text takes it so for both languages (`nonnull(this)` covers the fields of
// `this`, and the constructor assigns a fresh array on its only path), and a writer of `null` in either language is outside it.
// The hook `gen` makes an object whose array has a usable length.
public final class OwnKtInteropField {
    public int[] w = new int[4];

    int size() { return w.length; }

    int head() { return w[0]; }

    static OwnKtInteropField gen(int seed) {
        OwnKtInteropField o = new OwnKtInteropField();
        o.w = new int[(seed & 3) + 1];
        return o;
    }
}
