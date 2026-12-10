// achates-fixture
// source: jvm-spec
// feature: CtorObjectInit
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: Empty#<init>()V
// method: Duo#<init>(II)V
// method: Wide#<init>(JIZBSC)V
// method: emptyObject
// method: makeSum
// method: makeWide
// method: roundTrip

package spec;

// `java/lang/Object.<init>()V` called on the receiver of a constructor does nothing, and the lifter writes no step for it
// (docs/ir-spec.md L33). `Empty` has no field: its constructor is that call and a return. `Duo` and `Wide` have
// constructors that only store their parameters, one field each, with every scalar type for `Wide`; the constructed object is the
// result (docs/promise/same-behavior.md 3.4).
public final class CtorObjectInit {
    static int emptyObject(int x) { Empty e = new Empty(); return x + 1; }
    static int makeSum(int a, int b) { Duo p = new Duo(a, b); return p.x + p.y; }
    static long makeWide(long l, int i, boolean z, byte b, short s, char c) {
        Wide w = new Wide(l, i, z, b, s, c);
        return w.l + w.i + (w.z ? 1 : 0) + w.b + w.s + w.c;
    }
    static Duo roundTrip(int a, int b) { return new Duo(b, a); }
}

final class Empty {
}

final class Duo {
    int x;
    int y;
    Duo(int x, int y) { this.x = x; this.y = y; }
}

final class Wide {
    long l;
    int i;
    boolean z;
    byte b;
    short s;
    char c;
    Wide(long l, int i, boolean z, byte b, short s, char c) {
        this.l = l; this.i = i; this.z = z; this.b = b; this.s = s; this.c = c;
    }
}
