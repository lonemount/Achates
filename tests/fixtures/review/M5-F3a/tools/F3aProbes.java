package review;

// The M5-F3a review's probes (a helper program, not a fixture: no header). Each method stands at a boundary that one of the 21 java-patch
// entries draws: where the entry's bug must change the result, and beside it where it must not. tools/Plant5.java lifts them with the
// product, then runs the product's and each planted reader, writer, validator, lifter and checker on them; tools/probes5.py reads the
// tables against expected/. The comments name the entry and say what docs/ownership.md or docs/ir-spec.md gives.

/** An owned class (a field that is not final). */
final class Box3 {
    int[] w;
    int x;

    Box3(int n) { this.w = new int[n]; }

    Box3 self() { return this; }                       // ALIAS_RETURN (params-borrowed: `this`)

    int[] getW() { return w; }                         // ALIAS_RETURN (params-borrowed: a field of `this`)

    void setX(int v) { this.x = v; }                   // writes [this]

    void both(int[] b) { this.x = 1; b[0] = 2; }       // writes [this, b]
}

/** A value class: every field final and scalar. */
final class Pt3 {
    final int x;
    final int y;

    Pt3(int x, int y) { this.x = x; this.y = y; }
}

/** A value class whose fields are of a value class. */
final class Seg3 {
    final Pt3 a;
    final Pt3 b;

    Seg3(Pt3 a, Pt3 b) { this.a = a; this.b = b; }
}

/** An owned class with a field of a value class (a store into it is the copy of section 5). */
final class Holder3 {
    Pt3 p;

    Holder3(Pt3 p) { this.p = p; }
}

/** The checker's probes: ALIAS_RETURN, NULL_ELEMENTS, AMBIGUOUS_PATH and the summaries' writes. */
final class F3aOwn {
    // ---- ALIAS_RETURN: params-borrowed (a reference rooted at a parameter) and fresh-allocations (a fresh array moved first)
    static int[] retParam(int[] a) { return a; }
    static int[] retRow(int[][] m) { return m[0]; }
    static int[] retField(Box3 b) { return b.w; }
    static int[] retAlias(int[][] m) { int[] t = m[1]; int[] u = t; return u; }
    static int[] moveRet(int[][] m) { int[] t = new int[2]; m[0] = t; return t; }
    static int[] storeRet(Box3 b) { int[] t = new int[2]; b.w = t; return t; }
    static int[] copyMoved(int[][] m) { int[] t = new int[2]; m[0] = t; int[] u = t; return u; }  static int[] rereadMoved(int[][] m) { int[] t = new int[2]; m[0] = t; int[] u = m[0]; return u; }  // M6-T1e: the slot read back is in t's copy group (ownership 4), so moved for both ALIAS_RETURN patches
    static int[] nestedMove(int[][][] mm) { int[][] g = new int[2][3]; int[] u = new int[3]; g[0] = u; mm[0] = g; return u; }
    // a row read from the moved array after the move is a row of a parameter (params-borrowed); one read before is rebound by the move
    static int[] rowAfterMove(int[][][] mm) { int[][] g = new int[2][3]; mm[0] = g; int[] r = g[1]; return r; }
    static int[] rowBeforeMove(int[][][] mm) { int[][] g = new int[2][3]; int[] r = g[1]; mm[0] = g; return r; }
    // one path where the arms meet, borrowed on one arm and moved on the other: both rules apply, neither mutant alone accepts it
    static int[] mixedJoin(int[][] m, boolean c) { int[] t; if (c) { t = m[0]; } else { t = new int[2]; m[0] = t; } return t; }
    static int[] mixedJoinRev(int[][] m, boolean c) { int[] t; if (c) { t = new int[2]; m[0] = t; } else { t = m[0]; } return t; }
    static int[] movedBoth(int[][] m, boolean c) { int[] t; if (c) { t = new int[2]; m[0] = t; } else { t = new int[3]; m[0] = t; } return t; }
    // borrowed before the loop, moved in its body: the loop may run zero times
    static int[] loopMove(int[][] m, int n) { int[] t = m[0]; for (int i = 0; i < n; i++) { t = new int[2]; m[0] = t; } return t; }
    static int[] fresh(int n) { return new int[n]; }
    static Pt3 getPt(Seg3 s) { return s.a; }           // a value class is returned as a copy: never ALIAS_RETURN

    // ---- NULL_ELEMENTS: a returned null, a stored null row, a maybe-null use
    static int[] retNull() { return null; }
    static int[] retNullLocal() { int[] t = null; return t; }
    static int[] retMaybeParam(int[] a, boolean c) { int[] t = c ? a : null; return t; }
    static int[] retMaybeFresh(boolean c) { int[] t = c ? new int[2] : null; return t; }
    static void storeNull(int[][] m) { m[0] = null; }
    static void storeNullLocal(int[][] m) { int[] t = null; m[0] = t; }
    static void storeMaybe(int[][] m, boolean c) { int[] t = c ? new int[2] : null; m[0] = t; }
    static int useMaybe(int[] a, boolean c) { int[] t = c ? a : null; return t[0]; }
    static int useMaybeTested(int n) { int[] t = null; if (n > 0) { t = new int[n]; } return t == null ? 0 : t.length; }
    static void fieldMaybe(Box3 b, boolean c) { int[] t = c ? new int[2] : null; b.w = t; }   // NULLABLE_FIELD, not NULL_ELEMENTS
    static void fieldNull(Box3 b) { b.w = null; }                                          // NULLABLE_FIELD
    static int argNull() { return len(null); }                                             // a null argument: NULL_ELEMENTS (rule 1)
    static int argMaybe(int[] a, boolean c) { int[] t = c ? a : null; return len(t); }     // a maybe-null argument: a use
    static int len(int[] a) { return a.length; }  static int twoGroups(int[] a, boolean c) { int[] t = c ? a : null; int[] u = c ? a : null; return t != null ? len(u) : 0; }  static int staleMaybe(int[][] m, boolean c) { int[] t = c ? m[0] : null; m[0] = new int[2]; return len(t); }  static int fieldAfterCheck(Box3 b, boolean c) { int[] t = c ? new int[2] : null; int n = t.length; b.w = t; return n; }  // M6-T1e part 4 (B1-M): u is M(P(0)) outside t's tested group; t's M is stale after the store; the check.nonnull refines t, so its field store is a move

    // ---- AMBIGUOUS_PATH: the merge of two paths, and the two events of "stale"
    static void ifJoin(int[] a, int[] b, boolean c) { int[] t = c ? a : b; t[0] = 1; }
    static void samePath(int[][] m, boolean c) { int[] t = c ? m[0] : m[0]; t[0] = 1; }
    static void mergeMaybe(int[] a, int[] b, boolean c, boolean d) { int[] t = c ? a : (d ? b : null); t[0] = 1; }
    static void staleMove(int[][] m) { int[] t = m[0]; m[0] = new int[2]; t[0] = 1; }
    static void staleCall(int[][] m) { int[] t = m[0]; replaceRow(m); t[0] = 1; }
    static void replaceRow(int[][] m) { m[0] = new int[2]; }
    static int staleCopy(Holder3 h, Pt3 p) { Pt3 q = h.p; h.p = p; return q.x; }
    static void otherSlot(int[][] m) { int[] t = m[0]; m[1] = new int[2]; t[0] = 1; }
    static void idxInc(int[][] m, int i) { int[] t = m[i]; i++; t[0] = 1; }
    static void idxCall(int[][] m, int i) { int[] t = m[i]; i = next(i); t[0] = 1; }
    static int next(int i) { return i + 1; }

    // ---- writes: scalar stores, the last written parameter, moves and copies
    static void write1(int[] a) { a[0] = 1; }
    static void setXf(Box3 b) { b.x = 1; }
    static void bothW(int[] a, int[] b) { a[0] = 1; b[0] = 2; }
    static void threeW(int[] a, int[] b, int[] c) { a[0] = 1; b[0] = 2; c[0] = 3; }
    static void callBoth(int[] x, int[] y) { bothW(x, y); }
    static void aliasBoth(int[] x) { bothW(x, x); }   // rule 3b at the call: the call-site summary keeps both written
    static void readOnly(int[] a, int[] b) { a[0] = b[0]; }
    static void put(int[][] m) { m[0] = new int[2]; }
    static void reset(Box3 b) { b.w = new int[2]; }
    static void setP(Holder3 h, Pt3 p) { h.p = p; }
    static void callPut(int[][] m) { put(m); }
}

/** The lifter's and the IR module's probes. */
final class F3aLift {
    // ---- L3: a pending entry that reads the local is stored before the assignment (istore, lstore, iinc); astore keeps it
    static int selfInc(int x) { return x++ + x; }
    static int storeOver(int x) { return x + (x = 5); }
    static long storeOverL(long x) { return x + (x = 5L); }
    static int noPending(int x) { x = x + 1; return x; }
    static int refOver(int[] a, int[] b) { return lens(a, a = b); }
    static int lens(int[] x, int[] y) { return x.length * 10 + y.length; }

    // ---- L6: the immediate of iinc, signed; wide iinc
    static int dec1(int x) { x--; return x; }
    static int decM128(int x) { x -= 128; return x; }
    static int add127(int x) { x += 127; return x; }
    static int addWide(int x) { x += 200; return x; }
    static int subWide(int x) { x -= 200; return x; }

    // ---- L16: the operands of if_icmp<cond>
    static int lt(int a, int b) { return a < b ? 1 : 0; }
    static int ge(int a, int b) { if (a >= b) { return 1; } return 0; }
    static int gt(int a, int b) { if (a > b) { return 1; } return 0; }
    static int le(int a, int b) { return a <= b ? 1 : 0; }
    static int eq(int a, int b) { return a == b ? 1 : 0; }
    static int ne(int a, int b) { if (a != b) { return 1; } return 0; }
    static int ltZero(int a) { return a < 0 ? 1 : 0; }

    // ---- the operation table: shifts
    static int ushr(int a, int s) { return a >>> s; }
    static long lushr(long a, int s) { return a >>> s; }
    static int shr(int a, int s) { return a >> s; }
    static int shl(int a, int s) { return a << s; }
    static long lshr(long a, int s) { return a >> s; }

    // ---- the reader: constants of type J
    static long big() { return 4294967296L; }
    static long intMaxPlus1() { return 2147483648L; }
    static long lmax() { return Long.MAX_VALUE; }
    static long lmin() { return Long.MIN_VALUE; }
    static long small() { return -5L; }
    static long addBig(long x) { return x + 0x1_0000_0001L; }
    static int intConst() { return 100000; }

    // ---- the reader and the writer: switch keys
    static int swNeg(int x) { switch (x) { case -3: return 1; case 5: return 2; default: return 0; } }
    static int swPos(int x) { switch (x) { case 1: return 1; case 2: return 2; case 3: return 3; default: return 0; } }
    static int swMin(int x) { switch (x) { case Integer.MIN_VALUE: return 1; case 7: return 2; default: return 0; } }
    static int swText(int x) { switch (x) { case 2: return 1; case 10: return 2; case 1: return 3; default: return 0; } }
    static int swMulti(int x) { switch (x) { case 2: case 10: case 1: return 1; default: return 0; } }
    static int swNegs(int x) { switch (x) { case -1: return 1; case -2: return 2; case -30: return 3; default: return 0; } }

    // ---- the validator: V-NN-1 and V-DIV-1
    static int alenOnly(int[] a) { return a.length; }
    static int load0(int[] a) { return a[0]; }
    static int divPlain(int a, int b) { return a / b; }
    static int divRead(int a, int b) { int y; int x = a / b + (y = b); return x + y; }
    static int divReadOther(int a, int b) { int y; int x = a / b + (y = a); return x + y; }
}
