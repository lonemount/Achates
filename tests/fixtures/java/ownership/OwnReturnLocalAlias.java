// achates-fixture
// source: ownership-rule
// feature: OwnReturnLocalAlias
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnLocalAliasDriver#run
// covers: rule:params-borrowed

package ownership;

// A local that was bound to a parameter's array (or to a row of it) by a copy or a row read is a reborrow, and returning it is
// the same as returning the parameter: the rule applies to a path rooted at a parameter whatever its steps and however the local
// came by it (docs/ownership.md section 6, `params-borrowed`).
public final class OwnReturnLocalAlias {
    static int[] viaCopy(int[] a) { int[] t = a; t[0] = 1; return t; }
    static int[] viaRow(int[][] m, int i) { int[] r = m[i]; r[0] = 1; return r; }
}

final class OwnReturnLocalAliasDriver {
    static void run() {
        int[] a = new int[2];
        int[] r = OwnReturnLocalAlias.viaCopy(a);
        r[1] = 3;
        int[][] m = new int[2][2];
        int[] s = OwnReturnLocalAlias.viaRow(m, 1);
        s[1] = 3;
    }
}
