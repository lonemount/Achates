// achates-fixture
// source: promoted:review-M4-R2
// feature: Rejects
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// evidence: none
// method: argAssign2(Lreview/JBox;)V
// reason: AMBIGUOUS_PATH
// method: condStore2(Lreview/JBox;Z)V
// reason: AMBIGUOUS_PATH
// method: staleAfterCall(Lreview/JBox;)I
// reason: AMBIGUOUS_PATH
// method: loopKill(Lreview/JCell;I)I
// reason: AMBIGUOUS_PATH
// method: loopMoveTwice(Lreview/JCell;I)V
// reason: AMBIGUOUS_PATH
// method: loopVal(Lreview/JHold;I)Lreview/JPt;
// reason: AMBIGUOUS_PATH
// method: retLoop([[II)[I
// reason: AMBIGUOUS_PATH
// method: retLoopNull(Lreview/JCell;I)Lreview/JBox;
// reason: AMBIGUOUS_PATH, NULL_ELEMENTS
// method: rowsViaCall(Lreview/JCell;I)I
// reason: AMBIGUOUS_PATH
// method: idxField(Lreview/JCell;I)V
// reason: AMBIGUOUS_PATH
// method: lenIdx(Lreview/JCell;)V
// reason: AMBIGUOUS_PATH
// method: viaLocal(Lreview/JCell;)V
// reason: AMBIGUOUS_PATH
// method: JPt#<init>(ILreview/JHold;J)V
// reason: NULLABLE_FIELD
// method: JPt#<init>(ILreview/JHold;B)V
// reason: NULLABLE_FIELD
// method: JPt#<init>(IS)V
// reason: NULLABLE_FIELD
// method: JRec#<init>(II)V
// reason: NULLABLE_FIELD
// method: JRec#<init>(I)V
// reason: UNKNOWN_EXTERNAL
// method: viaDefault(Lreview/JSq;)I
// reason: UNKNOWN_EXTERNAL
// method: viaIface(Lreview/JSq;)I
// reason: UNRESOLVED_DISPATCH
// method: tickAnon(Lreview/JOpen;)I
// reason: UNRESOLVED_DISPATCH
// method: mkAnon(I)I
// reason: UNSUPPORTED_TYPE
// method: useNested(Lreview/JExt;)I
// reason: UNSUPPORTED_TYPE
// method: useAbs(Lreview/JAbsBase;)I
// reason: UNSUPPORTED_TYPE
// method: builder(I)Lreview/JBox;
// reason: UNKNOWN_EXTERNAL
package review;

// Reviewer fixtures (M4-R2): the cautious rejects of the shapes that javac and ECJ write, each with the code that
// docs/ownership.md gives it. A read of a field after a store to the same field in one expression (`copy(b.w, b.w = …)`: the
// JVM reads the old array first, the checker ends the path at the move, AMBIGUOUS_PATH); a conditional expression whose arms
// are a move and a fresh array; a local that a call's write ends; a row read before a loop whose body replaces rows (`[*]`
// covers it); a fresh array moved in every pass; a value class's local joined with a fresh one; a loop that returns the array
// of the last pass or the first (two paths); the index of a path that is a field read and then changed; `alen` of a field in an
// index; a path through a copy of the base local, ended by a store through the original. The receiver of a value class that
// leaves before its fields are written (through a holder, a copy of `this`, a call on `this`), and the compact constructor of a
// record that javac lets refer to `this` before it assigns the fields (NULLABLE_FIELD, rule 5); the record's other constructor
// is UNKNOWN_EXTERNAL for it. A default method reached through a leaf class (the interface's `this` is open: UNKNOWN_EXTERNAL),
// an interface with two implementations (UNRESOLVED_DISPATCH), a class that an anonymous class extends (the anonymous class is
// a record of the document, kind `class`: the call has two selections), the anonymous class itself, a class that a nested
// class of another class extends, and an abstract class that nothing extends (UNSUPPORTED_TYPE). A builder's caller, for its
// callee's ALIAS_RETURN (UNKNOWN_EXTERNAL).
final class JBox {
    int x;
    int[] w;
    JBox() { this.w = new int[2]; }
    void grow() { this.w = new int[4]; }
    JBox setX(int v) { this.x = v; return this; }
}

final class JCell {
    JBox b;
    int[][] m;
    int k;
    JCell() { this.b = new JBox(); this.m = new int[2][2]; }
    void swapRow() { this.m[0] = new int[2]; }
}

final class JPt {
    final int x;
    final int y;
    JPt(int x) { this.x = x; this.y = 1; }
    JPt(int x, JHold h, long z) { JWrap w = new JWrap(); w.pt = this; w.n = 1; h.w = w; this.x = x; this.y = 1; }
    JPt(int x, JHold h, byte z) { JPt q = this; h.w.pt = q; this.x = x; this.y = 1; }
    JPt(int x, short z) { int k = this.peek(); this.x = x + k; this.y = 1; }
    int peek() { return x; }
}

final class JWrap { JPt pt; int n; JWrap() { this.pt = new JPt(0); } }
final class JHold { JWrap w; int n; JHold() { this.w = new JWrap(); } }

record JRec(int a, int b) {
    JRec { JG.reg(this); }
    JRec(int a) { this(a, a); }
}

final class JG { static void reg(JRec r) { } }

interface JShape { int area(); default int twice() { return 2 * area(); } }
class JSq implements JShape { int s; JSq() { } public int area() { return s * s; } }
final class JFq implements JShape { int s; JFq() { } public int area() { return s; } }
class JOpen { int n; int next() { n = n + 1; return n; } }
class JExt { int n; }
final class JOther { static class Sub extends JExt { } }
abstract class JAbsBase { int v; }

public final class Rejects {
    static void copy(int[] a, int[] c) { a[0] = c[1] + 1; }
    static void newRow(JCell c, int i) { c.m[i] = new int[2]; }

    static void argAssign2(JBox b) { copy(b.w, b.w = new int[2]); }
    static void condStore2(JBox b, boolean f) { int[] t = f ? (b.w = new int[2]) : new int[3]; t[0] = 1; }
    static int staleAfterCall(JBox b) { int[] t = b.w; b.grow(); t[0] = 1; return t[0]; }
    static int loopKill(JCell c, int n) { int[] t = c.m[1]; int s = 0; for (int i = 0; i < n; i++) { s += t[0]; c.swapRow(); } return s; }
    static void loopMoveTwice(JCell c, int n) { int[] r = new int[2]; for (int i = 0; i < n; i++) { c.m[i % 2] = r; } }
    static JPt loopVal(JHold h, int n) { JPt q = h.w.pt; for (int i = 0; i < n; i++) { q = new JPt(q.x + 1); h.w.pt = q; } return q; }
    static int[] retLoop(int[][] m, int n) { int[] t = new int[1]; int[] u = t; for (int i = 0; i < n; i++) { t = new int[2]; } m[0] = u; return t; }
    static JBox retLoopNull(JCell c, int n) { JBox t = null; for (int i = 0; i < n; i++) { t = new JBox(); if (i == 0) { c.b = t; } } return t; }
    static int rowsViaCall(JCell c, int i) { int[] t = c.m[i]; newRow(c, i); return t[0]; }
    static void idxField(JCell c, int i) { int[] t = c.m[i]; i++; t[0] = 1; }
    static void lenIdx(JCell c) { int[] t = c.m[c.b.w.length & 1]; t[0] = 1; }
    static void viaLocal(JCell c) { JCell d = c; int[][] t = d.m; c.m = new int[2][2]; t[0][0] = 1; }
    static int viaDefault(JSq q) { return q.twice(); }
    static int viaIface(JSq q) { JShape s = q; return s.area(); }
    static int tickAnon(JOpen o) { return o.next(); }
    static int mkAnon(int q) { JOpen o = new JOpen() { int next() { return 99; } }; return o.n + q; }
    static int useNested(JExt e) { return e.n; }
    static int useAbs(JAbsBase a) { return a.v; }
    static JBox builder(int v) { return new JBox().setX(v); }
}
