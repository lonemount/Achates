// achates-fixture
// source: ownership-rule
// feature: OwnKtSafeCallField
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params
// method: lenParam
// method: lenField

package ownership;

// Java twin of the Kotlin file (open question 7's pairs). Kotlin's `a?.size ?: 0` is a test of `a` against `null` and a read of its
// length; Java writes the same test by hand. A parameter that is tested against `null` is accepted (docs/ownership.md section 6,
// `nonnull-params`: the `nullcmp` of a `Ref` is kept and needs nothing), and so is the read of a field of an object that comes in,
// which `nonnull(h)` covers. Both accepted, as in Kotlin.
public final class OwnKtSafeCallField {
    static int lenParam(int[] a) { return a == null ? 0 : a.length; }

    static int lenField(Holder h) { return h.w == null ? 0 : h.w.length; }
}

final class Holder {
    int[] w;

    static Holder gen(int seed) {
        Holder h = new Holder();
        h.w = new int[(seed & 3) + 1];
        return h;
    }
}
