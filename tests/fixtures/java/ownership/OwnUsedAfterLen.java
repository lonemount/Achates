// achates-fixture
// source: ownership-rule
// feature: OwnUsedAfterLen
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths, rule:merge-paths

package ownership;

// The join of `twoParams` (OwnIndexLenParam), with one more statement: after it `x` has two paths ({P(1)}, {P(2)}), and
// `x.length` is a use of `x`. The path of `t` is fine; the later use of `x` is the ambiguous one (docs/ownership.md section 11
// example 9: `usedAfter`).
public final class OwnUsedAfterLen {
    static int usedAfter(int[][] m, int[] a, int[] b, int c) {
        int[] x = a;
        int[] t;
        if ((c & 1) == 0) { t = m[x.length & 1]; } else { x = b; t = m[x.length & 1]; }
        t[0] = 7;
        return x.length;
    }
}
