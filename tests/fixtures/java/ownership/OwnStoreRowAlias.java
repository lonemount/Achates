// achates-fixture
// source: ownership-rule
// feature: OwnStoreRowAlias
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreRowAliasDriver#run
// covers: rule:params-borrowed

package ownership;

// `m[0] = m[1]`: two slots of one array now hold one row. The row read from `m[1]` has the path (P(0), 1), which is rooted at
// a parameter, so storing it is `ALIAS_STORE` (docs/ownership.md section 11 example 2: `rowAlias`). `rowToLocalSlot` goes through a
// local; the rule is on the path, not on the spelling.
public final class OwnStoreRowAlias {
    static void rowAlias(int[][] m) { m[0] = m[1]; }
    static void rowAliasLocal(int[][] m, int i, int j) { int[] t = m[j]; m[i] = t; }
}

final class OwnStoreRowAliasDriver {
    static void run() {
        int[][] m = new int[2][3];
        OwnStoreRowAlias.rowAlias(m);
        m[1][0] = 5;
        int[][] n = new int[2][3];
        OwnStoreRowAlias.rowAliasLocal(n, 0, 1);
        n[1][1] = 9;
    }
}
