// achates-fixture
// source: ownership-rule
// feature: OwnDispatchInterfaceOne
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: run
// method: Sq#<init>(I)V
// method: Sq#area()I

package ownership;

// A call through an interface that one class implements: the selections of the only concrete class that implements `Shape` give
// `Sq.area`, so the lifter finds one target and writes `dispatch: cha` (docs/ir-spec.md L34, step 2), and the manifest of `run`
// lists `closed_world`: the result is the JVM's on the executions where no class that Achates did not read implements `Shape`
// (docs/promise/assumptions.md section 2). `Sq` is final, so it is a type; `Shape` is only the name in the instruction, since
// `sh` holds the object that `new Sq` made (docs/ir-spec.md L30, "No subtyping"), and no method here takes or returns a `Shape`.
public final class OwnDispatchInterfaceOne {
    static int run(int n) {
        Sq s = new Sq(n);
        Shape sh = s;
        return sh.area() + 1;
    }
}

interface Shape {
    int area();
}

final class Sq implements Shape {
    final int side;
    Sq(int side) { this.side = side; }
    public int area() { return side * side; }
    static Sq gen(int seed) { return new Sq(seed - 2); }
}
