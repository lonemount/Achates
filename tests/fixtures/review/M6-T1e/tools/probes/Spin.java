// Reviewer probe of review/M6-T1e, round 1 (no fixture marker: run.sh judges it with tools/Check1e.java), finding F1. Each method but
// `settles` is a loop that continues only through the arm of a null test in which its local is null, and dereferences that local there
// (the dereference is V-NN-1's check.nonnull). docs/ownership.md section 5 keeps the state in the null arm of a test of a `Ref`, and
// KN4 (section 4, "The two null refinements") binds a tested `M(p)` `Null` there, after which the check makes the arm unreachable. So
// from the head `Ref((P(0)))` the back edge is `M((P(0)))` (the `a = null` arm joined with the `Ref`), and from the head `M((P(0)))` it is
// unreachable: the head of "The iteration", h(n+1) = h0 join body(h(n)), alternates between the two and never settles. Section 1
// ("Limits": the store of a fresh array is the only step that is not monotone) and section 4 ("Copy groups": "section 5's iteration
// is unchanged") say it settles. With a head that settles (a monotone transfer, or a head joined with the last one) each method is
// ACCEPTED: `a` is non-null by nonnull(a), the loop body never runs on the JVM, and the method returns 0 (spinCopy: m[0].length).
// `whileNullSwapped` is mutant ir-swap-arms's rewrite of review/M3-T1a's Guards.whileNull, written as source; `settles` is that method.
package review;

public class Spin {
    public static int spin(int[] a) {
        int s = 0;
        while (a == null) {
            s += a.length;
            if (s > 5) {
                a = null;
            }
        }
        return s;
    }

    public static int whileNullSwapped(int[] a) {
        int s = 0;
        while (a == null && s >= 10) {
            s += a.length;
            if (s <= 5) {
                a = null;
            }
        }
        return s;
    }

    public static int spinElem(int[] a, int k) {
        int s = 0;
        for (;;) {
            if (a != null) {
                break;
            }
            s += a[0];
            if (s > k) {
                a = null;
            }
        }
        return s;
    }

    public static int spinCopy(int[][] m) {
        int[] a = m[0];
        int s = 0;
        while (a == null) {
            int[] b = a;
            s += b.length;
            if (s > 5) {
                a = null;
            }
        }
        return s + a.length;
    }

    public static int settles(int[] a) {
        int s = 0;
        while (a != null && s < 10) {
            s += a.length;
            if (s > 5) {
                a = null;
            }
        }
        return s;
    }
}
