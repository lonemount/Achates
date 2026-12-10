// achates-fixture
// source: ownership-rule
// feature: OwnTypeInterface
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lownership/Shape;
// evidence: none
// covers: rule:type-classes
// method: f

package ownership;

// An interface as the type of a parameter. An interface of the analysed classes is an object class, so the lifter lifts the
// method; the checker sorts `Shape` as an open class (docs/ownership.md section 3, rule 3: not a final class) and reports its
// descriptor. The method calls nothing through the interface: the one thing in it that is refused is the type.
public final class OwnTypeInterface {
    static int f(Shape s) { return 1; }
}

interface Shape {
    int area();
}
