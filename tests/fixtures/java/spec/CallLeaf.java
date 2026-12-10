// achates-fixture
// source: jvm-spec
// feature: CallLeaf
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: dotTwo
// method: selfDot
// method: scaleBy
// method: Vec#<init>(II)V
// method: Vec#dot(Lspec/Vec;)J
// method: Vec#scale(I)V

package spec;

// `invokevirtual` of methods that are neither private nor final, on a class that nothing extends: each selection gives the
// class's own method, so the call is `dispatch: cha` (docs/ir-spec.md L34) and the manifest lists `closed_world`. The calls pass
// an object argument and a `void` result. `selfDot` passes one object as both the receiver and the argument: the callee only
// reads them, so the call is accepted (docs/ownership.md section 5.1, rule 3; the call `x.dot(x)`). `scaleBy` calls a writer on its
// parameter.
public final class CallLeaf {
    static long dotTwo(Vec a, Vec b) { return a.dot(b); }
    static long selfDot(Vec a) { return a.dot(a); }
    static void scaleBy(Vec v, int k) { v.scale(k); }
}

class Vec {
    int x;
    int y;

    Vec(int x, int y) {
        this.x = x;
        this.y = y;
    }

    long dot(Vec o) { return (long) x * o.x + (long) y * o.y; }

    void scale(int k) {
        x *= k;
        y *= k;
    }

    static Vec gen(int seed) { return new Vec(seed - 3, seed * 2); }
}
