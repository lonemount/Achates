// achates-fixture
// source: ownership-rule
// feature: OwnTabIJ
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package ownership;

// `t[i] = t[j]` copies an element value, not a reference: for a scalar array no reference moves, so the store is a plain write.
// The nested form copies one cell of a row to a cell of another row: still scalars.
public final class OwnTabIJ {
    static void tab(int[] t, int i, int j) { t[i] = t[j]; }
    static void tab2(int[][] m, int i, int j) { m[i][0] = m[j][0]; }
    static void tabLong(long[] t, int i, int j) { t[i] = t[j]; }
}
