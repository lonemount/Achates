package obj6;

// Object shapes for the monitor of M4-T6 (fixture-format 6.2, decision "M4-S2" item 6): check (5) at the calls of an activation, and
// checks (1) to (3) on instance methods and constructors. Judged by tools/Judge6.java through MonitorRun, with the classification
// that OwnChecker.classify gives for the class records of this file (Box, Outer, Hold, Two, Pair, VP owned; Val a value class).
public final class Objs {
    static void add(Box a, Box b) { a.x = a.x + b.x + 1; }
    static void fill(Box b, int[] a) { a[0]++; }
    static void setN(Box b, int[] a) { b.x++; }
    static void readV(Val a, Val b) { int t = a.v + b.v; }
    static void deepW(Outer o, Box b) { b.x++; }
    static void outerOnly(Outer o, Box b) { o.n++; }
    static void rebox(Outer o, Box b) { o.box = new Box(); }
    static void boxW(VP p, Val v) { p.n++; }
    static void fill2(int[] a, int[] b) { a[0] = a[0] + b[0]; }

    static void self(Box b) { add(b, b); }                      // one object twice to a writer: [5]
    static void interior(Box b) { fill(b, b.w); }               // an object and its array, the array written: [5]
    static void interiorScalar(Box b) { setN(b, b.w); }         // the object's own scalar written: b is reached from the first alone
    static void values(Val v) { readV(v, v); }                  // a value object twice: outside every footprint
    static void valueField(VP p) { boxW(p, p.a); }              // p written, the value object shared: nothing
    static void deep(Outer o) { deepW(o, o.box); }              // the inner object reached from both, written: [5]
    static void deepOuter(Outer o) { outerOnly(o, o.box); }     // the outer object written, reached from the first alone
    static void deepRebind(Outer o) { rebox(o, o.box); }        // the outer object's cell rebound: not in the overlap
    static void distinct(Box a, Box b) { add(a, b); }           // two objects
    static void either(Box a, Box b, int k) { if (k == 0) add(a, a); else add(a, b); }   // F1: the witness passes one object twice to the innocent path
    // F3 (round 2): the witness passes one object twice; the activation moves a fresh array or object into it, then takes the innocent
    // path (accepted under disjoint(a, b)): the overlap at the call is the fresh one, reached through a and b only because they are one
    static void freshBox(Box a, Box b, int k) { a.w = new int[] {1}; if (k == 0) fill2(a.w, a.w); else fill2(a.w, b.w); }
    static void freshOuter(Outer o, Outer p, int k) { o.box = new Box(); if (k == 0) add(o.box, o.box); else add(o.box, p.box); }
    static void freshBoxGuilty(Box a, Box b, int k) { a.w = new int[] {1}; if (k == 0) fill2(a.w, a.w); else fill2(a.w, b.w); }   // the rejected path, distinct objects: [5]
    static void viaBoxes(Box a, Box b, int k) { if (k == 0) fill2(a.w, a.w); else fill2(a.w, b.w); }   // N6: two Boxes that the witness made share one array: nothing
}
final class Box {
    int x;
    int[] w = {1};
    Box() { }
    void addTo(Box o) { this.x = this.x + o.x + 1; }
    void twice() { addTo(this); }                               // receiver and argument one object: [5]
    void fillMine(int[] a) { a[0]++; }
    void viaReceiver() { fillMine(this.w); }                    // the receiver reaches the argument: [5]
    void keep(int[] a) { this.w = a; }                          // ALIAS_STORE: [1]
    int[] leak() { return this.w; }                             // ALIAS_RETURN: [1, 3]
    void freshMine(Box o, int k) { this.w = new int[] {1}; if (k == 0) Objs.fill2(w, w); else Objs.fill2(w, o.w); }   // F3: the receiver is o
}
final class Val {
    final int v;
    Val(int v) { this.v = v; }
}
final class VP {
    int n;
    Val a = new Val(1);
    Val b = new Val(2);
    void share() { b = a; }                                     // a value object shared: nothing
}
final class Outer {
    int n;
    Box box = new Box();
}
final class Hold {
    int[] w;
    Hold(int[] a) { this.w = a; }                               // the constructed object keeps the argument: [1, 3]
    Hold(int[] a, int k) { this.w = a.clone(); }                // a copy: nothing
    Hold(int[] a, int[] b) { this.w = new int[] {a[0] + b[0]}; }   // the witness passes one array twice: the entry's, nothing
    Hold(Box a, Box b, boolean k) { a.w = new int[] {1}; if (k) Objs.fill2(a.w, a.w); else Objs.fill2(a.w, b.w); this.w = new int[1]; }   // F3 in a constructor
}
final class Two {
    int[] a, b, c;
    Two() { a = new int[1]; b = new int[1]; c = new int[1]; }
    void rot() { int[] t = a; a = b; b = t; }                   // the witness aliased a and c: relabelled only, nothing
    void dup() { b = a; }                                       // a sharing of its own: [1]
}
final class Fields {
    int[] w = {3};
    int[] v = {4};
    void both(int k) { if (k == 0) Objs.fill2(w, w); else Objs.fill2(w, v); }   // F1: the witness aliased v to w, then took the innocent path
}
final class Pair {
    Box p, q;
    Pair() { p = new Box(); q = new Box(); }
    void flip() { Box t = p; p = q; q = t; }                    // the witness aliased p and q: nothing
    void share() { q = p; }                                     // an owned object shared: [1]
}
final class ObjsDriver {
    static void run() {
        Objs.self(new Box());
        Objs.interior(new Box());
        Objs.interiorScalar(new Box());
        Objs.values(new Val(3));
        Objs.valueField(new VP());
        Objs.deep(new Outer());
        Objs.deepOuter(new Outer());
        Objs.deepRebind(new Outer());
        Objs.distinct(new Box(), new Box());
        Box x = new Box();
        Objs.either(x, x, 1);
        new Box().twice();
        new Box().viaReceiver();
        new Box().keep(new int[] {5});
        new Box().leak();
        new VP().share();
        new Hold(new int[] {1});
        new Hold(new int[] {1}, 0);
        int[] s = {1};
        new Hold(s, s);
        Two t = new Two();
        t.c = t.a;
        t.rot();
        new Two().dup();
        Pair p = new Pair();
        p.q = p.p;
        p.flip();
        new Pair().share();
        Fields f = new Fields();
        f.v = f.w;
        f.both(1);
        Box y = new Box();
        Objs.freshBox(y, y, 1);
        Outer o = new Outer();
        Objs.freshOuter(o, o, 1);
        Objs.freshBoxGuilty(new Box(), new Box(), 0);
        Box v1 = new Box(), v2 = new Box();
        v2.w = v1.w;
        Objs.viaBoxes(v1, v2, 1);
        Box z = new Box();
        z.freshMine(z, 1);
        Box h = new Box();
        new Hold(h, h, false);
    }
}
