// achates-fixture
// source: jvm-spec
// feature: StaticNestedClass
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: viaNested
// method: make
// method: bump
// method: viaDeep
// method: StaticNestedClass$Cell#<init>(I)V
// method: StaticNestedClass$Cell#get()I
// method: StaticNestedClass$Mid$Leaf#<init>(I)V
// method: StaticNestedClass$Mid$Leaf#get()I

package spec;

// A `static` nested final class is a class of its own whose name has a `$`: `spec.StaticNestedClass$Cell`, and a nested
// class of a nested class, `spec.StaticNestedClass$Mid$Leaf` (docs/ir-spec.md 2.2 for the spelling of the id). It has no
// reference to the enclosing object (a static nested class has no `this$0` field), and every class here is final.
public final class StaticNestedClass {
    static final class Cell {
        int v;
        Cell(int v) { this.v = v; }
        int get() { return this.v; }
        static Cell gen(int seed) { return new Cell(seed + 2); }
    }
    static final class Mid {
        static final class Leaf {
            int v;
            Leaf(int v) { this.v = v; }
            int get() { return this.v; }
            static Leaf gen(int seed) { return new Leaf(seed - 2); }
        }
    }
    static int viaNested(int v) { Cell c = new Cell(v); c.v += 1; return c.v; }
    static Cell make(int v) { return new Cell(v); }
    static void bump(Cell c) { c.v++; }
    static int viaDeep(int v) { Mid.Leaf l = new Mid.Leaf(v); return l.get() * 2; }
}
