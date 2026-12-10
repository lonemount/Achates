// achates-fixture
// source: ownership-rule
// feature: OwnStoreFieldFromField
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreFieldFromFieldDriver#run
// covers: rule:params-borrowed
// method: takeW
// method: copyW

package ownership;

// `a.w = b.w` puts the array that `b` holds into a field of `a`: afterwards the two fields are one object, and a write through one
// shows through the other. The model would copy the tree (docs/ownership.md section 6 `params-borrowed`, section 11 example 10:
// `fieldFromField`). `takeW` is the form through `this`, `copyW` the form over two parameters; the witness runs both.
public final class OwnStoreFieldFromField {
    int[] w;

    OwnStoreFieldFromField() { this.w = new int[4]; }

    void takeW(OwnStoreFieldFromField other) { this.w = other.w; }
    static void copyW(Box a, Box b) { a.w = b.w; }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}

final class OwnStoreFieldFromFieldDriver {
    static void run() {
        Box a = new Box();
        Box b = new Box();
        OwnStoreFieldFromField.copyW(a, b);
        b.w[0] = 7;
        if (a.w[0] != 7) { throw new IllegalStateException("not shared"); }
        OwnStoreFieldFromField p = new OwnStoreFieldFromField();
        OwnStoreFieldFromField q = new OwnStoreFieldFromField();
        p.takeW(q);
        q.w[1] = 9;
        if (p.w[1] != 9) { throw new IllegalStateException("not shared"); }
    }
}
