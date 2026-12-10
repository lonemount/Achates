// achates-fixture
// source: promoted:review-M3-T3a
// feature: Summary
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed
// method: writeViaRebound([I[I)V
// method: writeFreshThenMove([[I)V
// method: deadWrite([I[I)V
// method: rowOfMovedFresh([[[I)V
// method: readsOnly([I[I)I
// method: moveIntoFreshOnly([I)V
// method: writeBoth([I[II)V
// method: writeThroughFreshRow([[I[I)V
// method: paramReboundToFresh([I)[I
// method: reboundFreshMoved([[I[I)V
// method: swapThenWrite([I[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths
// method: reboundFreshReturned([[I[I)[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: SummaryDriver#run
package review;

// Reviewer fixture (M3-T3a, question 6 of the request: `writes` by parameter, a dead write is no write). The expected
// line of each method (expected/<compiler>/Summary.own.txt) pins reads, writes, the kind of the result and the callees as
// the text's reading gives them: a write through a rebound parameter local is a write of the parameter it names
// (`writeViaRebound`: writes [b]); a write into a fresh array that is then moved is a write of the move's parameter
// (`writeFreshThenMove`); a write after a certain NullPointerException is none (`deadWrite`: writes []); a write through
// a row of a moved fresh array is of the parameter under it (`rowOfMovedFresh`); a fresh array written and never moved
// writes no parameter (`moveIntoFreshOnly`, `paramReboundToFresh`); the union over arms (`writeBoth`).
public class Summary {
    // ACCEPT, writes [b]
    static void writeViaRebound(int[] a, int[] b) {
        a = b;
        a[0] = 1;
    }

    // ACCEPT, writes [m]: the write into the fresh array is no parameter's; the move is
    static void writeFreshThenMove(int[][] m) {
        int[] t = new int[2];
        t[0] = 1;
        m[0] = t;
    }

    // ACCEPT, writes []: the write is in the state ⊥
    static void deadWrite(int[] a, int[] b) {
        int[] r = null;
        int v = r[0];
        a[0] = v;
    }

    // ACCEPT, writes [z]
    static void rowOfMovedFresh(int[][][] z) {
        int[][] g = new int[1][1];
        z[0] = g;
        int[] r = g[0];
        r[0] = 3;
    }

    // ACCEPT, reads [a, b], writes []
    static int readsOnly(int[] a, int[] b) {
        return a.length + b[0];
    }

    // ACCEPT, reads [a], writes []
    static void moveIntoFreshOnly(int[] a) {
        int[][] g = new int[1][1];
        g[0] = new int[2];
        g[0][0] = a[0];
    }

    // REJECT AMBIGUOUS_PATH: a is {P(0), P(1)} after the join
    static void swapThenWrite(int[] a, int[] b, int c) {
        if ((c & 1) == 0) {
            int[] s = a;
            a = b;
            b = s;
        }
        a[0] = 1;
    }

    // ACCEPT, writes [a, b]
    static void writeBoth(int[] a, int[] b, int c) {
        if ((c & 1) == 0) {
            a[0] = 1;
        } else {
            b[0] = 2;
        }
    }

    // ACCEPT, writes [m], reads [m, a]: the fresh row is written through the slot's path after the move
    static void writeThroughFreshRow(int[][] m, int[] a) {
        int[] t = new int[a.length];
        m[0] = t;
        m[0][0] = a[0];
    }

    // ACCEPT, writes [], returns fresh: the parameter local names a fresh array, the parameter's object is untouched
    static int[] paramReboundToFresh(int[] a) {
        int n = a.length;
        a = new int[n + 1];
        a[0] = n;
        return a;
    }

    // ACCEPT, writes [m]: the parameter local a names a fresh array, which the move puts under m; the write through a is m's
    static void reboundFreshMoved(int[][] m, int[] a) {
        a = new int[2];
        m[0] = a;
        a[0] = 1;
    }

    // REJECT ALIAS_RETURN: after the move the local a is (P(0), 0)
    static int[] reboundFreshReturned(int[][] m, int[] a) {
        a = new int[2];
        m[0] = a;
        return a;
    }
}

final class SummaryDriver {
    static void run() {
        int[][] m = {{1}, {2}};
        int[] r = Summary.reboundFreshReturned(m, new int[] {3});
        r[0] = 9;
        if (m[0][0] == 42) {
            System.out.print("");
        }
    }
}
