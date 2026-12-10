// achates-fixture
// source: ownership-rule
// feature: OwnLocalReborrow
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:access-paths

package ownership;

// Locals behave like Rust reborrows (PLAN section 7): `t = a` makes `t` a name for the parameter's own array, `r = m[i]` a name
// for a row of it, and a write through either goes to the parameter's tree. Section 11 example 1.
public final class OwnLocalReborrow {
    static void reborrow(int[] a) { int[] t = a; t[0] = 1; }
    static void rowReborrow(int[][] m, int i) {
        int[] r = m[i];
        r[0] = 1;
        int[] s = r;
        s[1] = 2;
    }
    static int readThroughLocal(int[][] m, int i, int j) {
        int[] r = m[i];
        r[j] = r[j] + 1;
        return r[j];
    }
}
