// achates-fixture
// source: jvm-spec
// feature: FieldInt
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: set
// method: setGet
// method: inc
// method: addTo
// method: copy
// method: sum
// method: swap
// method: wrap
// method: IntBox#twice()I
// method: IntBox#reset()V
// method: IntBox#addGet(I)I

package spec;

// `putfield` and `getfield` of an `int` field, through a parameter (the object is written in place and its new value is
// compared) and through `this`. `wrap` runs the field over the edge of the type. `copy` and `swap` read a field of one
// parameter and write a field of another: two objects, disjoint (docs/promise/assumptions.md, `disjoint(p, q)`), scalars only.
public final class FieldInt {
    static int get(IntBox b) { return b.v; }
    static void set(IntBox b, int v) { b.v = v; }
    static int setGet(IntBox b, int v) { b.v = v; return b.v; }
    static void inc(IntBox b) { b.v++; }
    static void addTo(IntBox b, int d) { b.v += d; }
    static void copy(IntBox dst, IntBox src) { dst.v = src.v; }
    static int sum(IntBox a, IntBox b) { return a.v + b.v; }
    static void swap(IntBox a, IntBox b) { int t = a.v; a.v = b.v; b.v = t; }
    static int wrap(IntBox b, int d) { b.v = Integer.MAX_VALUE; b.v += d; return b.v; }
}

final class IntBox {
    int v;
    int twice() { return this.v * 2; }
    void reset() { this.v = 0; }
    int addGet(int d) { this.v += d; return this.v; }
}
