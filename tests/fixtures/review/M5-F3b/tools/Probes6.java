package review;

// The M5-F3b review's Java probes (a helper program, not a fixture: no marker, no header). tools/Plant6.java lifts them by group
// (tools/runs.txt) through the control and each planted variant; each method stands at a boundary that one entry of M5-F3b draws, and
// the method beside it is the one that entry leaves alone. Compiled by javac (JDK 21, `--release 21`), so every class is at 65.

// ---- D1 (docs/ir-spec.md L38.1): the declaring class itself, no nestmate, no superclass search ---------------------------------------
final class BHost {
    private static final int[] P = {1, 2};

    static int own(int i) { return P[i]; }                       // the holder reads its own private table: linked in every variant

    static final class Peer {
        static int read(int i) { return P[i]; }                  // a nestmate reads it: UNSUPPORTED_INSN:getstatic (d1-nestmate-link: linked)
    }
}

class BBase {
    static final int[] T = {1, 2, 3};
}

final class BSub extends BBase {
}

final class BOwner {
    @SuppressWarnings("static-access")
    static int viaSub(int i) { return BSub.T[i]; }               // javac names BSub: unlinked (d1-owner-subclass-link: BBase.T)

    static int viaBase(int i) { return BBase.T[i]; }             // the declaring class: linked in every variant
}

// ---- D2 (L38.2): a class, directly extending Object, with no superinterface --------------------------------------------------------
final class BImplJdk implements java.io.Serializable {
    private static final long serialVersionUID = 1L;
    static final int[] T = {4};

    static int at(int i) { return T[i]; }                        // CLINIT_SIDE_EFFECT (d2-superinterface-allowed: extracted, the JDK has it)
}

interface BIface {
}

final class BImplOwn implements BIface {
    static final int[] T = {5};

    static int at(int i) { return T[i]; }                        // CLINIT_SIDE_EFFECT in every variant: D4's loader cannot link BIface
}

abstract class BExtJdk extends Number {
    private static final long serialVersionUID = 1L;
    static final int[] T = {6};

    static int at(int i) { return T[i]; }                        // CLINIT_SIDE_EFFECT (d2-superclass-not-object-allowed: extracted)
}

class BParent {
}

final class BExtOwn extends BParent {
    static final int[] T = {7};

    static int at(int i) { return T[i]; }                        // CLINIT_SIDE_EFFECT in every variant: D4's loader cannot link BParent
}

interface BIfaceTable {
    int[] T = {8, 9};
}

final class BIfaceReader {
    static int at(int i) { return BIfaceTable.T[i]; }            // CLINIT_SIDE_EFFECT (d2-interface-holder-allowed: extracted)
}

// ---- D3 (L38.3): the closed grammar of the initializer --------------------------------------------------------------------------
final class BLoop {
    static final int[] T;

    static {
        int[] a = new int[4];
        for (int i = 0; i < 4; i++) {
            a[i] = i * i;
        }
        T = a;
    }

    static int at(int i) { return T[i]; }                        // a backward branch: CSE (d3-backward-branch-allowed: {0, 1, 4, 9})
}

final class BCallJdk {
    static final int[] T = {Integer.reverse(1)};

    static int at(int i) { return T[i]; }                        // invokestatic of the JDK: CSE (d3-invokestatic-allowed: {MIN_VALUE})
}

final class BCallOwn {
    static final int[] T = {twice(3)};

    static int twice(int x) { return 2 * x; }

    static int at(int i) { return T[i]; }                        // invokestatic of the class itself: CSE in every variant
}

final class BMulti {
    static final int[][] G = new int[25][40];                    // 25 + 25 * 40 = 1025 elements

    static int at(int i, int j) { return G[i][j]; }              // CSE (d3-multianew-sum-of-counts: 25 + 40 = 65, extracted)
}

final class BMultiOk {
    static final int[][] G = new int[16][63];                    // 16 + 16 * 63 = 1024 elements

    static int at(int i, int j) { return G[i][j]; }              // extracted (d3-bound-exclusive: CSE)
}

final class BExact {
    static final int[] T = new int[1024];

    static int at(int i) { return T[i]; }                        // extracted (d3-bound-exclusive: CSE)
}

final class BUnder {
    static final int[] T = new int[1023];

    static int at(int i) { return T[i]; }                        // extracted in every variant
}

final class BTwo600 {
    static final int[] A = new int[600];
    static final int[] B = new int[600];

    static int at(int i) { return A[i]; }                        // 1200 over one initializer: CSE (d3-bound-per-allocation: extracted)
}

final class BNullConst {
    static final int[] NONE = null;
    static final int[] OK = {1};

    static int none(int i) { return NONE[i]; }                   // aconst_null: CSE (d3-aconst-null-allowed: NULL_ELEMENTS)

    static int ok(int i) { return OK[i]; }                       // CSE (d3-aconst-null-allowed: extracted)
}

// ---- D4 (L38.4): define D alone ------------------------------------------------------------------------------------------------
class BLkBase {
}

final class BLkDerived extends BLkBase {
}

final class BLinks {
    static final int[] T = {11};

    static BLkBase up(BLkDerived d) { return d; }                // the verifier asks for BLkBase and BLkDerived

    static int at(int i) { return T[i]; }                        // CSE (d4-loader-defines-classpath: extracted)
}

// ---- 2.7 and L38.5: one batch, one identity map, every field of D ---------------------------------------------------------------
final class BShareGrid {
    static final int[][] GRID;

    static {
        int[] r = {1, 2};
        GRID = new int[][] {r, r};
    }

    static int at(int i, int j) { return GRID[i][j]; }           // sharing inside one field: CSE (walk-identity-unchecked: two rows)
}

final class BAlias {
    static final int[] A;
    static final int[] B;

    static {
        A = new int[] {7, 7};
        B = A;
    }

    static int aAt(int i) { return A[i]; }                       // A and B both read in the run: CSE, both
    static int bAt(int i) { return B[i]; }
}

final class BAliasOne {
    static final int[] A;
    static final int[] B;

    static {
        A = new int[] {3};
        B = A;
    }

    static int aAt(int i) { return A[i]; }                       // only A is read in the run: CSE (d4-all-fields-not-fixed: extracted)
}

final class BRowField {
    static final int[][] G;
    static final int[] R;

    static {
        R = new int[] {1};
        G = new int[][] {R};
    }

    static int gAt(int i, int j) { return G[i][j]; }             // a row of G is the field R: CSE, both (first-field-only: G extracted)
    static int rAt(int i) { return R[i]; }
}

final class BNullRow {
    static final int[][] R;

    static {
        int[][] r = new int[2][];
        r[0] = new int[] {1};
        R = r;
    }

    static int at(int i, int j) { return R[i][j]; }              // a null row: NULL_ELEMENTS (null-row-allowed: an empty row)
}

final class BDistinct {
    static final int[][] D = {{1, 2}, {1, 2}};

    static int at(int i, int j) { return D[i][j]; }              // equal rows, two arrays: extracted in every variant
}

// ---- the JDK link (docs/ir-spec.md 7.2 E1, E2) ------------------------------------------------------------------------------------
final class BBox {
    int v;
}

final class BMathLike {
    static int abs(int x) { return x < 0 ? -x : x; }             // the JDK's name and descriptor, in a class of the program
}

final class BJdk {
    static void i2i(int[] a, int[] b) { System.arraycopy(a, 0, b, 0, 1); }            // linked in every variant
    static void i2l(int[] a, long[] b) { System.arraycopy(a, 0, b, 0, 1); }           // UNKNOWN_EXTERNAL (unequal-types-linked: linked)
    static void b2z(byte[] a, boolean[] b) { System.arraycopy(a, 0, b, 0, 1); }       // UNKNOWN_EXTERNAL (unequal-types-linked: linked)
    static void rows(int[][] a, int[][] b) { System.arraycopy(a, 0, b, 0, 1); }       // UNKNOWN_EXTERNAL in every variant: not one of the six
    static void objSrc(Object o, int[] b) { System.arraycopy(o, 0, b, 0, 1); }        // UNKNOWN_EXTERNAL (merge-typed-linked: linked as [I)
    static void objDst(int[] a, Object o) { System.arraycopy(a, 0, o, 0, 1); }        // UNKNOWN_EXTERNAL (merge-typed-linked: linked as [I)
    static void mergeSrc(boolean c, int[] x, long[] y, int[] b) { System.arraycopy(c ? x : y, 0, b, 0, 1); }   // a merge typed Object: as objSrc
    static void boxSrc(BBox o, int[] b) { System.arraycopy(o, 0, b, 0, 1); }          // an object class: neither Object nor a merge of arrays
    static void rangeFill(int[] a, int v) { java.util.Arrays.fill(a, 1, 3, v); }      // UNKNOWN_EXTERNAL (range-fill-linked: linked)
    static void wholeFill(int[] a, int v) { java.util.Arrays.fill(a, v); }            // linked in every variant
    static int viaOwnAbs(int x) { return BMathLike.abs(x); }                          // a lifted callee (link-owner-ignored: Math.abs)
    static int viaJdkAbs(int x) { return Math.abs(x); }                               // linked in every variant
    static int reverse(int x) { return Integer.reverse(x); }                          // UNKNOWN_EXTERNAL (link-unlisted-same-class: linked)
    static int floorMod(int a, int b) { return Math.floorMod(a, b); }                 // UNKNOWN_EXTERNAL (link-unlisted-same-class: linked)
    static int abs(int x) { return Math.abs(x); }
    static void fillByte(byte[] a, int v) { java.util.Arrays.fill(a, (byte) v); }     // i2b proves the range: linked in every variant
    static int[] grow(int[] a, int n) { return java.util.Arrays.copyOf(a, n); }       // check.nonnull then the call (copyof-newsize-before-null: check.newsize first)
}

// ---- the emitter's JDK calls and constants (docs/naming.md) ------------------------------------------------------------------------
final class BEmit {
    static final byte B;
    static final short S;
    static final char C;
    static final boolean Z;
    static final int I;
    static final int[] T = {1, 2, 3};
    static final int[][] G = {{1, 2}, {3, 4}};

    static {
        B = -100;
        S = -30000;
        C = 65000;
        Z = true;
        I = 7;
    }

    static int b() { return B; }                                  // Java.ofByte (scalar-no-width-conversion: the field as it is)
    static int s() { return S; }
    static int c() { return C; }
    static boolean z() { return Z; }
    static int i() { return I; }                                  // no conversion in every variant
    static int t(int k) { return T[k]; }
    static int g(int r, int k) { return G[r][k]; }
    static void cp(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); }      // write-back of b (arraycopy-no-writeback: none)
    static void shift(int[] a, int n) { System.arraycopy(a, 0, a, 1, n); }            // equal paths (equal-path-reads-after-rebind)
    static void fillB(byte[] a, byte v) { java.util.Arrays.fill(a, v); }              // Java.toByte (fill-narrow-no-conversion: none)
    static void fillI(int[] a, int v) { java.util.Arrays.fill(a, v); }                // no conversion in every variant
    static int growThenRead(int[] a) {                                                // copyOf (copyof-writes-back-source: a becomes the copy)
        int[] b = java.util.Arrays.copyOf(a, 5);
        return a.length + b.length;
    }
    static void discard(int[] a) { java.util.Arrays.copyOf(a, 3); }                   // a copyOf whose result is dropped
}

// ---- the checker's statics and JDK summaries (docs/ownership.md section 6 `statics`, 5.2) --------------------------------------------
final class BOwn {
    static final int[] T = {2, 3, 5, 7};
    static final int[][] M = {{1, 2}, {3, 4}};
    static final int K;

    static {
        K = 3;
    }

    static int rd(int i) { return T[i]; }                          // extracted_constants (word-not-listed: absent)
    static int callRd(int i) { return rd(i); }                     // a caller of a reader: extracted_constants
    static int plain(int i) { return i + 1; }                      // no static: no extracted_constants
    static int[] retT() { return T; }                              // ALIAS_RETURN (statics-return-allowed: accepted)
    static int[] retRow(int i) { return M[i]; }                    // ALIAS_RETURN (statics-return-allowed: accepted)
    static int[][] storeRow() {                                    // ALIAS_STORE (store-into-owned-tree-allowed: a move, accepted)
        int[][] f = new int[1][1];
        f[0] = M[0];
        return f;
    }
    static void w(int[] a) { a[0] = 1; }
    static void passW() { w(T); }                                  // STATIC_ARRAY_WRITE at the call (pass-writer-allowed: accepted)
    static int rdT(int[] a) { return a[0] + T[1]; }
    static int passR() { return rdT(T); }                          // ALIAS_ARGS: the callee reads a table (pass-to-static-reader-allowed)
    static int rdK(int[] a) { return a[0] + K; }
    static int passK() { return rdK(T); }                          // accepted: the callee reads a scalar (pass-scalar-reader-refused)
    static void fillT() { java.util.Arrays.fill(T, 0); }           // STATIC_ARRAY_WRITE: fill writes its argument
    static void shift(int[] a, int n) { System.arraycopy(a, 0, a, 1, n); }                // equal paths: accepted (equal-path-rejected: ALIAS_ARGS)
    static void rowsConst(int[][] m, int n) { System.arraycopy(m[0], 0, m[1], 0, n); }    // two rows, distinct constants: accepted
    static void rowsVar(int[][] m, int i, int j, int n) { System.arraycopy(m[i], 0, m[j], 0, n); }   // may overlap: ALIAS_ARGS (unequal-paths-accepted)
    static void cp(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); }          // writes b[*] (dst-write-missing: none)
    static void fill(int[] a) { java.util.Arrays.fill(a, 7); }                            // writes a[*] (fill-summary-no-write: none)
    static int[] grow(int[] a, int n) { return java.util.Arrays.copyOf(a, n); }           // fresh (copyof-result-shares-source: ALIAS_RETURN)
    static int[] nullCopy(int n) { return java.util.Arrays.copyOf((int[]) null, n); }    // a null literal: NULL_ELEMENTS in every variant
    static int[] viaGrow(int[] a) { return grow(a, 3); }                                  // externals by the callee (externals-list-direct-only)
}
