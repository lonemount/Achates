// achates-fixture
// source: ownership-rule
// feature: OwnArgsSameRow
// compilers: javac, ecj
// milestone: M4
// covers: rule:call-sites
// method: mix
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowsDiffer
// verdict: ACCEPT
// evidence: diff+monitor
// method: sameRow
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSameRowDriver#run
// method: sameRowVar
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSameRowDriver#run

package ownership;

// `mix(m[0], m[0])`: one row under two names. `mix` is not a swap: it stores `b[0] + 1` into `a[0]` and `t + 2` into `b[0]`, so a
// row passed twice changes (a swap of a row with itself would leave every cell as it was, and check (5) of fixture-format 6.2 would
// see no change). `m[0]` and `m[1]` are two slots (two different constants), so `rowsDiffer` is
// accepted; `m[i]` and `m[j]` may be one slot, so `sameRowVar` is not (docs/ownership.md section 4 "Covering", section 11
// example 15: `copyRows`, `sameRow`, `sameRowVar`).
public final class OwnArgsSameRow {
    static void mix(int[] a, int[] b) {
        int t = a[0];
        a[0] = b[0] + 1;
        b[0] = t + 2;
    }

    static void rowsDiffer(int[][] m) { mix(m[0], m[1]); }

    static void sameRow(int[][] m) { mix(m[0], m[0]); }

    static void sameRowVar(int[][] m, int i, int j) { mix(m[i], m[j]); }
}

final class OwnArgsSameRowDriver {
    static void run() {
        int[][] m = new int[2][3];
        m[0][0] = 4;
        OwnArgsSameRow.sameRow(m);
        if (m[0][0] != 6) { throw new IllegalStateException("sameRow"); }
        OwnArgsSameRow.sameRowVar(m, 1, 1);
        if (m[1][0] != 2) { throw new IllegalStateException("sameRowVar"); }
    }
}
