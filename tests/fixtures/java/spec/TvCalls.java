// achates-fixture
// source: jvm-spec
// feature: TvCalls
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-calls, rule:call-sites, rule:dispatch

package spec;

// Translation validation (M12-F1): calls (docs/ir-spec.md 3.3, section 5 rule 5). A static call, an instance call on a final class (dispatch exact),
// on a leaf class that is not final (dispatch cha: one target among the analysed classes), through an interface with one implementation, the
// constructors of a final and of a leaf class, a callee that throws, an argument of a narrow type, and a call whose arguments are calls.
public final class TvCalls {
    static int twice(int x) { return 2 * x; }
    static int viaStatic(int x) { return twice(x) + twice(x + 1); }
    static int nested(int x) { return twice(twice(twice(x))); }
    static int viaFinal(Fin f, int x) { return f.add(x); }
    static int viaLeaf(Leaf l, int x) { return l.add(x); }
    static int newFinal(int x) {
        Fin f = new Fin(x);
        return f.add(1);
    }
    static int newLeaf(int x) {
        Leaf l = new Leaf(x);
        return l.add(1);
    }
    static int voidCall(Fin f, int x) {
        f.set(x);
        return f.v;
    }
    static int viaIfaceLocal(int x) {
        Shape s = new Sq(x);
        return s.area();
    }
    static int thrower(int x) {
        if (x < 0) { throw new IllegalArgumentException(); }
        return x;
    }
    static int callThrows(int x) { return thrower(x) + 1; }
    static void dropped(int x) { thrower(x); }
    static int takesChar(char c) { return c + 1; }
    static int takesByte(byte b) { return b - 1; }
    static int takesBool(boolean z) { return z ? 5 : 6; }
    static int narrowArgs(int x) { return takesChar((char) x) + takesByte((byte) x) + takesBool(x > 0); }
    static int argsInOrder(Fin f, int x) { return pair(f.add(x), f.add(x + 1)); }
    static int pair(int a, int b) { return a * 7 + b; }
    static long wide(long a, int b) { return a + b; }
    static long callWide(int x) { return wide(x, x) + wide(1L << 40, x); }
}

final class Fin {
    int v;

    Fin(int v) { this.v = v; }

    int add(int d) { return v + d; }

    void set(int d) { v = d; }

    static Fin gen(int seed) { return new Fin(seed * 11); }
}

class Leaf {
    int v;

    Leaf(int v) { this.v = v; }

    int add(int d) { return v + d; }

    static Leaf gen(int seed) { return new Leaf(seed * 13); }
}

interface Shape {
    int area();
}

final class Sq implements Shape {
    final int s;

    Sq(int s) { this.s = s; }

    public int area() { return s * s; }
}
