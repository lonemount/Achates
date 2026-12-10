// achates-fixture
// source: ownership-rule
// feature: OwnTypeBoxed
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Integer;
// evidence: none
// covers: rule:type-classes
// method: param
// method: field
// reason: UNSUPPORTED_TYPE:Lownership/Slot;

package ownership;

// A boxed number is a platform class, so it is no type of the model. As a parameter (`param`) the lifter refuses the method for
// its signature (docs/ir-spec.md section 7). As the type of a field (`field`) the lifter lifts the method, since `Slot` is an object
// class, and the checker sorts `Slot` as an open class, because a field has a type that no model has (docs/ownership.md
// section 3, rule 3), and reports its descriptor.
public final class OwnTypeBoxed {
    static int param(Integer x) { return 1; }
    static int field(Slot s) { return s.n; }
}

final class Slot {
    int n;
    Integer boxed;
}
