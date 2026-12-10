// achates-fixture
// source: jvm-spec
// feature: CallCha
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: areaOf
// method: areaNew
// method: cellsOf
// method: grow
// method: callsInside
// method: Sq#<init>(I)V
// method: Sq#area()I
// method: Sq#cells()[I
// method: Sq#grow(I)V

package spec;

// `invokevirtual` of methods that are neither private nor final, with the receiver typed by a class that nothing extends (a leaf
// class, docs/ownership.md section 3): the selections of every analysed class that is `Sq` or below it give one method, `Sq`'s
// own, so the call is `dispatch: cha` (docs/ir-spec.md L34, step 2) and the manifest lists `closed_world`. `CallLeaf` has an object
// argument and a `void` result; this one has the receiver as a parameter (`areaOf`), an object that the method made (`areaNew`),
// a result that is a fresh array (`cellsOf`), a writer followed by a reader (`grow`), and a caller that names no leaf class
// itself and still lists the word because its callee does (`callsInside`, docs/ownership.md section 8, "Callees").
public final class CallCha {
    static int areaOf(Sq q) { return q.area(); }
    static int areaNew(int s) {
        Sq q = new Sq(s);
        return q.area();
    }
    static int[] cellsOf(Sq q) { return q.cells(); }
    static int grow(Sq q, int d) {
        q.grow(d);
        return q.area();
    }
    static int callsInside(int s) { return areaNew(s) + 1; }
}

class Sq {
    int s;

    Sq(int s) { this.s = s; }

    int area() { return s * s; }

    int[] cells() {
        int[] r = new int[s];
        for (int i = 0; i < s; i++) { r[i] = i; }
        return r;
    }

    void grow(int d) { s += d; }

    static Sq gen(int seed) { return new Sq(seed + 2); }
}
