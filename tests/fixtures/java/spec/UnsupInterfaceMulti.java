// achates-fixture
// source: jvm-spec
// feature: UnsupInterfaceMulti
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: Square#<init>(I)V
// method: Square#size()I
// method: Tri#<init>(II)V
// method: Tri#size()I
// method: callSized
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: rule:dispatch

package spec;

// `invokeinterface` of an interface with two implementations (JVMS 6.5 `invokeinterface`; docs/ir-spec.md L34, step 2): the
// selections over the classes that implement `Shape`, `Square`'s `size` and `Tri`'s, give two methods, so the call has no single
// target and the method is refused with `UNRESOLVED_DISPATCH` (section 7, step 4). The lifter lifts both classes and their methods
// (each is an entry that is accepted: a final class and no call), so the refusal is the call's alone. The one-implementation
// case, which resolves, is `CallInterfaceSingle`.
public final class UnsupInterfaceMulti {
    static int callSized(Shape s) { return s.size(); }
}

interface Shape {
    int size();
}

final class Square implements Shape {
    int side;

    Square(int side) { this.side = side; }

    public int size() { return side * side; }

    static Square gen(int seed) { return new Square(seed + 1); }
}

final class Tri implements Shape {
    int base;
    int height;

    Tri(int base, int height) {
        this.base = base;
        this.height = height;
    }

    public int size() { return base * height / 2; }

    static Tri gen(int seed) { return new Tri(seed + 2, seed * 3); }
}
