// achates-fixture
// source: jvm-spec
// feature: ObjSealedField
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-class, rule:type-classes
// method: radiusOf
// method: kindOf
// method: bothKinds
// method: withScalar
// method: Holder#radius()I
// method: repeatRead
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:sealed-class

package spec;

// A sealed class as the type of a field (docs/ownership.md 3.1: "A node-typed field is judged in the same least fixed point as the other
// class-typed fields: it is supported when that node is supported"; promise v4). `Holder` has a final field `s` of the node `Shape` (value
// variants `Circle` and `Rect`; no instance field in the node) and a scalar `n`. The harness builds a `Holder` with `Holder.gen`, whose field
// holds each variant in turn (format 9.1: "a node-typed field takes its variant from its field seed"). A read of the field into a local
// (`Shape s = h.s`) binds the local to the path `(P(0), .s)`, whose classes are the node's variants (section 4, "Typed junctions"), and a
// test of that local and the cast after it are the `test` and the proved narrowing of 3.2.4: `radiusOf`, `kindOf`, `bothKinds` (two holders)
// and `withScalar` (a narrowed variant's fields beside a scalar field of the holder), and `Holder#radius`, an instance method that tests the
// field of `this`, are ACCEPT. `repeatRead` tests `h.s` and then reads `h.s` again for the cast: the second read is a new value for the
// must-analysis, which does not identify repeated reads of a final field (3.1, "Repeated property reads (N14)"), so the cast is unproved,
// `UNSUPPORTED_INSN:checkcast` (7.3). Reads only: what a store of a node into a field of such a class is (a copy or a move, and whether
// `Holder` is a value class) the texts do not say, so no part here stores one.

abstract sealed class Shape permits Circle, Rect {
    static Shape gen(int seed) {
        return Math.floorMod(seed, 2) == 0 ? new Circle(seed) : new Rect(seed, seed + 1);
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

final class Holder {
    final Shape s;
    final int n;
    Holder(Shape s, int n) { this.s = s; this.n = n; }
    static Holder gen(int seed) { return new Holder(Shape.gen(seed), seed); }
    int radius() {
        if (s instanceof Circle c) return c.r;
        return -1;
    }
}

public final class ObjSealedField {
    static int radiusOf(Holder h) {
        Shape s = h.s;
        if (s instanceof Circle c) return c.r;
        return -1;
    }
    static int kindOf(Holder h) {
        Shape s = h.s;
        if (s instanceof Circle) return 1;
        if (s instanceof Rect) return 2;
        return 0;
    }
    static int bothKinds(Holder a, Holder b) { return kindOf(a) * 10 + kindOf(b); }
    static int withScalar(Holder h) {
        Shape s = h.s;
        if (s instanceof Rect r) return r.w * h.n + r.h;
        return h.n;
    }
    static int repeatRead(Holder h) {
        if (h.s instanceof Circle) return ((Circle) h.s).r;
        return -1;
    }
}
