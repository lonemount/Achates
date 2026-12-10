// achates-fixture
// source: ownership-rule
// feature: OwnTypeObject
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: rule:type-classes
// method: f

package ownership;

// `Object` as a parameter: it is a platform class, not an object class (docs/ir-spec.md 2.6), so the lifter refuses the method for its
// signature (section 7, the row "the type of a parameter or of the return is anything else"), with the descriptor as the detail.
public final class OwnTypeObject {
    static int f(Object o) { return 1; }
}
