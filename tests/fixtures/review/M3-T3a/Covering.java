// achates-fixture
// source: promoted:review-M3-T3a
// feature: Covering
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths, rule:fresh-allocations
// method: twoConsts([[I)V
// method: deepBeside([[[I)V
// method: deepBelow([[[I)V
// method: twoMovesConst([[I)V
// method: wholeStays([[II)V
// method: scalarWrite([[II)V
// method: slotLen([[I)V
// method: rowThenMoveBeside([[II)V
// method: varSlot([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: sameVar([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: deepThrough([[[I)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: twoMoves([[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: lenVsConst([[I)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: indexChangedAfterMove([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: rowOfMovedThenReplaced([[[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M3-T3a, question 2 of the request: the two events that end a path, and the *covering* test of
// docs/ownership.md section 4). A path is covered by the slot of a move when it has the same root, is at least as long,
// and each expression may equal the slot's; two int constants that differ are the one pair that may not. So `m[0]` and
// `m[1]` are two slots (`twoConsts`, `twoMovesConst`), `m[i]` may be `m[0]` (`varSlot`), a path through the slot is
// covered (`deepThrough`) and one beside it or above it is not (`deepBeside`, `deepBelow`), a move never covers the
// parameter's own binding (`wholeStays`), a scalar write ends nothing (`scalarWrite`), the length of a parameter's own
// array may be used in the slot (`slotLen`) and may equal a constant (`lenVsConst`), and the path a move gives the fresh
// local is itself ended by a later move that may cover it (`twoMoves`, `rowOfMovedThenReplaced`) or by an assignment to
// its index (`indexChangedAfterMove`).
public class Covering {
    // ACCEPT, writes m: the constants 0 and 1 are two slots
    static void twoConsts(int[][] m) {
        int[] t = m[0];
        m[1] = new int[2];
        t[0] = 1;
    }

    // REJECT AMBIGUOUS_PATH: m[i] may be m[0]
    static void varSlot(int[][] m, int i) {
        int[] t = m[0];
        m[i] = new int[2];
        t[0] = 1;
    }

    // REJECT AMBIGUOUS_PATH: the same slot
    static void sameVar(int[][] m, int i) {
        int[] t = m[i];
        m[i] = new int[2];
        t[0] = 1;
    }

    // REJECT AMBIGUOUS_PATH: (P(0), 0, 1) goes through the slot (P(0), 0)
    static void deepThrough(int[][][] z) {
        int[] t = z[0][1];
        z[0] = new int[2][2];
        t[0] = 1;
    }

    // ACCEPT, writes z: the slot (P(0), 1) is beside the path (P(0), 0, 1)
    static void deepBeside(int[][][] z) {
        int[] t = z[0][1];
        z[1] = new int[2][2];
        t[0] = 1;
    }

    // ACCEPT, writes z: the path (P(0), 0) is shorter than the slot (P(0), 0, 1), so it is not covered; t[0] is the new row
    static void deepBelow(int[][][] z) {
        int[][] t = z[0];
        z[0][1] = new int[3];
        t[1][0] = 1;
    }

    // REJECT AMBIGUOUS_PATH: the second move may cover (P(0), i), the path the first move gave t
    static void twoMoves(int[][] m, int i, int j) {
        int[] t = new int[2];
        m[i] = t;
        int[] u = new int[2];
        m[j] = u;
        t[0] = 1;
    }

    // ACCEPT, writes m: two moves into two constant slots, both locals written after
    static void twoMovesConst(int[][] m) {
        int[] t = new int[2];
        m[0] = t;
        int[] u = new int[2];
        m[1] = u;
        t[0] = 1;
        u[0] = 2;
    }

    // ACCEPT, writes m: w is (P(0)), shorter than the slot; the write through w reaches the moved row
    static void wholeStays(int[][] m, int i) {
        int[][] w = m;
        m[i] = new int[2];
        w[i][0] = 5;
    }

    // ACCEPT, writes m: a scalar write changes no object's identity
    static void scalarWrite(int[][] m, int i) {
        int[] t = m[i];
        m[i][0] = 3;
        t[1] = 4;
    }

    // ACCEPT, writes m: the slot's index reads the length of a parameter's own array
    static void slotLen(int[][] m) {
        int[] t = new int[2];
        m[m.length - 1] = t;
        t[0] = 1;
    }

    // REJECT AMBIGUOUS_PATH: alen(m) - 1 may equal 0
    static void lenVsConst(int[][] m) {
        int[] t = m[0];
        m[m.length - 1] = new int[2];
        t[0] = 1;
    }

    // REJECT AMBIGUOUS_PATH: after the move t is (P(0), i), and i is assigned
    static void indexChangedAfterMove(int[][] m, int i) {
        int[] t = new int[2];
        m[i] = t;
        i = i + 1;
        t[0] = 1;
    }

    // ACCEPT, writes m: the row read is beside the slot (constants), and the moved array is written through its new path
    static void rowThenMoveBeside(int[][] m, int x) {
        int[] r = m[1];
        int[] t = new int[2];
        m[0] = t;
        r[0] = x;
        t[1] = x;
    }

    // REJECT AMBIGUOUS_PATH: r follows g into z[i], then z[j] may replace it
    static void rowOfMovedThenReplaced(int[][][] z, int i) {
        int[][] g = new int[2][2];
        int[] r = g[0];
        z[i] = g;
        z[0] = new int[1][1];
        r[0] = 1;
    }
}
