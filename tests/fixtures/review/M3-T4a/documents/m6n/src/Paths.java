package review3t4a6n;

// review/M3-T4a check 7 (M6-T4e reviewer step on F1's text; no fixture marker: a helper program, lifted into documents/m6n/Paths.ir.json).
public final class Paths {
    // a helper shared across arms: C.t and D.t, both T, reached from M's arms C and D at the same remaining path (P0, .s, .t)
    static int shared(H h) { S s = h.s; if (s instanceof C c) { T t = c.t; if (t instanceof TA a) { a.n = a.n + 1; return a.n; } } return 0; }
    // a write-back through a node with an index step: its index text evaluated again, then the reconstruction (no read again)
    static void bumpRow(int[] r) { r[0] = r[0] + 1; }
    static int callRow(H h, int i) { S s = h.s; if (s instanceof A a) { int[] r = a.w[i & 1]; bumpRow(r); return r[0]; } return 0; }
    // a row through a node read and written: array steps along the path (aaload, aastore)
    static int putRow(H h, int i) { S s = h.s; if (s instanceof A a) { int[] r = a.w[i & 1]; r[1] = 9; return r[1]; } return 0; }
    // an injection as a tuple component: the result injected, a parameter written; a value node's variant
    static V upWrite(VA a, H h) { h.s = new B(); return a; }
    // a node to an ancestor node at a call argument and a field store's value; the written result projected back
    static int takeV(V v) { return v instanceof VA a ? a.a : 0; }
    static int passVM(VM m) { return takeV(m); }
    static void storeVM(HV h, VM m) { h.v = m; }
    static int setM(M m) { if (m instanceof C c) { c.t = new TB(); return 1; } return 0; }
    static int passC(C c) { return setM(c); }
    // M6-T4e reviewer step after F2's repair: written arguments on node-free paths to a variant (M4's write-back from the last parent, the
    // written result stored as it is or projected back from the parameter's node without a further pair, no read of the old child), and two
    // written arguments in one call, a node path's reconstruction (no read again) then a node-free path's write-back
    static int incA(A a) { a.x = a.x + 1; return a.x; }
    static int setS(S s) { if (s instanceof A a) { a.x = a.x + 1; return 1; } return 0; }
    static int viaField(HA h) { return incA(h.a); }
    static int viaVariantField(HA h) { return setS(h.a); }
    static int viaDeep(HH g) { HA h = g.h; A a = h.a; int r = setS(a); return r + a.x; }
    static int setBoth(S s, A t) { t.x = 2; return setS(s); }
    static int viaBoth(HA h, H k) { return setBoth(k.s, h.a); }
    // M6-T4e round 2: a write-back through a node whose index holds a division ("evaluate its index-expression steps in path order, then emit
    // the reconstruction": a new division step after the call, not the argument read's), with a user callee, a JDK model's written array
    // (Arrays.fill, System.arraycopy's destination) and a constructor that writes its argument (the new object's write-back first)
    static int divRow(H h, int i, int j) { S s = h.s; if (s instanceof A a) { int[] r = a.w[i / j]; bumpRow(r); return r[0]; } return 0; }
    static int fillRow(H h, int i, int j) { S s = h.s; if (s instanceof A a) { int[] r = a.w[i % j]; java.util.Arrays.fill(r, 4); return r[0]; } return 0; }
    static int copyRow(H h, int[] src, int i) { S s = h.s; if (s instanceof A a) { int[] r = a.w[i & 1]; System.arraycopy(src, 0, r, 0, 1); return r[0]; } return 0; }
    static int ctorNode(H h) { S s = h.s; if (s instanceof A a) { K k = new K(a); return k.k + a.x; } return 0; }
}

final class K { int k; K(A a) { a.x = a.x + 1; k = a.x; } }

abstract sealed class S permits A, B, M { }
final class A extends S { int x; int[][] w; A() { w = new int[2][2]; } }
final class B extends S { long x; }
abstract sealed class M extends S permits C, D { }
final class C extends M { T t; C() { t = new TB(); } }
final class D extends M { T t; D() { t = new TB(); } }
abstract sealed class T permits TA, TB { }
final class TA extends T { int n; }
final class TB extends T { }
final class H { S s; H() { s = new B(); } }
abstract sealed class V permits VA, VM { }
final class VA extends V { final int a; VA() { this(0); } VA(int a) { this.a = a; } }
abstract sealed class VM extends V permits VC, VD { }
final class VC extends VM { final int c; VC() { this(0); } VC(int c) { this.c = c; } }
final class VD extends VM { }
final class HV { V v; HV() { v = new VD(); } }
final class HA { A a; HA() { a = new A(); } }
final class HH { HA h; HH() { h = new HA(); } }
