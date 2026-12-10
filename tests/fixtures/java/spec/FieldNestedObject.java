// achates-fixture
// source: jvm-spec
// feature: FieldNestedObject
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: readNested
// method: writeNested
// method: bump
// method: replaceInner
// method: moveThenWrite
// method: build
// method: sumBoth
// method: Outer#<init>()V
// method: Outer#<init>(I)V
// method: Outer#depth()I

package spec;

// A final class with a field of another final class. The path of a read or a write goes through the field
// (`o.inner.x`: docs/ownership.md section 4); `replaceInner` moves a fresh object into the field (a move, section 5),
// and `moveThenWrite` writes through the local after the move, which now names the field. `build` returns a fresh `Outer`
// whose inner object it has written. The constructors assign the field before they return (`field-nonnull`).
public final class FieldNestedObject {
    static int readNested(Outer o) { return o.inner.x; }
    static void writeNested(Outer o, int v) { o.inner.x = v; }
    static void bump(Outer o) { o.inner.x += 1; o.k++; }
    static void replaceInner(Outer o, int v) { Inner t = new Inner(); t.x = v; o.inner = t; }
    static void moveThenWrite(Outer o, int v) { Inner t = new Inner(); o.inner = t; t.x = v; }
    static Outer build(int v) { Outer o = new Outer(); o.inner.x = v; o.k = v + 1; return o; }
    static int sumBoth(Outer a, Outer b) { return a.inner.x + b.inner.x + a.k + b.k; }
}

final class Inner {
    int x;
}

final class Outer {
    Inner inner;
    int k;
    Outer() { this.inner = new Inner(); }
    Outer(int v) { this.inner = new Inner(); this.inner.x = v; this.k = v; }
    int depth() { return this.inner.x + this.k; }
}
