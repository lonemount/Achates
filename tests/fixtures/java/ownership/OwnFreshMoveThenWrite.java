// achates-fixture
// source: ownership-rule
// feature: OwnFreshMoveThenWrite
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:access-paths
// method: resetWrite
// method: setThenWrite
// method: makeThenWrite
// bound: n in -3..40

package ownership;

// After the move the local follows the slot: `t = new int[4]; this.w = t; t[0] = 1;` writes through `t`, which is now the path
// `this.w` (the field form of `OwnFreshMoveRowThenWrite`; docs/ownership.md section 2, "the move", section 11 example 11:
// `resetWrite`, `makeThenWrite`). The write is a scalar store at `(P(0), .w, [0])`; no path is ended.
public final class OwnFreshMoveThenWrite {
    int[] w;

    OwnFreshMoveThenWrite() { this.w = new int[4]; }

    void resetWrite() {
        int[] t = new int[4];
        this.w = t;
        t[0] = 1;
    }

    static void setThenWrite(Box b, int v) {
        int[] t = new int[4];
        b.w = t;
        t[1] = v;
    }

    static void makeThenWrite(Cell c, int n) {
        Box t = new Box(n, n);
        c.b = t;
        t.x = 9;
    }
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
