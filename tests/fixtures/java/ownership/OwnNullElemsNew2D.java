// achates-fixture
// source: ownership-rule
// feature: OwnNullElemsNew2D
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements

package ownership;

// `new int[n][]` makes the outer array and leaves its rows null (an `anewarray`): the lifter refuses it with NULL_ELEMENTS, and
// the checker does not look into a refused method (docs/ownership.md section 7). `filled` fills every row afterwards, and is
// refused all the same: the array held nulls for a while, and the model has no null elements.
public final class OwnNullElemsNew2D {
    static int rowsOnly(int n) { return new int[n][].length; }
    static int[][] rowsReturned(int n) { return new int[n][]; }
    static int[][] filled(int n) {
        int[][] g = new int[n][];
        for (int i = 0; i < g.length; i++) { g[i] = new int[3]; }
        return g;
    }
}
