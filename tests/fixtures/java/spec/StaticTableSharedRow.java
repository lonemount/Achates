// achates-fixture
// source: jvm-spec
// feature: StaticTableSharedRow
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: soloAt(I)I
// method: distinctAt(II)I
// method: gridAt(II)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: aAt(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: bAt(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics

package spec;

// Sharing is refused rather than expanded (docs/ir-spec.md 2.7, L38.5): extraction reads every static final field of the class
// in one batch and walks it with one identity map, and an array that is reached twice, inside one field or from two fields, is
// `CLINIT_SIDE_EFFECT` at the reads of each field that reaches it.
//   GRID  rows 0 and 1 are the same array `r`.          gridAt  refused
//   A, B  two fields that name one array (`B = A`).     aAt, bAt  refused, both
//   SOLO  one array that nobody else reaches.            soloAt  accepted
//   DISTINCT  two rows with equal contents but two arrays: not sharing.    distinctAt  accepted
// The initializer is straight-line code with a local (`astore`, `aload`) and `getstatic` of its own field, all in the closed form.
public final class StaticTableSharedRow {
    static final int[][] GRID;
    static final int[] A;
    static final int[] B;
    static final int[] SOLO = {9, 9, 9};
    static final int[][] DISTINCT = {{1, 2}, {1, 2}};

    static {
        int[] r = {1, 2};
        GRID = new int[][] {r, r};
        A = new int[] {7, 7};
        B = A;
    }

    static int gridAt(int r, int c) {
        return GRID[r][c];
    }

    static int aAt(int i) {
        return A[i];
    }

    static int bAt(int i) {
        return B[i];
    }

    static int soloAt(int i) {
        return SOLO[i];
    }

    static int distinctAt(int r, int c) {
        return DISTINCT[r][c];
    }
}
