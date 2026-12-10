// achates-fixture
// source: promoted:review-M4-R2
// feature: ShareStores
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: ShareStoresDriver#run
// covers: rule:params-borrowed, rule:fresh-allocations
// method: twoFields(Lreview/SBox;Lreview/SBox;)V
// method: twoRows([[I)V
// method: twoObjs(Lreview/SCell;Lreview/SCell;)V
// method: localAndRow([[I)V
// method: rowAndField(Lreview/SCell;)V
// method: nested(Lreview/SCell;)V
// method: dupStore(Lreview/SCell;)V
// method: storeParamLeaf(Lreview/SFrame;Lreview/SCtr;)V
// method: fieldOfLeaf(Lreview/SCtr;Lreview/SCtr;)V
// method: SBox#<init>([I)V
// method: ShareStores$In#<init>(Lreview/ShareStores;)V
package review;

// Reviewer fixtures (M4-R2, the whole checker): stores that javac and ECJ write as one expression, where the value sits on the
// operand stack between two stores (`a.w = b.w = new int[2]`, `m[0] = m[1] = new int[2]`, `int[] t = m[0] = new int[2]`), a
// row stored into a field and a field into a row, a parameter of a leaf class into a field, and the constructor that javac writes
// for an inner class (`this.this$0 = outer` before `super()`, L32). Each makes two places of one object: the lifter's stack
// variable is rebound to the slot by the first move, so the second store is `ALIAS_STORE` (docs/ownership.md section 5, the move;
// section 6, `params-borrowed` and `fresh-allocations`). The witness shows each sharing to the monitor (check 1 of PLAN section
// 9.2: the graph reachable from the arguments and the result is not a forest).
final class SBox {
    int x;
    int[] w;
    SBox() { this.w = new int[2]; }
    SBox(int[] a) { this.w = a; }
}

final class SCell {
    SBox b;
    int[][] m;
    int k;
    SCell() { this.b = new SBox(); this.m = new int[2][2]; }
}

class SCtr {
    int n;
    int[] w;
    SCtr() { this.w = new int[2]; }
}

final class SFrame {
    SCtr c;
    int k;
    SFrame() { this.c = new SCtr(); }
}

public final class ShareStores {
    int[] w = new int[2];

    final class In {
        int k;
        int first() { return w[0]; }
    }

    static void twoFields(SBox a, SBox b) { a.w = b.w = new int[2]; }
    static void twoRows(int[][] m) { m[0] = m[1] = new int[2]; }
    static void twoObjs(SCell c, SCell d) { c.b = d.b = new SBox(); }
    static void localAndRow(int[][] m) { int[] t = m[0] = new int[2]; t[0] = 1; m[1] = t; }
    static void rowAndField(SCell c) { c.m[0] = c.b.w = new int[2]; }
    static void nested(SCell c) { c.b.w = c.m[0] = new int[2]; }
    static void dupStore(SCell c) { int[] r = new int[2]; c.m[0] = r; c.m[1] = r; }
    static void storeParamLeaf(SFrame f, SCtr c) { f.c = c; }
    static void fieldOfLeaf(SCtr a, SCtr b) { a.w = b.w; }
}

final class ShareStoresDriver {
    static void run() {
        SBox a = new SBox();
        SBox b = new SBox();
        ShareStores.twoFields(a, b);
        b.w[0] = 7;
        if (a.w[0] != 7) { throw new IllegalStateException("twoFields"); }
        int[][] m = new int[2][2];
        ShareStores.twoRows(m);
        m[1][0] = 7;
        if (m[0][0] != 7) { throw new IllegalStateException("twoRows"); }
        SCell c = new SCell();
        SCell d = new SCell();
        ShareStores.twoObjs(c, d);
        d.b.x = 7;
        if (c.b.x != 7) { throw new IllegalStateException("twoObjs"); }
        int[][] n = new int[2][2];
        ShareStores.localAndRow(n);
        n[1][1] = 7;
        if (n[0][1] != 7) { throw new IllegalStateException("localAndRow"); }
        SCell e = new SCell();
        ShareStores.rowAndField(e);
        e.b.w[1] = 7;
        if (e.m[0][1] != 7) { throw new IllegalStateException("rowAndField"); }
        SCell f = new SCell();
        ShareStores.nested(f);
        f.m[0][1] = 7;
        if (f.b.w[1] != 7) { throw new IllegalStateException("nested"); }
        SCell g = new SCell();
        ShareStores.dupStore(g);
        g.m[0][0] = 7;
        if (g.m[1][0] != 7) { throw new IllegalStateException("dupStore"); }
        SFrame h = new SFrame();
        SCtr k = new SCtr();
        ShareStores.storeParamLeaf(h, k);
        k.n = 7;
        if (h.c.n != 7) { throw new IllegalStateException("storeParamLeaf"); }
        SCtr p = new SCtr();
        SCtr q = new SCtr();
        ShareStores.fieldOfLeaf(p, q);
        q.w[0] = 7;
        if (p.w[0] != 7) { throw new IllegalStateException("fieldOfLeaf"); }
        int[] arr = new int[2];
        SBox s = new SBox(arr);
        arr[0] = 7;
        if (s.w[0] != 7) { throw new IllegalStateException("SBox(int[])"); }
        ShareStores o = new ShareStores();
        ShareStores.In in = o.new In();
        o.w[0] = 7;
        if (in.first() != 7) { throw new IllegalStateException("In"); }
    }
}
