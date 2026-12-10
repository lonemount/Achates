// achates-fixture
// source: promoted:review-M4-R2
// feature: Accepts
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: incIdx(Lreview/VCell;I)V
// method: partOfFresh()Lreview/VBox;
// method: freshRowKept(Lreview/VCell;)[I
// method: selfFillOnly(Lreview/VBox;)V
// method: selfRead(Lreview/VBox;)I
// method: rowsDiffer(Lreview/VCell;)V
// method: bothTrees(Lreview/VCell;)V
// method: keepAfterCall(Lreview/VBox;)I
// method: loopMove(Lreview/VCell;I)V
// bound: n in 0..6
// method: loopKeep(Lreview/VCell;I)I
// bound: n in 0..6
// method: loopCopy(Lreview/VHold;Lreview/VPt;I)V
// bound: n in 0..6
// method: rowsViaCall(Lreview/VCell;I)I
// method: chainCtor(I)I
// bound: n in 0..8
// method: deepWrite(Lreview/VOuter;I)I
// method: deepCall(Lreview/VOuter;I)V
// method: twoLevels(Lreview/VOuter;Lreview/VOuter;)V
// method: freshDeep(Lreview/VOuter;)V
// method: afterMove(Lreview/VOuter;)I
// method: throwAfterMove(Lreview/VOuter;I)I
// method: leafViaIface(Lreview/VSq;)I
// method: leafFinalMethods(Lreview/VLeaf;)I
// method: leafCopyCtor(Lreview/VLeaf;)I
// method: leafStatics(I)I
// method: valueTwice(Lreview/VWrap;Lreview/VWrap;Lreview/VPt;)Lreview/VPt;
// method: recordLeaksAfter(Lreview/VHoldR;)I
// method: interiorWriteX(Lreview/VBox;)V
// method: VBox#<init>(IZ)V
// bound: n in 0..8
// method: VBox#<init>(IB)V
// bound: n in 0..8
// method: VPt#<init>(ILreview/VWrap;J)V
// method: VRec#<init>(ILreview/VHoldR;)V
// method: VCtr#next()I
// method: VLeaf#<init>(Lreview/VLeaf;)V
package review;

// Reviewer fixtures (M4-R2): the accepts beside the rejects of ShareStores, ShareReturns, ShareArgs and Rejects, each a shape
// at which a less careful reading of docs/ownership.md would fear sharing, and where the text accepts and the model must equal
// the JVM: an index local incremented after the index is read, a part of a fresh object returned while the rest is dropped, a
// fresh row of a fresh array returned, the receiver and its own array passed to a callee that writes the array only (rule 3a) or
// reads only, two rows with different constant indices, two trees of one object, a row kept across a call that writes scalars
// only, a fresh array moved in each pass of a loop, a row that a loop's writes never cover, a value copied in a loop, a chain of
// constructors with a helper that writes the receiver after every field is assigned, a method called on `this` once the fields
// are assigned, writes and calls three levels down, a fresh object moved and then written through the local, a throw after a
// move, a leaf class through an interface-typed local (the lifter keeps the class) and with final and private methods, a copy
// constructor of a leaf class, a leaf class's static factory, a value shared by two holders and returned, a record whose other
// constructor delegates and lets `this` out after, and example 15's `interiorWriteX`.
final class VBox {
    int x;
    int[] w;
    VBox() { this.w = new int[2]; }
    VBox(int n) { this.w = new int[n]; this.x = n; }
    VBox(int n, boolean f) { this(n); helper(this); this.x = this.x + 1; }
    VBox(int n, byte f) { this.w = new int[n]; this.x = this.first(); }
    int first() { return this.w.length; }
    static void helper(VBox b) { b.x = 7; b.w = new int[1]; }
    void fillOnly(int[] a) { a[0] = 2; }
    int readN(int[] a) { return a[0] + this.x; }
    void bump() { this.x = this.x + 1; }
    void writeX(int[] a) { this.x = 1; int v = a[0]; this.x = this.x + v; }
}

final class VCell {
    VBox b;
    int[][] m;
    int k;
    VCell() { this.b = new VBox(); this.m = new int[2][2]; }
    void swapRow() { this.m[0] = new int[2]; }
}

final class VPt {
    final int x;
    final int y;
    VPt() { this.x = 0; this.y = 0; }
    VPt(int x, VWrap w, long z) { this.x = x; this.y = 1; w.pt = this; }
    static VPt gen(int seed) { return new VPt(seed, VPt.class.getName(), seed); }
    private VPt(int x, String tag, int seed) { this.x = x; this.y = seed * 3; }
}

final class VWrap { VPt pt; int n; VWrap() { this.pt = new VPt(); } static VWrap gen(int seed) { VWrap w = new VWrap(); w.pt = VPt.gen(seed + 1); w.n = seed; return w; } }
final class VHold { VPt p; int n; VHold() { this.p = new VPt(); } static VHold gen(int seed) { VHold h = new VHold(); h.p = VPt.gen(seed + 2); h.n = seed; return h; } }

class VCtr {
    int n;
    int[] w;
    VCtr() { this.w = new int[2]; }
    int next() { n = n + 1; return n; }
    void setW(int i, int v) { w[i] = v; }
}

final class VFrame { VCtr c; int k; VFrame() { this.c = new VCtr(); } }
final class VOuter { VFrame f; int z; VOuter() { this.f = new VFrame(); } }

interface VShape { int area(); }
class VSq implements VShape { int s; VSq() { } public int area() { return s * s; } }
class VLeaf {
    int n;
    int[] w;
    VLeaf() { this.w = new int[1]; }
    VLeaf(VLeaf o) { this.n = o.n; this.w = new int[o.w.length]; }
    final int fin() { return n; }
    private int priv() { return n + 1; }
    int viaPriv() { return priv(); }
    static VLeaf make() { return new VLeaf(); }
    static int sum(VLeaf a, VLeaf b) { return a.n + b.n; }
}

record VRec(int a) {
    VRec() { this(0); }
    VRec(int a, VHoldR h) { this(a); h.r = this; }
    static VRec gen(int seed) { return new VRec(seed * 5); }
}
final class VHoldR { VRec r; VHoldR() { this.r = new VRec(); } static VHoldR gen(int seed) { VHoldR h = new VHoldR(); h.r = VRec.gen(seed + 1); return h; } }

public final class Accepts {
    static void copy(int[] a, int[] c) { a[0] = c[1] + 1; }
    static void fillRow(VCell c, int i) { c.m[i][0] = 7; }
    static void deepTwo(VOuter o, VOuter p) { o.f.c.n = p.f.c.n + 1; }

    static void incIdx(VCell c, int i) { c.m[i++ & 1] = new int[2]; c.m[i & 1] = new int[3]; }
    static VBox partOfFresh() { VCell g = new VCell(); VBox t = new VBox(); g.b = t; return t; }
    static int[] freshRowKept(VCell c) { int[][] g = new int[2][2]; int[] r = g[0]; c.k = 1; return r; }
    static void selfFillOnly(VBox b) { b.fillOnly(b.w); }
    static int selfRead(VBox b) { return b.readN(b.w); }
    static void rowsDiffer(VCell c) { copy(c.m[0], c.m[1]); }
    static void bothTrees(VCell c) { copy(c.b.w, c.m[0]); }
    static int keepAfterCall(VBox b) { int[] t = b.w; b.fillOnly(b.w); return t[0]; }
    static void loopMove(VCell c, int n) { for (int i = 0; i < n; i++) { int[] r = new int[2]; c.m[i & 1] = r; r[0] = i; } }
    static int loopKeep(VCell c, int n) { int[] t = c.b.w; int s = 0; for (int i = 0; i < n; i++) { c.b.bump(); s += t[0] + c.b.x; } return s; }
    static void loopCopy(VHold h, VPt p, int n) { for (int i = 0; i < n; i++) { h.p = p; h.n = h.p.x + i; } }
    static int rowsViaCall(VCell c, int i) { int[] t = c.m[i & 1]; fillRow(c, i & 1); return t[0]; }
    static int chainCtor(int n) { VBox q = new VBox(n, true); return q.x + q.w.length; }
    static int deepWrite(VOuter o, int v) { o.f.c.n = v; o.f.c.w[0] = v; return o.f.c.next(); }
    static void deepCall(VOuter o, int i) { o.f.c.setW(i & 1, 1); }
    static void twoLevels(VOuter o, VOuter p) { deepTwo(o, p); }
    static void freshDeep(VOuter o) { VFrame f = new VFrame(); VCtr c = new VCtr(); f.c = c; o.f = f; c.n = 5; f.k = 6; }
    static int afterMove(VOuter o) { VFrame f = new VFrame(); o.f = f; VCtr c = f.c; return c.next(); }
    static int throwAfterMove(VOuter o, int n) { VFrame f = new VFrame(); o.f = f; if (n < 0) { throw new IllegalArgumentException(); } return f.k + n; }
    static int leafViaIface(VSq q) { VShape s = q; return s.area(); }
    static int leafFinalMethods(VLeaf c) { return c.fin() + c.viaPriv(); }
    static int leafCopyCtor(VLeaf c) { VLeaf d = new VLeaf(c); return d.n + d.w.length; }
    static int leafStatics(int q) { VLeaf a = VLeaf.make(); VLeaf b = VLeaf.make(); a.n = q; return VLeaf.sum(a, b); }
    static VPt valueTwice(VWrap w, VWrap v, VPt p) { w.pt = p; v.pt = p; return p; }
    static int recordLeaksAfter(VHoldR h) { VRec r = new VRec(2, h); return h.r.a() + r.a(); }
    static void interiorWriteX(VBox b) { b.writeX(b.w); }
}
