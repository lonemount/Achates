// achates-fixture
// source: ownership-rule
// feature: OwnTypeLeafCtor
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:field-nonnull, rule:fresh-allocations
// method: makeCtr
// method: ctrSumNew
// method: callsInside
// method: Ctr#<init>(I)V
// method: Ctr#<init>(II)V
// method: Ctr#<init>(IZ)V

package ownership;

// A static method that builds a leaf-class object with `new` and returns it: the result is fresh (docs/ownership.md section 4),
// and a `new` makes exactly the class that it names, whatever else the JVM has loaded. `ctrSumNew` keeps the object in a local and
// reads two of its fields (the second one the length of the array that its constructor allocated); `callsInside` calls it, so the
// word `closed_world` is listed for a leaf class that only a callee names (section 8, item 7). The constructors assign every
// field of an array type before they return (`field-nonnull`): `(I)V` allocates two elements, `(II)V` allocates a masked length,
// and `(IZ)V` is a `this(...)` call, after which every field counts as assigned.
public final class OwnTypeLeafCtor {
    static Ctr makeCtr(int n) { return new Ctr(n); }
    static int ctrSumNew(int n) {
        Ctr t = new Ctr(n);
        return t.n + t.w.length;
    }
    static int callsInside(int n) { return ctrSumNew(n) + 1; }
}

class Ctr {
    int n;
    int[] w;

    Ctr(int n) {
        this.n = n;
        this.w = new int[2];
    }

    Ctr(int n, int m) {
        this.n = n;
        this.w = new int[m & 3];
    }

    Ctr(int n, boolean flag) { this(n); }
}
