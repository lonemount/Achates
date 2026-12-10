// achates-fixture
// source: ownership-rule
// feature: OwnDispatchInterfaceTwo
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: rule:dispatch
// method: run

package ownership;

// An interface with two implementations, called through the interface: the selections of `Sq` and `Circle` give two methods, so
// the call has no single target (docs/ir-spec.md L34, step 2) and the lifter refuses `run` with `UNRESOLVED_DISPATCH`.
public final class OwnDispatchInterfaceTwo {
    static int run(Shape s) { return s.area(); }
}

interface Shape {
    int area();
}

final class Sq implements Shape {
    int side;
    public int area() { return side * side; }
}

final class Circle implements Shape {
    int r;
    public int area() { return 3 * r * r; }
}
