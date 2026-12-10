// achates-fixture
// source: ownership-rule
// feature: OwnStoreParamToField
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreParamToFieldDriver#run
// covers: rule:params-borrowed
// method: keep
// method: setW

package ownership;

// `this.w = a` stores the caller's array into a field: the caller and the object now hold one array (docs/ownership.md section 6
// `params-borrowed`, section 11 example 10: `setW`). `keep` is the form through `this`, `setW` the form over a parameter object.
public final class OwnStoreParamToField {
    int[] w;

    OwnStoreParamToField() { this.w = new int[4]; }

    void keep(int[] a) { this.w = a; }
    static void setW(Box b, int[] a) { b.w = a; }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}

final class OwnStoreParamToFieldDriver {
    static void run() {
        OwnStoreParamToField o = new OwnStoreParamToField();
        int[] a = new int[4];
        o.keep(a);
        a[0] = 7;
        if (o.w[0] != 7) { throw new IllegalStateException("not shared"); }
        Box b = new Box();
        int[] c = new int[4];
        OwnStoreParamToField.setW(b, c);
        c[1] = 5;
        if (b.w[1] != 5) { throw new IllegalStateException("not shared"); }
    }
}
