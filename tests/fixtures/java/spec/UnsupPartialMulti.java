// achates-fixture
// source: jvm-spec
// feature: UnsupPartialMulti
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none

package spec;

// `new int[n][]` creates the outer array and leaves its rows null: javac and ECJ write anewarray for it. `new int[a][b][]` is
// a multianewarray that gives two counts for an array of three dimensions (fewer counts than dimensions, L26). Both are
// refused with NULL_ELEMENTS, and so is a return of such an array.
public final class UnsupPartialMulti {
    static int rowsOnly(int n) { return new int[n][].length; }
    static int[][] rowsOnlyReturned(int n) { return new int[n][]; }
    static int partial3(int a, int b) { return new int[a][b][].length; }
    static int partialLong(int a, int b) { return new long[a][b][].length; }
}
