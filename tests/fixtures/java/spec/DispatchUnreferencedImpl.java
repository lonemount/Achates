// achates-fixture
// source: jvm-spec
// feature: DispatchUnreferencedImpl
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: viaClass
// method: viaAbstractOnly
// method: viaIface
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none

package spec;

// The selections of an interface call range over every analysed class on the class path, "whatever the entries and the closure"
// (docs/ir-spec.md L34 step 2, 2.6): a second implementation that no method of the run mentions still counts, because a class that
// the program loads from its class path can be the receiver. `Circle` is named by no method here, and it makes `viaIface` refuse
// with `UNRESOLVED_DISPATCH`: the selections give two methods. The call `viaClass` has the same receiver but names the final class
// `Sq`, so its dispatch is exact and the other implementation is not looked at. `viaAbstractOnly` calls `Shape2.area`, whose
// implementations are the final class `Sq2` and the abstract class `Abs2`, which has no subclass: selection is made for each
// concrete class, so the abstract one adds none, and the one target is `Sq2.area` (`cha`).
public final class DispatchUnreferencedImpl {
    static int viaIface(int n) {
        Shape s = new Sq(n);
        return s.area();
    }

    static int viaClass(int n) {
        Sq s = new Sq(n);
        return s.area();
    }

    static int viaAbstractOnly(int n) {
        Shape2 s = new Sq2(n);
        return s.area();
    }
}

interface Shape {
    int area();
}

final class Sq implements Shape {
    final int side;
    Sq(int side) { this.side = side; }
    public int area() { return side * side; }
}

final class Circle implements Shape {
    final int r;
    Circle(int r) { this.r = r; }
    public int area() { return 3 * r * r; }
}

interface Shape2 {
    int area();
}

final class Sq2 implements Shape2 {
    final int side;
    Sq2(int side) { this.side = side; }
    public int area() { return side * side; }
}

abstract class Abs2 implements Shape2 {
}
