// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: Jdk5
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:call-sites
// method: shift([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Jdk5Driver#run
// method: equalCells([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Jdk5Driver#run
// method: samePath([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Jdk5Driver#run
// method: two([I[I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Jdk5Driver#run
// method: atEntry([I[I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Jdk5Driver#run
// method: rows([[III)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Jdk5Driver#run
// method: fillRows([[I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Jdk5Driver#run
// method: refs([Ljava/lang/Object;)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Jdk5Driver#run
// method: bounds([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Jdk5Driver#run

package probe;

// C1-S4-f1 (fixture-format 6.2): check (5) at a call whose named owner is a class of the JDK's image, as at a fixture call.
public final class Jdk5 {
    static void shift(int[] a) { System.arraycopy(a, 0, a, 1, 1); }             // one array, two paths, a cell changes: [5]
    static void equalCells(int[] a) { System.arraycopy(a, 0, a, 1, 1); }        // the same call on {3, 3}: no cell changes, nothing
    static void samePath(int[] a) { System.arraycopy(a, 0, a, 0, 2); }          // equal paths: every cell keeps its value, nothing
    static void two(int[] a, int[] b) { System.arraycopy(a, 0, b, 1, 1); }      // two arrays: nothing
    static void atEntry(int[] a, int[] b) { System.arraycopy(a, 0, b, 1, 1); }  // the witness passes one array twice: shared at entry, nothing
    static void rows(int[][] m, int i, int j) { System.arraycopy(m[i], 0, m[j], 1, 1); }  // two paths made one row by the indices, a forest at entry: [5]
    static void fillRows(int[][] m) { java.util.Arrays.fill(m, m[0]); }         // m changes, but m is reached from the first argument alone: nothing
    static void refs(Object[] o) { System.arraycopy(o, 0, o, 1, 1); }           // reference cells, by identity: [5]
    static void bounds(int[] a) { try { System.arraycopy(a, 0, a, 1, 2); } catch (IndexOutOfBoundsException e) { } }  // thrown before any copy: nothing
}
final class Jdk5Driver {
    static void run() {
        Jdk5.shift(new int[] {1, 2});
        Jdk5.equalCells(new int[] {3, 3});
        Jdk5.samePath(new int[] {1, 2});
        Jdk5.two(new int[] {1, 2}, new int[] {3, 4});
        int[] x = {1, 2};
        Jdk5.atEntry(x, x);
        Jdk5.rows(new int[][] {{1, 2}, {3, 4}}, 0, 0);
        Jdk5.fillRows(new int[][] {{1, 2}, {3, 4}});
        Jdk5.refs(new Object[] {"a", "b"});
        Jdk5.bounds(new int[] {1, 2});
    }
}
