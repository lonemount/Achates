// achates-fixture
// source: ownership-rule
// feature: OwnKtLateinitRead
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:exceptions, rule:field-nonnull
// method: first()I
// method: setUp(I)V

package ownership;

// Java twin of the Kotlin file. Kotlin's `lateinit` read is a null test with a call of `Intrinsics.throwUninitializedPropertyAccessException`
// on the `null` path, which no rule models. Java writes the same intent by hand: `if (w == null) throw new IllegalArgumentException("w")`,
// a `throw` of a fresh exception of a modeled class with a message (docs/ir-spec.md L35), and the method is accepted. The test is
// a `nullcmp` of a field that the manifest's `nonnull(this)` covers, and the arm that throws ends the path. `setUp` assigns the
// field a fresh array and is accepted. (The constructor, which leaves the field unset, is not a part: it is `OwnNullFieldUnset`.)
public final class OwnKtLateinitRead {
    private int[] w;

    void setUp(int n) { this.w = new int[(n & 7) + 1]; }

    int first() {
        if (w == null) { throw new IllegalArgumentException("w"); }
        return w[0];
    }

    static OwnKtLateinitRead gen(int seed) {
        OwnKtLateinitRead o = new OwnKtLateinitRead();
        o.setUp(seed);
        return o;
    }
}
