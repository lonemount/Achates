// achates-fixture
// source: ownership-rule
// feature: OwnIndexLenParam
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths, rule:merge-paths

package ownership;

// The length of an array in the index of a path (docs/ownership.md section 4, "Index expressions"). `last`: `m.length` reads a
// parameter's own array, whose length never changes, so the path is allowed. `lenOfParam`: the same through another parameter.
// `twoParams` (section 11 example 9): both arms make the path (P(0), alen(x) & 1) with `x` bound to a parameter, so there is
// one path at the join, though `x` itself has two paths there. The emitter must read `alen(x)` from the local `x` at the store
// (section 9), and the differential run covers it: `c` is odd and even over the generated inputs.
public final class OwnIndexLenParam {
    static void last(int[][] m, int x) { m[m.length - 1][0] = x; }
    static void lenOfParam(int[][] m, int[] a, int x) { m[a.length & 1][0] = x; }
    static void twoParams(int[][] m, int[] a, int[] b, int c) {
        int[] x = a;
        int[] t;
        if ((c & 1) == 0) { t = m[x.length & 1]; } else { x = b; t = m[x.length & 1]; }
        t[0] = 7;
    }
}
