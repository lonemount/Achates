// achates-fixture
// source: jvm-spec
// feature: ObjInstanceofSealed
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-class, rule:type-classes
// method: isCircle
// method: isBlank
// method: isShape
// method: radius
// method: radiusCast
// method: area
// method: kind
// method: negated
// method: both
// method: forced
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:sealed-class, rule:type-classes
// method: wrongArm
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:sealed-class, rule:type-classes
// method: afterJoin
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:sealed-class, rule:type-classes
// method: isDog
// verdict: REJECT
// reason: UNSUPPORTED_INSN:instanceof
// evidence: none
// covers: tricky:sealed-class, rule:type-classes
// method: isLeaf1
// verdict: REJECT
// reason: UNSUPPORTED_INSN:instanceof
// evidence: none
// covers: tricky:sealed-class, rule:type-classes

package spec;

// `instanceof` and `checkcast` over a sealed hierarchy. `Shape` is an abstract class whose class file has a `PermittedSubclasses` attribute
// naming `Circle`, `Rect` and `Blank`, each `final` and extending it: a closed class tree (docs/ir-spec.md 2.6.1; clauses (c), (d) and (e) hold),
// so `Shape` is a node and the three classes are its variants. `s instanceof P` for a node or a variant `P` of the tree of `s`'s class
// is the IR's `test` (3.2.4: 0 on null, 1 when the object's variant is P or below it), and a `checkcast P` of a local that the
// must-analysis of 6.1 has proved to hold P (on the true edge of a test of the same local, through a copy such as the binding of
// `instanceof Circle c`) is a marked narrowing. The node is a supported type at a parameter (ownership 3.1, promise v4: its variants are
// value classes and it declares no instance field), so every method that keeps to tests and proved casts is ACCEPT, and the model
// must give 0 for null and the right case for every variant (the input builder builds each variant in turn, through `Shape.gen`):
// `isCircle`, `isBlank`, `isShape` (a test of the node itself), `radius`, `radiusCast`, `area`, `kind`, `negated` (the binding on the
// other branch) and `both` (two node parameters).
//
// Three casts are not proved, and a cast that is not proved is the type row `UNSUPPORTED_INSN:checkcast` of step 3 (7.3): `forced` casts
// with no test, `wrongArm` tests `Circle` and casts to `Rect`, and `afterJoin` casts after a join of an edge that proved `Circle` and one
// that proved nothing (the meet keeps no fact, 6.1). Two tests are outside every closed tree and are `UNSUPPORTED_INSN:instanceof` in step 1:
// `isDog` over a sealed *interface* (an interface is no candidate, 2.6.1) and `isLeaf1` over an abstract class that is not sealed.

abstract sealed class Shape permits Circle, Rect, Blank {
    static Shape gen(int seed) {
        switch (Math.floorMod(seed, 3)) {
            case 0: return new Circle(seed);
            case 1: return new Rect(seed, seed + 1);
            default: return new Blank();
        }
    }
}

final class Circle extends Shape {
    final int r;
    Circle(int r) { this.r = r; }
}

final class Rect extends Shape {
    final int w;
    final int h;
    Rect(int w, int h) { this.w = w; this.h = h; }
}

final class Blank extends Shape {
}

sealed interface Animal permits Dog, Cat {
}

final class Dog implements Animal {
}

final class Cat implements Animal {
}

abstract class Base {
}

final class Leaf1 extends Base {
}

final class Leaf2 extends Base {
}

public final class ObjInstanceofSealed {
    static boolean isCircle(Shape s) { return s instanceof Circle; }
    static boolean isBlank(Shape s) { return s instanceof Blank; }
    static boolean isShape(Shape s) { return s instanceof Shape; }
    static int radius(Shape s) {
        if (s instanceof Circle c) return c.r;
        return -1;
    }
    static int radiusCast(Shape s) {
        if (s instanceof Circle) return ((Circle) s).r;
        return -2;
    }
    static int area(Shape s) {
        if (s instanceof Circle c) return c.r * c.r * 3;
        else if (s instanceof Rect r) return r.w * r.h;
        else return 0;
    }
    static int kind(Shape s) {
        if (s instanceof Circle) return 1;
        if (s instanceof Rect) return 2;
        if (s instanceof Blank) return 3;
        return 0;
    }
    static int negated(Shape s) {
        if (!(s instanceof Rect r)) return 0;
        return r.w + r.h;
    }
    static int both(Shape s, Shape t) {
        int n = 0;
        if (s instanceof Circle) n += 1;
        if (t instanceof Circle) n += 2;
        return n;
    }
    static boolean isDog(Animal a) { return a instanceof Dog; }
    static boolean isLeaf1(Base b) { return b instanceof Leaf1; }
    static int forced(Shape s) { return ((Circle) s).r; }
    static int wrongArm(Shape s) {
        if (s instanceof Circle) return ((Rect) s).w;
        return 0;
    }
    static int afterJoin(Shape s, boolean b) {
        if (b && s instanceof Circle) return 1;
        return ((Circle) s).r;
    }
}
