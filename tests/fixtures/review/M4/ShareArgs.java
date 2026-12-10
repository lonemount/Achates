// achates-fixture
// source: promoted:review-M4-R2
// feature: ShareArgs
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: ShareArgsDriver#run
// covers: rule:call-sites, rule:summaries
// method: selfFill(Lreview/ABox;)V
// method: argAssign(Lreview/ABox;)V
// method: deep(Lreview/ACell;)V
// method: sameRowVar(Lreview/ACell;II)V
// method: sameTwo(Lreview/AOuter;)V
// method: callW([I)V
// method: pingSelf(Lreview/ANode;)V
// method: freshTwice()V
// method: ctorArgs([I)I
package review;

// Reviewer fixtures (M4-R2): calls whose arguments are one object, or an object and a part of it, where the callee writes what it
// reaches through the other argument (docs/ownership.md section 5.1, rule 3): the receiver and its own array (`b.fill(b.w)`,
// through a field of a field, `c.b.fill(c.b.w)`), an argument stored into the field that the other argument reads in the same
// expression (`copy(b.w = new int[2], b.w)`: javac and ECJ evaluate the store before the second `getfield`, so both arguments are
// the new array), two rows whose indices may be equal, one object two levels down passed twice, a mutual recursion whose writer
// is the other member (`wEv`/`wOd`), an instance method that passes its receiver back to a method of its argument (`ping`/`pong`),
// one fresh array twice, and the constructor of `ABox` called with one array for its two parameters. All `ALIAS_ARGS`. The witness
// shows each to the monitor (check 5 of PLAN section 9.2, at the fixture call inside the activation: an object reachable from two
// arguments whose elements or fields differ at return).
final class ABox {
    int x;
    int[] w;
    ABox() { this.w = new int[2]; }
    ABox(int[] a, int[] b) { this.w = new int[2]; a[0] = b[1] + 1; this.x = b[0]; }
    void fill(int[] a) { this.x = 1; a[0] = 2; }
}

final class ACell {
    ABox b;
    int[][] m;
    int k;
    ACell() { this.b = new ABox(); this.m = new int[2][2]; }
}

final class AFrame {
    ABox b;
    int k;
    AFrame() { this.b = new ABox(); }
}

final class AOuter {
    AFrame f;
    int z;
    AOuter() { this.f = new AFrame(); }
}

final class ANode {
    int v;
    ANode() { }
    void ping(ANode o, int k) { if (k <= 0) return; o.v = this.v + 1; o.pong(this, k - 1); }
    void pong(ANode o, int k) { if (k <= 0) return; this.v = o.v + 2; o.ping(this, k - 1); }
}

public final class ShareArgs {
    static void copy(int[] a, int[] c) { a[0] = c[1] + 1; }
    static void twoLevels(AOuter o, AOuter p) { o.f.b.x = p.f.b.x + 1; }
    static void wEv(int[] a, int[] b, int n) { if (n <= 0) return; wOd(a, b, n - 1); }
    static void wOd(int[] a, int[] b, int n) { if (n <= 0) return; a[0] = b[1] + 1; wEv(b, a, n - 1); }

    static void selfFill(ABox b) { b.fill(b.w); }
    static void argAssign(ABox b) { copy(b.w = new int[2], b.w); }
    static void deep(ACell c) { c.b.fill(c.b.w); }
    static void sameRowVar(ACell c, int i, int j) { copy(c.m[i], c.m[j]); }
    static void sameTwo(AOuter o) { twoLevels(o, o); }
    static void callW(int[] a) { wEv(a, a, 3); }
    static void pingSelf(ANode a) { a.ping(a, 3); }
    static void freshTwice() { int[] t = new int[3]; copy(t, t); }
    static int ctorArgs(int[] a) { ABox b = new ABox(a, a); return b.x; }
}

final class ShareArgsDriver {
    static void run() {
        ShareArgs.selfFill(new ABox());
        ShareArgs.argAssign(new ABox());
        ShareArgs.deep(new ACell());
        ShareArgs.sameRowVar(new ACell(), 1, 1);
        ShareArgs.sameTwo(new AOuter());
        ShareArgs.callW(new int[] {0, 5});
        ShareArgs.pingSelf(new ANode());
        ShareArgs.freshTwice();
        ShareArgs.ctorArgs(new int[] {0, 5});
    }
}
