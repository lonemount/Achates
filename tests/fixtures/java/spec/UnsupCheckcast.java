// achates-fixture
// source: jvm-spec
// feature: UnsupCheckcast
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none

package spec;

// A downcast, `(Circle) s` with `s` a `Shape` (JVMS 6.5 `checkcast`: the JVM throws `ClassCastException` when the object is not a
// `Circle`). The lifter writes no step for a `checkcast` only when the analysis shows that it cannot throw (docs/ir-spec.md L36:
// `null`, or a type assignable to the target); here the type is `Shape` and the target is its subclass, so the method is refused
// (a type row, section 7). The read of `c.r` is a field of an object class and is lifted. The classes are the ones that the cast
// names, an abstract class and a subclass: both are object classes, so no other reason comes with it. (A cast of a non-sealed
// hierarchy is what PLAN 3.1 leaves out until M6.)
public final class UnsupCheckcast {
    static int radius(Shape s) {
        Circle c = (Circle) s;
        return c.r;
    }
}

abstract class Shape {
}

final class Circle extends Shape {
    int r;
}
