// achates-fixture
// source: ownership-rule
// feature: OwnReturnRow
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnRowDriver#run
// covers: rule:params-borrowed

package ownership;

// `return m[0]` returns a row of a parameter: the result is part of an argument's tree (docs/ownership.md section 11 example 2:
// `retRow`).
public final class OwnReturnRow {
    static int[] retRow(int[][] m) { return m[0]; }
    static int[] retRowAt(int[][] m, int i) { return m[i]; }
}

final class OwnReturnRowDriver {
    static void run() {
        int[][] m = new int[2][3];
        int[] r = OwnReturnRow.retRow(m);
        r[0] = 4;
        int[] s = OwnReturnRow.retRowAt(m, 1);
        s[1] = 6;
    }
}
