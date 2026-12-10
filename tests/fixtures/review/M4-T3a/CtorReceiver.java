// achates-fixture
// source: promoted:review-M4-T3a
// feature: CtorReceiver
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:params-borrowed, rule:field-nonnull
// method: useAfter(I)I
// bound: n in 0..4
// method: moveAfter(Lreview/Cell;I)V
// bound: n in 0..4
// method: chainThenWrite(I)I
// bound: n in 0..4
// method: Box#<init>(II)V
// bound: n in 0..4
// method: Box#<init>(I)V
// bound: n in 0..4
// method: Box#<init>(Lreview/Cell;I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: CtorReceiverDriver#run
// method: leakStore(Lreview/Cell;I)V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.Box#<init>(Lreview/Cell;I)V
// evidence: none
package review;

// Reviewer fixture (M4-T3a, round 1; questions 1 and 5 of the request). Section 5.1, rule 5, says of a constructor's call
// that "it writes the whole receiver, and the call is judged as any call", and in the same breath that "the receiver stays
// bound to (A(s))". Read as a write of the bare path `(A(s))`, the covering test of section 4 (a path with no step covers
// every path of its root) would end the binding of the `new`'s local at its constructor's call, and `t.x = 1` after
// `new Box(n, n)` would be AMBIGUOUS_PATH. The examples of section 11 (11 `makeThenWrite`, 19 `wrapUse`) and the prototype
// read it the other way: the call's writes are the shapes of the constructor's summary (`this.x`, `this.w`), which cover
// no path that exists before the object is built, and the local keeps `(A(s))`. These accepts pin that reading: a write
// and a read through the local after the constructor (`useAfter`), a move after it (`moveAfter`), a `this(…)` chain
// followed by a write through `this` (`Box(int)`, `chainThenWrite`). `Box(Cell, int)` stores its receiver into a field of
// a parameter before the return: "a constructor's receiver is a parameter of the analysis like another" (section 6,
// `params-borrowed`), so the store is ALIAS_STORE (the built object is reachable from the argument `c` after the call:
// the witness builds a Cell, runs the constructor and reads the object back through `c.b`); `leakStore` calls it.
public class CtorReceiver {
    static int useAfter(int n) { Box t = new Box(n, n); t.x = 1; return t.w.length + t.x; }   // ACCEPT: t stays bound to A(s) after the constructor
    static void moveAfter(Cell c, int n) { Box t = new Box(n, n); c.b = t; t.x = 2; }        // ACCEPT, writes c: the move, then a write through the slot
    static int chainThenWrite(int n) { Box t = new Box(n); return t.x; }                     // ACCEPT: 2
    static void leakStore(Cell c, int n) { new Box(c, n); }                                  // REJECT: its callee is rejected
}

final class Box {
    int x;
    int[] w;
    Box(int x, int n) { this.x = x; this.w = new int[n]; }        // ACCEPT: returns fresh
    Box(int n) { this(n, n); this.x = 2; }                          // ACCEPT: DA is every field after this(…); a write through this follows
    Box(Cell c, int n) { c.b = this; this.w = new int[n]; }        // REJECT ALIAS_STORE: the receiver, a parameter of the analysis, stored into a field
    Box() { this.w = new int[1]; }                                  // the default builder of docs/fixture-format.md 9.1; not judged
}

final class Cell {
    Box b;
    int k;
    Cell() { this.b = new Box(0, 1); }                              // not judged
}

final class CtorReceiverDriver {
    static void run() {
        Cell c = new Cell();
        Box b = new Box(c, 2);         // after the activation c.b is the built object: the result shares with an argument
        c.b.w[0] = 5;
        if (b.w[0] != 5) throw new IllegalStateException();
    }
}
