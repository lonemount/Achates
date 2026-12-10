// achates-fixture
// source: jvm-spec
// feature: ArrNested
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: set
// method: rows
// method: rowLen
// method: sumAll
// method: fillAll
// method: swapCells
// method: incrementRow
// method: setFirst
// method: replaceRow
// bound: k in -2..8
// method: moveThenWrite

package spec;

// aaload and aastore on an int[][] parameter. Reading `m[i][j]` is an aaload (the row) then an iaload; a local that holds a
// row is a reborrow of the slot (`incrementRow`, `setFirst`), and a write through it is a write into the parameter's tree.
// The only row a method may store is a fresh array: `replaceRow` stores a new int[k] into the slot (a move), and
// `moveThenWrite` keeps writing through the local after the move, which now names the slot. No row is ever shared.
public final class ArrNested {
    static int get(int[][] m, int i, int j) { return m[i][j]; }
    static void set(int[][] m, int i, int j, int v) { m[i][j] = v; }
    static int rows(int[][] m) { return m.length; }
    static int rowLen(int[][] m, int i) { return m[i].length; }
    static int sumAll(int[][] m) {
        int s = 0;
        for (int i = 0; i < m.length; i++) {
            for (int j = 0; j < m[i].length; j++) { s += m[i][j]; }
        }
        return s;
    }
    static void fillAll(int[][] m, int v) {
        for (int i = 0; i < m.length; i++) {
            for (int j = 0; j < m[i].length; j++) { m[i][j] = v + i + j; }
        }
    }
    static void swapCells(int[][] m, int i, int j, int k, int l) {
        int t = m[i][j];
        m[i][j] = m[k][l];
        m[k][l] = t;
    }
    static void incrementRow(int[][] m, int i) {
        int[] r = m[i];
        for (int j = 0; j < r.length; j++) { r[j]++; }
    }
    static void setFirst(int[][] m, int i, int v) { int[] r = m[i]; r[0] = v; }
    static void replaceRow(int[][] m, int i, int k) { m[i] = new int[k]; }
    static void moveThenWrite(int[][] m, int i) {
        int[] t = new int[4];
        m[i] = t;
        t[0] = 1;
    }
}
