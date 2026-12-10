// achates-fixture
// source: ownership-rule
// feature: OwnTypeString
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;
// evidence: none
// covers: rule:type-classes
// method: f

package ownership;

// A `String` as a parameter. The only use of a `String` that the model has is a constant that goes straight into an exception's
// constructor (docs/ir-spec.md L29, L35; `ThrowFresh`); a `String` parameter is a platform class, so the lifter refuses the
// method for its signature, with the descriptor as the detail (section 7).
public final class OwnTypeString {
    static int f(String s) { return 1; }
}
