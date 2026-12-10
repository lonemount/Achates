// achates-fixture
// source: promoted:review-M3-T3b
// feature: Chains
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:access-paths, rule:merge-paths
// method: chainInLoop([[[II)V
// method: rowFollowsInLoop([[[II)V
// method: hoistedFresh([[III)[I
// bound: k in -2..6
// method: contOuterMoves([[III)V
// bound: k in -2..6
// method: chainCarried([[[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: chainThenWriteAfter([[[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: contOuterStale([[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: doWhileMove([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: hoistedMoved([[III)[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: ChainsDriver#run
package review;

// Reviewer fixture (M3-T3b, question 1 of the request: a chain of moves in a loop, a `continue` to an outer loop past an inner one, a `return` hoisted out of nested loops). In a loop, each pass makes a fresh row, moves it into a fresh matrix and the matrix into z[i]: the move rewrites the row's binding twice, to (P(0), i, 0), and the writes through (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// both locals are writes of z (`chainInLoop`); a row of the fresh matrix read before the matrix moves follows it
// (`rowFollowsInLoop`); the row local of the previous pass, written at the top of the next, joins (P(0), 0, 0) with
// (P(0), i, 0) at the head (`chainCarried`), and the same join is what the loop's exit sends to a write after the loop
// (`chainThenWriteAfter`). The structurer hoists a `return` out of the nested loops behind a `break` to the enclosing
// block (docs/ownership.md section 5, "The iteration"): the fresh row is returned before its move on the returning path
// (`hoistedFresh`, ACCEPT, "fresh") or after it (`hoistedMoved`, ALIAS_RETURN; the driver shows the sharing). A labeled
// `continue` to the outer loop past an inner loop that moves fresh rows into slots the outer reborrow may name: the
// reborrow remade after the inner loop is one path (`contOuterMoves`); the one made before it is covered
// (`contOuterStale`). `doWhileMove` is the do-while shape: the moved local is written at the top of the next pass after
// its index changed (event 1).
public class Chains {
    // ACCEPT, writes z: the fresh row's binding is (A(s2)), then (A(s1), 0), then (P(0), i, 0); the writes through r and q are writes of z
    static void chainInLoop(int[][][] z, int k) {
        for (int i = 0; i < k; i++) {
            int[][] q = new int[2][2];
            int[] r = new int[3];
            q[0] = r;
            z[i] = q;
            r[0] = i;
            q[1][0] = i;
        }
    }

    // REJECT AMBIGUOUS_PATH: r at the head is (P(0), 0, 0) from before the loop and (P(0), i, 0) from the end of the body
    static void chainCarried(int[][][] z, int k) {
        int[] r = z[0][0];
        for (int i = 0; i < k; i++) {
            r[0] = i;
            int[][] q = new int[2][2];
            r = new int[3];
            q[0] = r;
            z[i] = q;
        }
    }

    // REJECT AMBIGUOUS_PATH: the same two paths, sent by the loop's exit to the write after the loop
    static void chainThenWriteAfter(int[][][] z, int k) {
        int[] r = z[0][0];
        int i = 0;
        for (; i < k; i++) {
            int[][] q = new int[2][2];
            r = new int[3];
            q[0] = r;
            z[i] = q;
        }
        r[0] = 9;
    }

    // ACCEPT, writes m, returns fresh: the return of the fresh row is hoisted out of two loops; on that path the row was not moved
    static int[] hoistedFresh(int[][] m, int k, int c) {
        for (int i = 0; i < k; i++) {
            for (int j = 0; j < k; j++) {
                int[] g = new int[2];
                if (c == i + j) {
                    return g;
                }
                m[i & 1] = g;
                g[0] = j;
            }
        }
        return new int[0];
    }

    // REJECT ALIAS_RETURN: the fresh row is moved into m before the hoisted return; the result shares with m
    static int[] hoistedMoved(int[][] m, int k, int c) {
        for (int i = 0; i < k; i++) {
            for (int j = 0; j < k; j++) {
                int[] g = new int[2];
                m[i & 1] = g;
                if (c == i + j) {
                    return g;
                }
                g[0] = j;
            }
        }
        return new int[0];
    }

    // ACCEPT, writes m: the labeled continue skips the statements after the inner loop; the reborrow is remade after the inner loop, so the write is one path
    static void contOuterMoves(int[][] m, int k, int c) {
        outer:
        for (int i = 0; i < k; i++) {
            int[] t = m[i & 1];
            t[0] = i;
            for (int j = 0; j < k; j++) {
                int[] g = new int[2];
                m[j & 1] = g;
                if (c == j) {
                    continue outer;
                }
                g[0] = j;
            }
            t = m[i & 1];
            t[1] = i;
        }
    }

    // REJECT AMBIGUOUS_PATH: the inner loop's move into m[j & 1] covers t = (P(0), i & 1); the write after the inner loop is stale
    static void contOuterStale(int[][] m, int k, int c) {
        outer:
        for (int i = 0; i < k; i++) {
            int[] t = m[i & 1];
            t[0] = i;
            for (int j = 0; j < k; j++) {
                int[] g = new int[2];
                m[j & 1] = g;
                if (c == j) {
                    continue outer;
                }
                g[0] = j;
            }
            t[1] = i;
        }
    }

    // ACCEPT, writes z: a row of the fresh matrix read before the matrix moves is (P(0), i, 1) after the move
    static void rowFollowsInLoop(int[][][] z, int k) {
        for (int i = 0; i < k; i++) {
            int[][] q = new int[2][2];
            int[] r = q[1];
            z[i] = q;
            r[0] = i;
            z[i][1][1] = r[0];
        }
    }

    // REJECT AMBIGUOUS_PATH: after the move t is (P(0), i & 1), i++ ends it (event 1), and the head joins it with (P(0), 0); the writes at the top of the body and after the loop are reported
    static void doWhileMove(int[][] m, int k) {
        int i = 0;
        int[] t = m[0];
        do {
            t[0] = i;
            t = new int[2];
            m[i & 1] = t;
            i++;
        } while (i < k);
        t[1] = k;
    }
}

final class ChainsDriver {
    static void run() {
        int[][] m = {{1, 2}, {3, 4}};
        int[] g = Chains.hoistedMoved(m, 1, 0);   // i = j = 0: g is moved into m[0] and returned
        g[0] = 7;
        int x = m[0][0];
        if (x != 7) {
            throw new IllegalStateException("the returned row is not m[0]");
        }
    }
}
