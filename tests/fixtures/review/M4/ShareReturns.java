// achates-fixture
// source: promoted:review-M4-R2
// feature: ShareReturns
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: ShareReturnsDriver#run
// covers: rule:params-borrowed, rule:fresh-allocations
// method: tempThenRet(Lreview/RBox;)[I
// method: retAssign(Lreview/RBox;I)[I
// method: retAssignObj(Lreview/RCell;)Lreview/RBox;
// method: condStore(Lreview/RBox;Z)[I
// method: moveThenPart(Lreview/RCell;)Lreview/RBox;
// method: freshRowsMoved(Lreview/RCell;)[[I
// reason: ALIAS_STORE
// method: RBox#self()Lreview/RBox;
// method: RBox#setX(I)Lreview/RBox;
// method: RCtr#getW()[I
// method: leafField(Lreview/RFrame;)Lreview/RCtr;
package review;

// Reviewer fixtures (M4-R2): returns of a reference that a store has just placed in a parameter's tree. javac and ECJ write
// `return b.w = new int[n]` with the new array on the stack across the `putfield` (`dup_x1`), `int[] t; b.w = t = new int[2]`
// with a `dup` before the `astore`, and a conditional expression whose one arm stores and whose other reads the same field (one path at the join); a part of a fresh object after the object
// moved; a fresh array of arrays returned after one of its rows moved into a parameter (the store of the row is the reason,
// ALIAS_STORE: a part of a fresh root; the return of the whole array is fine, and the witness sees the row twice); `return this` (a builder) and a getter of
// a leaf class's array field. Each is `ALIAS_RETURN` (docs/ownership.md section 5, `return load x`: the move rebound the local
// to the slot, so the returned path is rooted at a parameter). The witness shows each sharing to the monitor (checks 3 and 1 of
// PLAN section 9.2: the result is reachable from an argument).
final class RBox {
    int x;
    int[] w;
    RBox() { this.w = new int[2]; }
    RBox self() { return this; }
    RBox setX(int v) { this.x = v; return this; }
}

final class RCell {
    RBox b;
    int k;
    RCell() { this.b = new RBox(); }
}

class RCtr {
    int n;
    int[] w;
    RCtr() { this.w = new int[2]; }
    int[] getW() { return this.w; }
}

final class RFrame {
    RCtr c;
    RFrame() { this.c = new RCtr(); }
}

public final class ShareReturns {
    static int[] tempThenRet(RBox b) { int[] t; b.w = t = new int[2]; t[0] = 1; return t; }
    static int[] retAssign(RBox b, int n) { return b.w = new int[n]; }
    static RBox retAssignObj(RCell c) { RBox b = new RBox(); return c.b = b; }
    static int[] condStore(RBox b, boolean f) { int[] t = f ? (b.w = new int[2]) : b.w; return t; }
    static RBox moveThenPart(RCell c) { RBox t = new RBox(); c.b = t; return c.b; }
    static int[][] freshRowsMoved(RCell c) { int[][] g = new int[2][2]; c.b.w = g[1]; return g; }
    static RCtr leafField(RFrame f) { return f.c; }
}

final class ShareReturnsDriver {
    static void run() {
        RBox a = new RBox();
        int[] r1 = ShareReturns.tempThenRet(a);
        r1[1] = 7;
        if (a.w[1] != 7) { throw new IllegalStateException("tempThenRet"); }
        RBox b = new RBox();
        int[] r2 = ShareReturns.retAssign(b, 3);
        r2[1] = 7;
        if (b.w[1] != 7) { throw new IllegalStateException("retAssign"); }
        RCell c = new RCell();
        RBox r3 = ShareReturns.retAssignObj(c);
        r3.x = 7;
        if (c.b.x != 7) { throw new IllegalStateException("retAssignObj"); }
        RBox d = new RBox();
        int[] r4 = ShareReturns.condStore(d, true);
        r4[1] = 7;
        if (d.w[1] != 7) { throw new IllegalStateException("condStore"); }
        RCell e = new RCell();
        RBox r5 = ShareReturns.moveThenPart(e);
        r5.x = 7;
        if (e.b.x != 7) { throw new IllegalStateException("moveThenPart"); }
        RCell f = new RCell();
        int[][] r6 = ShareReturns.freshRowsMoved(f);
        r6[1][0] = 7;
        if (f.b.w[0] != 7) { throw new IllegalStateException("freshRowsMoved"); }
        RBox g = new RBox();
        RBox r7 = g.self();
        r7.x = 7;
        if (g.x != 7) { throw new IllegalStateException("self"); }
        RBox h = new RBox();
        RBox r8 = h.setX(3);
        r8.x = 7;
        if (h.x != 7) { throw new IllegalStateException("setX"); }
        RCtr k = new RCtr();
        int[] r9 = k.getW();
        r9[0] = 7;
        if (k.w[0] != 7) { throw new IllegalStateException("getW"); }
        RFrame m = new RFrame();
        RCtr r10 = ShareReturns.leafField(m);
        r10.n = 7;
        if (m.c.n != 7) { throw new IllegalStateException("leafField"); }
    }
}
