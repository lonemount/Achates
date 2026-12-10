// achates-fixture
// source: promoted:review-M3-T1a
// feature: Nulls
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: joinOne(Z[I)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// method: joinTwoNull(Z)I
// bound: c in 0..1
// method: retNull(ZI)[I
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: loopNull(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// method: switchNull(I[I[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH, NULL_ELEMENTS
// evidence: none
// method: objNull()I
// method: lenNull()I
// method: storeNull(I)V
// method: paramNull([I)I
// method: nullIndex([[II)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// method: twoNull(Z)I
// bound: c in 0..1
// method: reuseName(I)I
// bound: n in -3..40
// method: nullThenArr(I)I
// bound: n in -3..40
// method: mixedSlot(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// method: lenJoin(Z[I[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: elemJoin(Z[I[II)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: storeJoin(Z[I[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M3-T1a, "where to push" 1 and question 5: L22 with L15). A `null` that reaches a join through the stack (one array type, or none), a loop, a `switch`, a parameter, a reused slot, an `Object` slot that only ever holds `null` or an `int[]`
// (the frame says `java/lang/Object`, the analysis `null` or `[I`: L12 lets the frame be less precise), and arrays that reach an instruction through the stack of a join (`lenJoin`, `elemJoin`, `storeJoin`: the checks are on the stack variable). Every method returns an int or a fresh array: no reference to a parameter escapes. M3-R3: the `bound: n` sits on the methods that have an `n`.
// Verdicts (from docs/ownership.md, M6-T1a's text; M6-T1e's reviewer step): the lifter lifts all seventeen; the checker rejects five. A
// maybe-null binding `M(p)` (`Null ⊔ Ref(p)`, section 4) is admitted at a `nullcmp` and at a `check.nonnull`, which refine it, and the lifter's
// `check.nonnull` (V-NN-1) refines it before a heap read or an `alen`: `joinOne`, `mixedSlot`, `nullIndex` and `loopNull` (at the head `t` is
// `M((A(s)))`, refined by the test; `A(s)` is the array of the last run) are accepted; `retNull` returns it unflagged, `NULL_ELEMENTS` (5.0). Two paths at a use (`Ref((P(1))) ⊔ Ref((P(2)))`) are
// `AMBIGUOUS_PATH`: `lenJoin`, `elemJoin`, `storeJoin`; `switchNull` joins `Null`, `a` and `b` and reports both. `joinTwoNull`, `objNull`,
// `lenNull`, `storeNull`, `twoNull`, `reuseName` and `nullThenArr` bind `Null` alone (usable: the `check.nonnull` makes the rest `⊥`), and
// `paramNull` assigns `null` to a parameter and tests the local. The line numbers moved with this header: the pins of this set were written again.
public class Nulls {
    public static int joinOne(boolean c, int[] a) {
        int[] r = c ? null : a;
        return r == null ? -1 : r.length;
    }

    public static int joinTwoNull(boolean c) {
        int[] r = c ? null : null;
        return r == null ? 1 : 0;
    }

    public static int[] retNull(boolean c, int n) {
        return c ? null : new int[n];
    }

    public static int loopNull(int n) {
        int[] t = null;
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (t == null) {
                t = new int[2];
            }
            t[0]++;
            s += t[0];
        }
        return s;
    }

    public static int switchNull(int k, int[] a, int[] b) {
        int[] r;
        switch (k) {
            case 0: r = null; break;
            case 1: r = a; break;
            default: r = b;
        }
        return r == null ? -1 : r.length;
    }

    public static int objNull() {
        Object o = null;
        return o == null ? 1 : 0;
    }

    public static int lenNull() {
        long[] l = null;
        return l.length;
    }

    public static void storeNull(int x) {
        int[] a = null;
        a[0] = x;
    }

    public static int paramNull(int[] a) {
        a = null;
        return a == null ? 1 : 0;
    }

    public static int nullIndex(int[][] m, int i) {
        int[] r = null;
        if (i > 0) {
            r = m[i];
        }
        return r[0];
    }

    public static int twoNull(boolean c) {
        int[] a = null;
        long[] b = null;
        if (c) {
            return a[0];
        }
        return (int) b[0];
    }

    public static int reuseName(int n) {
        {
            int[] a = null;
            if (a == null) {
                n++;
            }
        }
        {
            int[] b = new int[1];
            b[0] = n;
            return b[0];
        }
    }

    public static int nullThenArr(int n) {
        int[] a = null;
        if (n > 0) {
            return a == null ? 7 : 8;
        }
        a = new int[n + 1];
        return a.length;
    }

    public static int mixedSlot(int n) {
        Object o = null;
        if (n > 0) {
            o = new int[n];
        }
        return o == null ? 0 : 1;
    }

    public static int lenJoin(boolean c, int[] a, int[] b) {
        return (c ? a : b).length;
    }

    public static int elemJoin(boolean c, int[] a, int[] b, int i) {
        return (c ? a : b)[i];
    }

    public static void storeJoin(boolean c, int[] a, int[] b, int i, int v) {
        (c ? a : b)[i] = v;
    }
}
