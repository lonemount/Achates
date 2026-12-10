// achates-fixture
// source: ownership-rule
// feature: OwnReturnField
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnFieldDriver#run
// covers: rule:params-borrowed
// method: getW
// method: inner

package ownership;

// `return this.w` returns the object's own array: the caller then holds a reference into a parameter's tree, and a write through it
// changes the object (docs/ownership.md section 6 `params-borrowed`, section 11 example 10: `getW`). `inner` returns an array
// that is two fields deep (`this.b.w`).
public final class OwnReturnField {
    int[] w;
    Box b;

    OwnReturnField() {
        this.w = new int[4];
        this.b = new Box();
    }

    int[] getW() { return this.w; }
    int[] inner() { return this.b.w; }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}

final class OwnReturnFieldDriver {
    static void run() {
        OwnReturnField o = new OwnReturnField();
        int[] r = o.getW();
        r[0] = 9;
        if (o.w[0] != 9) { throw new IllegalStateException("not shared"); }
        int[] s = o.inner();
        s[1] = 5;
        if (o.b.w[1] != 5) { throw new IllegalStateException("not shared"); }
    }
}
