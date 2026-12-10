// achates-fixture
// source: jvm-spec
// feature: StaticClinitNullRow
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: goodAt(I)I
// method: StaticClinitFwd#firstOfT()I
// method: StaticClinitFwd#u()I
// method: StaticClinitFwd#sumT()I
// method: rowLength(I)I
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:statics

package spec;

// ROWS is a two-dimensional table with a `null` row: `new int[3][]` is `anewarray [I` (in the grammar of docs/ir-spec.md L38.3)
// and `<clinit>` stores only rows 0 and 2. The record cannot hold a `null` element (2.7), so the value walk gives `NULL_ELEMENTS`
// at the read of ROWS (L38.5) and `rowLength` is refused with that code alone. The walk attributes the null to the fields
// that reach it, so GOOD, the table beside it, is extracted and `goodAt` is accepted.
//
// The second class holds a qualified forward reference. `T` reads `StaticClinitFwd.U`, which is declared after it and not yet
// written; javac and ECJ accept the qualified name where the simple name would be an error (JLS 8.3.3, 16). The JVM reads the
// default 0, so T = {0, 1} and U = 5 when the initializer is done. `U` is a blank final assigned in a static block, not a constant
// variable, so the read is a `getstatic` in the form of L38.3. The three methods are accepted: the recorded T has 0 at index 0.
public final class StaticClinitNullRow {
    static final int[][] ROWS = new int[3][];
    static final int[] GOOD = {5, 6, 7};

    static {
        ROWS[0] = new int[] {1, 2};
        ROWS[2] = new int[] {9};
    }

    static int rowLength(int r) {
        return ROWS[r].length;
    }

    static int goodAt(int i) {
        return GOOD[i];
    }
}

final class StaticClinitFwd {
    static final int[] T = {StaticClinitFwd.U, 1};
    static final int U;

    static {
        U = 5;
    }

    static int firstOfT() {
        return T[0];
    }

    static int u() {
        return U;
    }

    static int sumT() {
        return T[0] + T[1] + U;
    }
}
