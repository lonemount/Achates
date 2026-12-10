// achates-fixture
// source: ownership-rule
// feature: OwnTypeLeafField
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:field-nonnull
// method: frameK
// method: outerZ
// method: setFieldCtr
// method: storeCtr

package ownership;

// A final class with a field whose type is a leaf class: the field's class is a type, so `Frame` (a field of the owned leaf
// class `Ctr`) and `Outer` (a field of `Frame`) are owned classes (docs/ownership.md section 3, rule 2). `frameK` and `outerZ`
// read one scalar field and never touch the leaf object; their manifests list `closed_world` all the same, because an object
// that is reachable from an argument is an object that the activation meets (section 8, item 7, and example 21). `setFieldCtr`
// writes through the field, and `storeCtr` moves a fresh leaf object into it. Every class but `Ctr` is final.
public final class OwnTypeLeafField {
    static int frameK(Frame f) { return f.k; }
    static int outerZ(Outer o) { return o.z; }
    static void setFieldCtr(Frame f, int v) { f.c.n = v; }
    static void storeCtr(Frame f, int n) { f.c = new Ctr(n); }
}

class Ctr {
    int n;
    int[] w;

    Ctr(int n) {
        this.n = n;
        this.w = new int[2];
    }

    static Ctr gen(int seed) { return new Ctr(seed - 2); }
}

final class Frame {
    Ctr c;
    int k;

    Frame(Ctr c, int k) {
        this.c = c;
        this.k = k;
    }

    static Frame gen(int seed) { return new Frame(Ctr.gen(seed), seed * 3); }
}

final class Outer {
    Frame f;
    int z;

    Outer(Frame f, int z) {
        this.f = f;
        this.z = z;
    }

    static Outer gen(int seed) { return new Outer(Frame.gen(seed), seed + 5); }
}
