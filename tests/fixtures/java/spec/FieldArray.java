// achates-fixture
// source: jvm-spec
// feature: FieldArray
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: first
// method: at
// method: put
// method: length
// method: sum
// method: replace
// bound: n in -3..40
// method: fillFresh
// bound: n in -3..40
// method: cell
// method: setCell
// method: resetRow
// bound: n in -3..40
// method: lane
// method: Grid#<init>()V
// method: Grid#<init>(I)V
// bound: len in -3..40
// method: Grid#total()I
// method: Lanes#<init>(I)V
// bound: len in -3..40
// method: Lanes#<init>()V

package spec;

// A field of an array type. `getfield` gives the array, which an element access then reads or writes in place (the path
// goes through the field: docs/ownership.md section 4); `putfield` of a fresh array moves the new array into the field
// (a move, docs/ownership.md section 5), and the constructors assign every array field before they return
// (`field-nonnull`). Arrays of one dimension (`Grid.w`), of two (`Rows.m`) and of other element types (`Lanes`).
// `replace` and `fillFresh` take their sizes from a parameter, bounded so that no run allocates a huge array.
public final class FieldArray {
    static int first(Grid g) { return g.w[0]; }
    static int at(Grid g, int i) { return g.w[i]; }
    static void put(Grid g, int i, int v) { g.w[i] = v; }
    static int length(Grid g) { return g.w.length; }
    static int sum(Grid g) {
        int s = 0;
        for (int i = 0; i < g.w.length; i++) { s += g.w[i]; }
        return s;
    }
    static void replace(Grid g, int n) { g.w = new int[n]; }
    static void fillFresh(Grid g, int n) {
        g.w = new int[n];
        g.n = n;
        for (int i = 0; i < n; i++) { g.w[i] = i * i; }
    }
    static int cell(Rows r, int i, int j) { return r.m[i][j]; }
    static void setCell(Rows r, int i, int j, int v) { r.m[i][j] = v; }
    static void resetRow(Rows r, int i, int n) { r.m[i] = new int[n]; }
    static long lane(Lanes l, int i) { return l.big[i] + l.small[i] + (l.on[i] ? 1 : 0); }
}

final class Grid {
    int[] w;
    int n;
    Grid(int len) { this.w = new int[len]; this.n = len; }
    Grid() { this(4); }
    int total() { return this.w.length + this.n; }
}

final class Rows {
    int[][] m;
    Rows() { this.m = new int[2][3]; }
}

final class Lanes {
    long[] big;
    byte[] small;
    boolean[] on;
    Lanes(int len) { this.big = new long[len]; this.small = new byte[len]; this.on = new boolean[len]; }
    Lanes() { this(2); }
}
