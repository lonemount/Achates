// achates-fixture
// source: ownership-rule
// feature: OwnDispatchAbstract
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: rule:dispatch
// method: run

package ownership;

// An abstract method with two concrete overrides, called through the abstract class. No method of `Shape` itself has code (JVMS
// 5.4.6 never selects an abstract method), and the two concrete subclasses give two selections, so the call has no single
// target: `UNRESOLVED_DISPATCH` (docs/ir-spec.md L34, step 2; "`target` is never abstract").
public final class OwnDispatchAbstract {
    static int run(Shape s) { return s.area(); }
}

abstract class Shape {
    abstract int area();
}

final class Sq extends Shape {
    int side;
    int area() { return side * side; }
}

final class Circle extends Shape {
    int r;
    int area() { return 3 * r * r; }
}
