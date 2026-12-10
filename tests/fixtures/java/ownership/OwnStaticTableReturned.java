// achates-fixture
// source: ownership-rule
// feature: OwnStaticTableReturned
// compilers: javac, ecj
// milestone: M5
// covers: rule:statics
// method: table()[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnStaticTableReturnedDriver#run
// method: row(I)[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnStaticTableReturnedDriver#run
// method: rowViaLocal(I)[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnStaticTableReturnedDriver#run
// method: copy()[I
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowCopy(I)[I
// verdict: ACCEPT
// evidence: diff+monitor

package ownership;

// A static-derived array that is returned is `ALIAS_RETURN`: the table itself (`table`), a row of a two-dimensional table (`row`), and
// a row reached through a local (`rowViaLocal`) (docs/ownership.md section 6, `statics`). The result's footprint was reachable from
// a static at entry, which the monitor's check (3) walks. A fresh array that copies the table's scalar values may be returned by the
// usual rules (`copy`, `rowCopy`): those two are accepted and the result is `fresh`.
public final class OwnStaticTableReturned {
    static final int[] T = {2, 3, 5, 7};
    static final int[][] M = {{1, 2}, {3, 4}, {5, 6}};

    static int[] table() { return T; }

    static int[] row(int i) { return M[i]; }

    static int[] rowViaLocal(int i) {
        int[] r = M[i];
        return r;
    }

    static int[] copy() {
        int[] c = new int[T.length];
        for (int i = 0; i < c.length; i++) {
            c[i] = T[i];
        }
        return c;
    }

    static int[] rowCopy(int i) {
        int[] r = M[i];
        int[] c = new int[r.length];
        for (int j = 0; j < c.length; j++) {
            c[j] = r[j];
        }
        return c;
    }
}

final class OwnStaticTableReturnedDriver {
    static void run() {
        OwnStaticTableReturned.table();
        OwnStaticTableReturned.row(1);
        OwnStaticTableReturned.rowViaLocal(2);
    }
}
