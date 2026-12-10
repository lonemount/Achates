// achates-fixture
// source: ownership-rule
// feature: OwnStaticRowStored
// compilers: javac, ecj
// milestone: M5
// covers: rule:statics
// method: copyRow(I)[[I
// verdict: ACCEPT
// evidence: diff+monitor
// method: wrapTwice(I)[[I
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStaticRowStoredDriver#run
// method: installTwice([[II)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStaticRowStoredDriver#run

package ownership;

// A static-derived reference stored into another owned tree is `ALIAS_STORE`, never a fresh move (docs/ownership.md section 6,
// `statics`). `wrapTwice` stores a row of the table into two slots of a fresh two-dimensional array and returns it: the result
// holds one row twice, and that row is the constant's. `installTwice` stores a row of the table into two slots of a parameter's array.
// `copyRow` is the accepted control: the fresh array receives the row's scalar values, "fresh arrays that copy its scalar values
// may be stored and returned by the usual rules".
public final class OwnStaticRowStored {
    static final int[][] M = {{1, 2}, {3, 4}, {5, 6}};

    static int[][] copyRow(int i) {
        int[][] f = new int[2][2];
        f[0][0] = M[i][0];
        f[0][1] = M[i][1];
        f[1][0] = M[i][1];
        f[1][1] = M[i][0];
        return f;
    }

    static int[][] wrapTwice(int i) {
        int[][] f = new int[2][2];
        f[0] = M[i];
        f[1] = M[i];
        return f;
    }

    static void installTwice(int[][] m, int i) {
        m[0] = M[i];
        m[1] = M[i];
    }
}

final class OwnStaticRowStoredDriver {
    static void run() {
        OwnStaticRowStored.wrapTwice(1);
        int[][] m = new int[2][2];
        OwnStaticRowStored.installTwice(m, 2);
    }
}
