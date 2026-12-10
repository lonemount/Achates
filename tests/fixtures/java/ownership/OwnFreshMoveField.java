// achates-fixture
// source: ownership-rule
// feature: OwnFreshMoveField
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations
// method: reset
// bound: n in -3..40
// method: setNew
// bound: n in -3..40
// method: makeStore
// bound: n in -3..40
// method: make
// bound: n in -3..40

package ownership;

// A fresh array or object moved into a field once: `this.w = new int[n]` puts the new array into the object (the field form of
// `OwnFreshMoveIntoRow`; docs/ownership.md section 6 `fresh-allocations`, section 11 example 11). `makeStore` moves a fresh `Box`
// into a field of an owned class, and `make` returns one. The constructor `Box(int, int)` assigns both fields, so it is accepted
// and the call is judged against its summary. A negative `n` is a NegativeArraySizeException on both sides.
public final class OwnFreshMoveField {
    int[] w;

    OwnFreshMoveField() { this.w = new int[4]; }

    void reset(int n) { this.w = new int[n]; }
    static void setNew(Box b, int n) { b.w = new int[n]; }
    static void makeStore(Cell c, int n) { c.b = new Box(n, n); }
    static Box make(int n) { return new Box(n, n); }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
    Box(int x, int n) {
        this.x = x;
        this.w = new int[n];
    }
}

final class Cell {
    Box b;
    Cell() { this.b = new Box(); }
}
