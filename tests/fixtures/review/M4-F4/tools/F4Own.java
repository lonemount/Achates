package review;

// Probes of the M4-F4 review for the nine `own` patches (mutation/patches/own-*.patch): one method for each place where a patch must
// change the checker's verdict or `writes`, and one for each place next to it where the patch must not (docs/ownership.md section 4,
// "Covering"; section 5.1, call sites rules 3 and 4, summaries, strongly connected components). A helper program: no header, no
// marker. tools/Plant4.java runs it through the product's checker and through each patched checker; expected/own.tsv is the table.
public final class F4Own {
    int x;
    int[] w;

    F4Own() { this.w = new int[4]; }

    // ---- callees: each one accepted by itself ----

    /** Writes this.w[*], reads o.w[*] (PLAN §7: x.add(x)). */
    void add(F4Own o, int i) { this.w[i] = this.w[i] + o.w[i]; }

    /** Reads this.w[*] and o.w[*], writes nothing. */
    int dot(F4Own o, int i) { return this.w[i] * o.w[i]; }

    /** An instance method that writes its parameter 1 and reads its parameter 2; the receiver is not reached. */
    void copyAt(int[] a, int[] b, int i) { a[i] = b[i]; }

    /** Writes this.x and a[*]: with this.w as a, the two places differ (3a holds) and both are written (3b). */
    void addInto(int[] a) { this.x = this.x + 1; a[0] = 7; }

    /** Writes this.w[*]. */
    void bump(int i) { this.w[i] = this.w[i] + 1; }

    static void copy(int[] a, int[] b, int i) { a[i] = b[i]; }

    static void writeBoth(F4Own b, int[] a) { b.x = 1; a[0] = 2; }

    static void writeX(F4Own b, int[] a) { b.x = 1; int v = a[0]; }

    static int readBoth(int[] a, int[] b) { return a[0] + b[0]; }

    static int readFirst(int[] a, int[] b) { return a[0]; }

    static void swap(int[] a, int[] b) { int t = a[0]; a[0] = b[0]; b[0] = t; }

    static void setRow(int[][] m) { m[0] = new int[1]; }

    static void setFirst(int[] a) { a[0] = 1; }

    static int sumV(F4Val p, F4Val q) { return p.v + q.v; }

    // ---- rule 3 at a call: 3a, 3b, the receiver, overlap by index variables ----

    /** 3a through the receiver: this.w[*] written, o.w[*] read, one object. */
    void selfAdd(int i) { this.add(this, i); }

    static void argAdd(F4Own x, int i) { x.add(x, i); }

    /** 3a through positions 1 and 2 of an instance callee: a receiver-only fault leaves it rejected. */
    void instCopySame(int[] a, int i) { this.copyAt(a, a, i); }

    /** 3a through positions 0 and 1 of a static callee: a receiver-only fault leaves it rejected. */
    static void copySame(int[] a, int i) { copy(a, a, i); }

    /** 3b alone with the receiver: (P(0)) and (P(0), .w) overlap, both written, the places this.x and this.w[*] differ. */
    void intoSelf() { this.addInto(this.w); }

    /** 3b alone between two static arguments (docs/ownership.md section 11, writeBoth). */
    static void interiorBoth(F4Own b) { writeBoth(b, b.w); }

    /** Neither: b.x written, b.w read. */
    static void interiorOk(F4Own b) { writeX(b, b.w); }

    /** m[i] and m[j] may be one row: 3a and 3b. */
    static void swapVar(int[][] m, int i, int j) { swap(m[i], m[j]); }

    /** One variable twice: the same place. */
    static void swapSameVar(int[][] m, int i) { swap(m[i], m[i]); }

    /** Two constants: two rows. */
    static void swapConst(int[][] m) { swap(m[0], m[1]); }

    static void swapSameConst(int[][] m) { swap(m[0], m[0]); }

    /** A constant and a variable may be one row. */
    static void swapConstVar(int[][] m, int i) { swap(m[0], m[i]); }

    /** An expression and a variable may be one row: the index fault is about two variables only. */
    static void swapExpr(int[][] m, int i, int j) { swap(m[i + 1], m[j]); }

    /** 3a alone with two variables: copy writes a[*] and reads b[*]. */
    static void copyVar(int[][] m, int i, int j) { copy(m[i], m[j], 0); }

    /** Binding invalidation by a call (rule 4) with two index variables: setRow(m[i]) writes m[i][*], which may be r's slot m[j][0]. */
    static void staleVar(int[][][] m, int i, int j) {
        int[] r = m[j][0];
        setRow(m[i]);
        r[0] = 1;
    }

    // ---- rule 3, the reading of W: overlap is fine when the callee only reads ----

    static int selfDot(F4Own x, int i) { return x.dot(x, i); }

    static int readSame(int[] a) { return readBoth(a, a); }

    /** The callee reaches only its first parameter. */
    static int readFirstSame(int[] a) { return readFirst(a, a); }

    static int readDisjoint(int[] a, int[] b) { return readBoth(a, b); }

    static int readRows(int[][] m) { return readBoth(m[0], m[1]); }

    /** A value class is left out of rule 3. */
    static int valueSame(F4Val p) { return sumV(p, p); }

    // ---- rule 4 and summaries ----

    /** Writes only through a call. */
    static void wrapCopy(int[] a, int[] b) { copy(a, b, 0); }

    static void callWrapSame(int[] a) { wrapCopy(a, a); }

    /** setRow replaces m[0], so r's path is ended (docs/ownership.md section 6, access-paths: `t = m[0]; reset(m); t[0] = 1`). */
    static void staleAfterCall(int[][] m) {
        int[] r = m[0];
        setRow(m);
        r[0] = 1;
    }

    static void directWrite(int[] a) { a[0] = 1; }

    /** A static caller writes a parameter only through the receiver of an instance callee. */
    static void bumpVia(F4Own o) { o.bump(0); }

    /** A caller writes a parameter only through position 0 of a static callee. */
    static void staticVia(int[] a) { setFirst(a); }

    /** A caller writes a parameter only through position 1 of an instance callee. */
    void viaParam1(int[] a, int[] b) { this.copyAt(a, b, 0); }

    /** A caller writes this only through the receiver of an instance callee. */
    void selfBump() { this.bump(0); }

    /** bumpVia, then bump: o.w[*] written through two calls. */
    static void bumpTwice(F4Own o) {
        bumpVia(o);
        o.bump(1);
    }

    // ---- strongly connected components (members in the product's order: by the bytes of the id) ----

    /** First member of {evenA, oddB}: writes only through oddB. */
    static void evenA(int[] a, int[] b, int n) {
        if (n <= 0) { return; }
        oddB(a, b, n - 1);
    }

    static void oddB(int[] a, int[] b, int n) {
        if (n <= 0) { return; }
        a[0] = b[0] + 1;
        evenA(a, b, n - 1);
    }

    static void callEvenSame(int[] a) { evenA(a, a, 3); }

    /** First member of {aWrites, zCalls} is the writer: one round already gives zCalls its write. */
    static void aWrites(int[] a, int[] b, int n) {
        if (n <= 0) { return; }
        a[0] = b[0] + 1;
        zCalls(a, b, n - 1);
    }

    static void zCalls(int[] a, int[] b, int n) {
        if (n <= 0) { return; }
        aWrites(a, b, n - 1);
    }

    static void callZSame(int[] a) { zCalls(a, a, 3); }

    /** Self-recursion that swaps its arguments: b is written only through the recursive call, known after the second round. */
    static void perm(int[] a, int[] b, int n) {
        if (n <= 0) {
            a[0] = 1;
            return;
        }
        perm(b, a, n - 1);
    }

    static void callPermSame(int[] a) { perm(a, a, 3); }

    static void callPermTwo(int[] a, int[] b) { perm(a, b, 3); }

    // ---- JDK rows (since M5-T2c: docs/ownership.md 5.2, fixed summaries of static targets that have no method record) ----

    /** Arrays.fill writes its position 0 (a[*]): a static target, so a receiver-only fault keeps the write (w=m). */
    static void fillRow(int[][] m, int i) { java.util.Arrays.fill(m[i], 7); }

    /** arraycopy's source, position 0, m[i] may be its destination m[j]: 3a (5.2, paths that may overlap without being equal). */
    static void copyRowsVar(int[][] m, int i, int j) { System.arraycopy(m[i], 0, m[j], 0, 1); }

    /** One path as source and destination: 5.2's equal-path exception lets it through 3a, and 3b has one written argument. */
    static void copySameArr(int[] a) { System.arraycopy(a, 0, a, 1, 2); }
}

final class F4Val {
    final int v;

    F4Val(int v) { this.v = v; }
}
