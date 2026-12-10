// achates-fixture
// source: jvm-spec
// feature: ObjSealedResult
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-class, rule:type-classes
// method: makeCircle
// method: makeRect
// method: makeLocal
// method: makeCounter
// method: same
// method: useResult
// method: viaCallee
// method: makeTwo
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: tricky:sealed-class, rule:merge-paths
// method: pick
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: tricky:sealed-class, rule:merge-paths
// method: sameItem
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: ObjSealedResultDriver#run
// covers: tricky:sealed-class, rule:params-borrowed

package spec;

// A sealed class as the type of a result (docs/ownership.md 3.1, promise v4: a supported node is a type at every class boundary; before v4 the
// ir-spec 7.3 table refused it). A fresh variant returned where a node is declared is an ordinary flow from a class below the node into it
// (3.1, "Flow and narrowing": the model injects the variant into the inductive): `makeCircle`, `makeRect`, `makeLocal` (through a local of
// the node's type), `makeCounter` (an owned variant), `viaCallee` and `useResult` (the result of a call, tested and narrowed) are ACCEPT. A
// parameter of the node type returned as it is (`same`, value variants) shares no owned footprint with the caller ("if all variants are value
// classes, copies share no owned footprint"): ACCEPT. The rest follow the earlier rules on paths:
//  - `makeTwo` returns one of two fresh variants and `pick` one of two parameters: two paths at the join, `AMBIGUOUS_PATH` (section 4,
//    "Join"; ownership 10: "two fresh roots at a join"), evidence `none`;
//  - `sameItem` returns a parameter whose variants are owned: `ALIAS_RETURN`, shown by the monitor when the witness writes through the result and
//    reads it through the argument.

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

public final class ObjSealedResult {
    static Shape makeCircle(int n) { return new Circle(n); }
    static Shape makeRect(int w, int h) { return new Rect(w, h); }
    static Shape makeLocal(int n) {
        Shape s = new Circle(n);
        return s;
    }
    static Item makeCounter(int n) { return new Counter(n); }
    static Shape same(Shape a) { return a; }
    static int useResult(int n) {
        Shape s = makeCircle(n);
        if (s instanceof Circle c) return c.r;
        return -1;
    }
    static Shape viaCallee(int n) { return makeCircle(n + 1); }
    static Shape makeTwo(int n, boolean f) { return f ? new Circle(n) : new Rect(n, n); }
    static Shape pick(Shape a, Shape b, boolean f) { return f ? a : b; }
    static Item sameItem(Item i) { return i; }
}

final class ObjSealedResultDriver {
    static void run() {
        Counter c = new Counter(1);
        Item r = ObjSealedResult.sameItem(c);
        ((Counter) r).n = 9;
        if (c.n != 9) throw new IllegalStateException("not shared");
    }
}
