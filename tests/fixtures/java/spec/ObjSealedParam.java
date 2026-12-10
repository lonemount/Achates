// achates-fixture
// source: jvm-spec
// feature: ObjSealedParam
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-class, rule:type-classes
// method: radius
// method: viaCallee
// method: tagOf
// method: bump
// method: bumpTwice
// method: bumpAndRead
// method: bumpBoth
// method: readBoth
// method: Shape#tag()I
// method: Circle#area()I
// method: Rect#area()I
// method: areaOf
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: tricky:sealed-class, rule:dispatch

package spec;

// A sealed class as the type of a parameter (and of `this`): the boundary of docs/ownership.md 3.1, promise v4 ("A supported node is a type at
// every ordinary class boundary"). `Shape` (variants `Circle`, `Rect`, all `final` fields: value classes) and `Item` (variants `Counter`, `Flag`
// with mutable fields: owned classes) each declare no instance field, so each is a supported node; the harness builds a node argument as a
// variant, one after the other (docs/fixture-format.md 9.1), through the node's `gen` hook, and compares the result and the updated parameters.
//  - `radius`, `viaCallee`, `readBoth`: tests, proved narrowings and calls of a callee with a node parameter, ACCEPT. The node argument of a call
//    is handed over like any reference argument (5.1).
//  - `bump`, `bumpTwice`, `bumpAndRead`, `bumpBoth`: a narrowed owned variant is written in place (`c.n += 1`, `f.on = !f.on`). "If a narrowed
//    owned value is mutated, the write-back reconstructs the original inductive case at the root with the updated variant structure, preserving
//    its tag" (3.1, "Flow and narrowing"): ACCEPT, and the model must return the updated node for the parameter with the same variant.
//  - `tagOf` calls `tag()`, a `final` method declared on the node `Shape`: one target, `exact`, and "an ordinary instance method declared on
//    a node is judged with its node-typed `this` by the same rules" (3.1, "The boundary"), so `Shape#tag` is an ACCEPT entry and so is its caller.
//    `Circle#area` and `Rect#area` are ordinary methods of the variants.
//  - `areaOf` calls `area()`, abstract on `Shape` and implemented by two variants: two targets, `UNRESOLVED_DISPATCH` (7.3, step 4; 3.1
//    "Dispatch": "multiple targets are still UNRESOLVED_DISPATCH"), evidence `none`.

abstract sealed class Shape permits Circle, Rect {
    final int tag() { return 7; }
    abstract int area();
    static Shape gen(int seed) {
        return Math.floorMod(seed, 2) == 0 ? new Circle(seed) : new Rect(seed, seed + 1);
    }
}

final class Circle extends Shape {
    final int r;
    Circle(int r) { this.r = r; }
    static Circle gen(int seed) { return new Circle(seed); }
    int area() { return r * r * 3; }
}

final class Rect extends Shape {
    final int w;
    final int h;
    Rect(int w, int h) { this.w = w; this.h = h; }
    static Rect gen(int seed) { return new Rect(seed, seed + 1); }
    int area() { return w * h; }
}

abstract sealed class Item permits Counter, Flag {
    static Item gen(int seed) {
        return Math.floorMod(seed, 2) == 0 ? new Counter(seed) : new Flag(seed > 1);
    }
}

final class Counter extends Item {
    int n;
    Counter(int n) { this.n = n; }
}

final class Flag extends Item {
    boolean on;
    Flag(boolean on) { this.on = on; }
}

public final class ObjSealedParam {
    static int radius(Shape s) {
        if (s instanceof Circle c) return c.r;
        return -1;
    }
    static int viaCallee(Shape s) { return radius(s) + 1; }
    static int tagOf(Shape s) { return s.tag(); }
    static int areaOf(Shape s) { return s.area(); }
    static void bump(Item i) {
        if (i instanceof Counter c) c.n += 1;
        else if (i instanceof Flag f) f.on = !f.on;
    }
    static void bumpTwice(Item i) {
        bump(i);
        bump(i);
    }
    static int bumpAndRead(Item i) {
        bump(i);
        if (i instanceof Counter c) return c.n;
        return 0;
    }
    static void bumpBoth(Item a, Item b) {
        bump(a);
        bump(b);
    }
    static int readBoth(Shape a, Shape b) { return radius(a) + radius(b); }
}
