// achates-fixture
// source: promoted:review-M3-T3a
// feature: MoveChain
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:params-borrowed
// method: freshIntoFresh([[[II)V
// method: rowFollows([[[I)V
// method: retRowOfFresh(I)[I
// bound: n in -2..6
// method: moveIntoFreshThenReturn(I)[[I
// bound: n in -2..6
// method: twoLevels([[[II)V
// method: retAfterMove([[I)[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: MoveChainDriver#run
// method: retPartMoved([[[I)[[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: MoveChainDriver#run
// method: partStored([[I)[[I
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: MoveChainDriver#run
// method: moveTwiceViaCopy([[I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: MoveChainDriver#run
// method: rowOfParamIntoFresh([[I)[[I
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: MoveChainDriver#run
package review;

// Reviewer fixture (M3-T3a, rules `fresh-allocations` and `params-borrowed` of docs/ownership.md section 6, through the
// rewrite of the move). A fresh array moved into a fresh array that is then moved into a parameter: every binding rooted
// at the first root is rewritten twice and ends under the parameter (`freshIntoFresh`, `twoLevels`), a row read of the
// fresh array follows it (`rowFollows`), and the rewritten bindings are rooted at the parameter, so a return of one
// (`retAfterMove`, `retPartMoved`), a second store (`moveTwiceViaCopy`) or a store of a part (`partStored`,
// `rowOfParamIntoFresh`) is a reject with the sharing the monitor sees (the witness keeps both places reachable).
public class MoveChain {
    // ACCEPT, writes z: t ends at (P(0), i, 0)
    static void freshIntoFresh(int[][][] z, int i) {
        int[][] g = new int[2][2];
        int[] t = new int[3];
        g[0] = t;
        z[i] = g;
        t[0] = 9;
    }

    // ACCEPT, writes z: r, a row of g, follows g into z[0]
    static void rowFollows(int[][][] z) {
        int[][] g = new int[2][2];
        int[] r = g[1];
        z[0] = g;
        r[0] = 4;
    }

    // ACCEPT, returns fresh: a row of a fresh array that nothing else holds afterwards
    static int[] retRowOfFresh(int n) {
        int[][] g = new int[2][n];
        return g[0];
    }

    // ACCEPT, returns fresh: a fresh array holding a moved fresh array
    static int[][] moveIntoFreshThenReturn(int n) {
        int[][] g = new int[2][n];
        int[] t = new int[n];
        g[1] = t;
        t[0] = 1;
        return g;
    }

    // ACCEPT, writes z: two rewrites, then a write through the deepest local
    static void twoLevels(int[][][] z, int i) {
        int[] t = new int[2];
        int[][] g = new int[1][1];
        g[0] = t;
        z[i] = g;
        g[0][1] = 5;
        t[0] = 6;
    }

    // REJECT ALIAS_RETURN: after the move t is (P(0), 0)
    static int[] retAfterMove(int[][] m) {
        int[] t = new int[2];
        m[0] = t;
        return t;
    }

    // REJECT ALIAS_RETURN: g is (P(0), 0) after the move, with t under it
    static int[][] retPartMoved(int[][][] z) {
        int[][] g = new int[2][2];
        int[] t = new int[3];
        g[0] = t;
        z[0] = g;
        return g;
    }

    // REJECT ALIAS_STORE: a part of a fresh array stored elsewhere; g is returned so that both places stay reachable
    static int[][] partStored(int[][] m) {
        int[][] g = new int[2][3];
        m[0] = g[0];
        return g;
    }

    // REJECT ALIAS_STORE: the copy u is rewritten by the first move, so the second store is of (P(0), 0)
    static void moveTwiceViaCopy(int[][] m) {
        int[] t = new int[2];
        int[] u = t;
        m[0] = t;
        m[1] = u;
    }

    // REJECT ALIAS_STORE: a row of the parameter stored into a fresh array that is returned
    static int[][] rowOfParamIntoFresh(int[][] m) {
        int[][] g = new int[1][1];
        g[0] = m[0];
        return g;
    }
}

final class MoveChainDriver {
    static void run() {
        int[][] m = {{1, 2}, {3, 4}};
        int[] r = MoveChain.retAfterMove(m);
        r[0] = 7;
        int x = m[0][0];
        int[][][] z = {{{1}}, {{2}}};
        int[][] g = MoveChain.retPartMoved(z);
        g[0][0] = 8;
        x += z[0][0][0];
        int[][] m2 = {{1, 2}, {3, 4}};
        int[][] g2 = MoveChain.partStored(m2);
        g2[0][0] = 9;
        x += m2[0][0];
        int[][] m3 = {{1}, {2}};
        MoveChain.moveTwiceViaCopy(m3);
        m3[0][0] = 5;
        x += m3[1][0];
        int[][] m4 = {{1, 2}};
        int[][] g4 = MoveChain.rowOfParamIntoFresh(m4);
        g4[0][0] = 6;
        x += m4[0][0];
        if (x == 42) {
            System.out.print("");
        }
    }
}
