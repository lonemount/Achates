// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: Calls5
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:call-sites
// method: twiceW([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: twiceR([I)I
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: twiceRestore([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: nestedW([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: distinct([I[I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: rowShared([[I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: rowOther([[I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: rowRebind([[I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: recursive([I[II)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: otherClass([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: throwsAfter([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: throwsBefore([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: platform([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: ctorCall([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: delegation([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: outerJ([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: innerJ([I[I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: direct([I[I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: Q#self()V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: P6#<init>([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: wide(J[ID[IZ)J
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: restoreRef([[I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run
// method: sync([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Calls5Driver#run

package probe;

public final class Calls5 {
    static void w2(int[] a, int[] b) { a[0] = b[0] + 1; }
    static int r2(int[] a, int[] b) { return a[0] + b[0]; }
    static void back(int[] a, int[] b) { a[0]++; b[0]--; }
    static void outer(int[] a, int[] b) { w2(a, b); }
    static void wm(int[][] m, int[] r) { r[0]++; }
    static void wo(int[][] m, int[] r) { m[1][0]++; }
    static void rb(int[][] m, int[] r) { m[0] = new int[1]; }
    static void wt(int[] a, int[] b) { a[0]++; throw new IllegalStateException(); }
    static void wt0(int[] a, int[] b) { throw new IllegalStateException(); }
    static void swapRows(int[][] m, int[] r) { int[] t = m[0]; m[0] = m[1]; m[1] = t; m[1] = m[0]; m[0] = t; }
    static long wl(long x, int[] a, double d, int[] b, boolean z) { a[0] += (int) x; return x; }

    static void twiceW(int[] a) { w2(a, a); }                    // a writer gets one array twice: [5]
    static int twiceR(int[] a) { return r2(a, a); }               // a reader: nothing
    static void twiceRestore(int[] a) { back(a, a); }             // written, but equal at the return: nothing
    static void nestedW(int[] a) { outer(a, a); }                 // the write is in the callee's callee: [5]
    static void distinct(int[] a, int[] b) { w2(a, b); }          // two arrays: nothing
    static void rowShared(int[][] m) { wm(m, m[0]); }             // the row is reached from both and written: [5]
    static void rowOther(int[][] m) { wo(m, m[0]); }              // only another row is written: nothing
    static void rowRebind(int[][] m) { rb(m, m[0]); }             // m itself is reached from the first only: nothing
    static void recursive(int[] a, int[] b, int d) { if (d > 0) recursive(a, a, d - 1); else a[0]++; }  // the recursive call: [5]
    static void otherClass(int[] a) { Help5.w(a, a); }            // a callee in another class of the file: [5]
    static void throwsAfter(int[] a) { try { wt(a, a); } catch (IllegalStateException e) { } }   // written, then thrown: [5]
    static void throwsBefore(int[] a) { try { wt0(a, a); } catch (IllegalStateException e) { } } // thrown before any write: nothing
    static void platform(int[] a) { System.arraycopy(a, 0, a, 1, 1); }  // a JDK call (an image owner, since C1-S4-f1): a changes, [5]
    static void ctorCall(int[] a) { new P5(a, a); }               // a constructor's declared arguments: [5]
    static void delegation(int[] a) { new P6(a); }                // this(x, x) inside the constructor: [5]
    static void outerJ(int[] a) { innerJ(a, a); }                 // its call of a judged method: [5] for outerJ
    static void innerJ(int[] a, int[] b) { a[0] = b[0] + 1; }     // called only by outerJ and the witness: nothing of its own
    static void direct(int[] a, int[] b) { a[0] = b[0] + 1; }     // the witness passes one array twice: its own call is not one
    static long wide(long x, int[] a, double d, int[] b, boolean z) { return wl(x, a, d, a, z); }  // wide slots around: [5]
    static void restoreRef(int[][] m) { swapRows(m, m[0]); }      // rows swapped and swapped back: the same identities, nothing
    static synchronized void sync(int[] a) { w2(a, a); }         // synchronized: [5]
}
final class Help5 {
    static void w(int[] a, int[] b) { b[0] = a[0] * 2 + 1; }
}
final class P5 {
    P5(int[] x, int[] y) { x[0] = y[0] + 1; }
}
final class P6 {
    P6(int[] x) { this(x, x); }
    P6(int[] x, int[] y) { x[0] = y[0] + 1; }
}
final class Q {
    int[] w = {1};
    void self() { Calls5.w2(this.w, this.w); }                    // an instance method passes its field twice: [5]
}
final class Calls5Driver {
    static void run() {
        Calls5.twiceW(new int[] {1});
        Calls5.twiceR(new int[] {1});
        Calls5.twiceRestore(new int[] {1});
        Calls5.nestedW(new int[] {1});
        Calls5.distinct(new int[] {1}, new int[] {2});
        Calls5.rowShared(new int[][] {{1}, {2}});
        Calls5.rowOther(new int[][] {{1}, {2}});
        Calls5.rowRebind(new int[][] {{1}, {2}});
        Calls5.recursive(new int[] {1}, new int[] {2}, 1);
        Calls5.otherClass(new int[] {1});
        Calls5.throwsAfter(new int[] {1});
        Calls5.throwsBefore(new int[] {1});
        Calls5.platform(new int[] {1, 2});
        Calls5.ctorCall(new int[] {1});
        Calls5.delegation(new int[] {1});
        Calls5.outerJ(new int[] {1});
        Calls5.innerJ(new int[] {1}, new int[] {2});
        int[] x = {1};
        Calls5.direct(x, x);
        new Q().self();
        new P6(new int[] {1});
        Calls5.wide(5L, new int[] {1}, 2.5, new int[] {2}, true);
        Calls5.restoreRef(new int[][] {{1}, {2}});
        Calls5.sync(new int[] {1});
    }
}
