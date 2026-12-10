// achates-fixture
// source: ownership-rule
// feature: OwnTypeFinalFieldMutableObj
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lownership/Holder;
// evidence: none
// covers: rule:type-classes
// method: f

package ownership;

// A final class with a field of a type that the model has no structure for (a mutable object of the JDK, `StringBuilder`): the
// class is final, but one field is not scalar, array or class of the model, so it is an open class (docs/ownership.md section 3, rule
// 3). The method reads only the `int` field, and is refused for the type of its parameter all the same: the type is judged
// whole, not field by field.
public final class OwnTypeFinalFieldMutableObj {
    static int f(Holder h) { return h.n; }
}

final class Holder {
    int n;
    StringBuilder sb;
}
