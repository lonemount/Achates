// achates-fixture
// source: ownership-rule
// feature: OwnMoveTwice
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnMoveTwiceDriver#run
// covers: rule:fresh-allocations
// method: twice
// method: twiceThis
// method: makeTwice

package ownership;

// A fresh array or object moved a second time: after `a.w = t` the local `t` names the slot `a.w`, so `b.w = t` stores a path that is
// rooted at a parameter and shares one array between two objects (the field form of `OwnMoveRowTwice`; docs/ownership.md section 11
// example 11: `moveTwice`, `makeTwice`). `twiceThis` is the form through `this`, `makeTwice` moves a fresh object twice.
public final class OwnMoveTwice {
    int[] w;

    OwnMoveTwice() { this.w = new int[4]; }

    static void twice(Box a, Box b) {
        int[] t = new int[4];
        a.w = t;
        b.w = t;
    }

    void twiceThis(Box o) {
        int[] t = new int[4];
        this.w = t;
        o.w = t;
    }

    static void makeTwice(Cell c, Cell d, int n) {
        Box t = new Box(n, n);
        c.b = t;
        d.b = t;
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

final class OwnMoveTwiceDriver {
    static void run() {
        Box a = new Box();
        Box b = new Box();
        OwnMoveTwice.twice(a, b);
        a.w[0] = 7;
        if (b.w[0] != 7) { throw new IllegalStateException("not shared"); }
        OwnMoveTwice o = new OwnMoveTwice();
        Box p = new Box();
        o.twiceThis(p);
        o.w[1] = 5;
        if (p.w[1] != 5) { throw new IllegalStateException("not shared"); }
        Cell c = new Cell();
        Cell d = new Cell();
        OwnMoveTwice.makeTwice(c, d, 3);
        c.b.x = 9;
        if (d.b.x != 9) { throw new IllegalStateException("not shared"); }
    }
}
