// achates-fixture
// source: promoted:review-M3-T3a
// feature: NullFlow
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:null-elements
// method: afterSureNpe([[I)V
// method: nullThenAssign([II)I
// method: nullCopy(I)I
// method: retNullDead([I)[I
// method: storeNullDead([[II)V
// method: nullThenCheck(I)I
// method: freshRows(II)I
// bound: n in -2..5, k in -2..5
// method: maybeNullTested([II)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// method: loopNull([II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..6
// method: maybeNullRowStore([[I[II)V
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: nullRowRead([[II)I
// verdict: ACCEPT
// evidence: diff+monitor
//
package review;

// Reviewer fixture (M3-T3a, question 4 of the request: `Null`, maybe-null and the state ⊥ after a certain
// NullPointerException). A `check.nonnull` of a `Null` binding makes the state ⊥, so what follows is judged by nothing:
// an alias store (`afterSureNpe`), a returned null (`retNullDead`) and a stored null (`storeNullDead`) after a sure
// NullPointerException are no reasons, the methods are ACCEPTED, and the JVM and the model both throw. A `Null` that is
// overwritten in every arm is gone (`nullThenAssign`); a copy of a `Null` is `Null` (`nullCopy`). A maybe-null binding is
// admitted at a null test and at a check.nonnull, which refine it (M6-T1a's text, section 4: `maybeNullTested`; `loopNull` and `nullRowRead`
// through the lifter's check before the alen or the read), and NULL_ELEMENTS as the value of a row store (`maybeNullRowStore`).
public class NullFlow {
    // ACCEPT, writes []: the alias store is unreachable
    static void afterSureNpe(int[][] m) {
        int[] r = null;
        r[0] = 1;
        m[0] = m[1];
    }

    // ACCEPT (M6-T1a's text): the null test of M((P(0))) refines it
    static int maybeNullTested(int[] a, int c) {
        int[] t = (c & 1) == 0 ? a : null;
        if (t == null) {
            return 0;
        }
        return t[0];
    }

    // ACCEPT: t is Ref((P(0))) in both arms
    static int nullThenAssign(int[] a, int c) {
        int[] t = null;
        if ((c & 1) == 0) {
            t = a;
        } else {
            t = a;
        }
        return t[0];
    }

    // ACCEPT: u is Null; its check.nonnull makes the state ⊥
    static int nullCopy(int c) {
        int[] t = null;
        int[] u = t;
        if ((c & 1) == 0) {
            return 1;
        }
        return u[0];
    }

    // ACCEPT, returns fresh: the return is unreachable; the method always throws
    static int[] retNullDead(int[] a) {
        int[] r = null;
        r[0] = a[0];
        return r;
    }

    // ACCEPT, writes []: the null store follows a certain NullPointerException in its arm
    static void storeNullDead(int[][] m, int n) {
        int[] r = null;
        if (n > 0) {
            int x = r[0];
            m[0] = null;
        }
    }

    // ACCEPT: the then arm is ⊥
    static int nullThenCheck(int n) {
        int[] t = null;
        if (t != null) {
            return t[0];
        }
        return n;
    }

    // ACCEPT (M6-T1a's text): t is M((P(0))) after the loop; the check.nonnull before the alen refines it
    static int loopNull(int[] a, int n) {
        int[] t = a;
        for (int i = 0; i < n; i++) {
            if (i > 2) {
                t = null;
            }
        }
        return t.length;
    }

    // REJECT NULL_ELEMENTS: the value of a row store is maybe-null
    static void maybeNullRowStore(int[][] m, int[] a, int c) {
        int[] t = (c & 1) == 0 ? new int[1] : null;
        m[0] = t;
    }

    // ACCEPT (M6-T1a's text): the check.nonnull before the read refines M((P(0), [0]))
    static int nullRowRead(int[][] m, int c) {
        int[] t = (c & 1) == 0 ? m[0] : null;
        return t[0];
    }

    // ACCEPT: every row of a multianewarray is non-null
    static int freshRows(int n, int k) {
        int[][] g = new int[n][k];
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += g[i].length;
        }
        return s;
    }
}
