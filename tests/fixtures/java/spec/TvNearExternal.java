// achates-fixture
// source: jvm-spec
// feature: TvNearExternal
// compilers: javac, ecj
// milestone: M12
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#signum(I)I
// evidence: none
// covers: corner:tv-near-miss, rule:callee-models
// method: sign

package spec;

// Near-miss (M12-F1): a call of a JDK method that is no row of the table of docs/ir-spec.md 7.2: `Integer.signum` has no model, so its
// caller is refused with UNKNOWN_EXTERNAL. The semantics has no meaning for a call whose target is neither a method of the document nor a row.
public final class TvNearExternal {
    static int sign(int x) { return Integer.signum(x); }
}
