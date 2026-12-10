// achates-fixture
// source: ownership-rule
// feature: OwnMoveThenReturn
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnMoveThenReturnDriver#run
// covers: rule:fresh-allocations
// method: moveRet
// method: storeRet
// method: makeRet

package ownership;

// A fresh array or object may be returned if it was not moved: `t = new int[4]; this.w = t; return t;` returns the object's own
// array, because the move rebound `t` to the slot (the field form of `OwnMoveRowThenReturn`; docs/ownership.md section 11
// example 11: `moveRet`). `storeRet` is the same over a parameter object, and `makeRet` moves a fresh `Box` into a field of a
// parameter and returns it.
public final class OwnMoveThenReturn {
    int[] w;

    OwnMoveThenReturn() { this.w = new int[4]; }

    int[] moveRet() {
        int[] t = new int[4];
        this.w = t;
        return t;
    }

    static int[] storeRet(Box b) {
        int[] t = new int[4];
        b.w = t;
        return t;
    }

    static Box makeRet(Cell c, int n) {
        Box t = new Box(n, n);
        c.b = t;
        return t;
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

final class OwnMoveThenReturnDriver {
    static void run() {
        OwnMoveThenReturn o = new OwnMoveThenReturn();
        int[] r = o.moveRet();
        r[0] = 7;
        if (o.w[0] != 7) { throw new IllegalStateException("not shared"); }
        Box b = new Box();
        int[] s = OwnMoveThenReturn.storeRet(b);
        s[1] = 5;
        if (b.w[1] != 5) { throw new IllegalStateException("not shared"); }
        Cell c = new Cell();
        Box t = OwnMoveThenReturn.makeRet(c, 3);
        t.x = 9;
        if (c.b.x != 9) { throw new IllegalStateException("not shared"); }
    }
}
