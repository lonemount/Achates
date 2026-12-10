// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Reach
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: ReachDriver#run
// covers: rule:params-borrowed

package probe;

// Round 3 of F1/F2: the discount by the array's reach count (entry vs exit, by identity) against a method that moves a sharing without
// changing any count, one that returns a pre-shared argument or row, one that unshares, one that throws after a move, and nested rows.
//   moveShare: m[0]=m[1]=A, m[2]=m[3]=B at entry; the method stores B into m[1] and A into m[3]: every count is as at entry, hidden (conservative).
//   crossArgs: a[0]=b[0]=A at entry; the method moves A to b[1] and b[1]'s row to a[0]: counts unchanged, hidden (conservative).
//   swapRet:   rows 0 and 2 aliased at entry; a swap of rows 0 and 1 and `return m`: the return alias is the method's, checks 1 and 3.
//   retRow:    returns m[0] of a pre-aliased m: the return alias is the method's, checks 1 and 3.
//   wrapRow:   returns a fresh array holding m[0] of a pre-aliased m: a third reach of the row, checks 1 and 3.
//   unshare:   three reaches at entry, the method nulls one: the remaining sharing is the entry's, hidden.
//   moveThrow: moveShare that throws after the move: judged in exitThrown the same way, hidden.
//   deepMove:  int[][][]: A reached as m[0][0] and m[1][0] at entry; the method nulls m[1][0] and stores A into m[0][1]: 2 to 2, hidden.
//   deepAdd:   the store into m[0][1] alone: 2 to 3, credited.
public final class Reach {
    static void moveShare(int[][] m) { int[] a = m[0]; m[1] = m[2]; m[3] = a; }
    static void crossArgs(int[][] a, int[][] b) { int[] t = a[0]; a[0] = b[1]; b[1] = t; }
    static int[][] swapRet(int[][] m) { int[] t = m[0]; m[0] = m[1]; m[1] = t; return m; }
    static int[] retRow(int[][] m) { return m[0]; }
    static int[][] wrapRow(int[][] m) { int[][] r = new int[1][]; r[0] = m[0]; return r; }
    static void unshare(int[][] m) { m[2] = null; }
    static void moveThrow(int[][] m) { int[] a = m[0]; m[1] = m[2]; m[3] = a; throw new IllegalStateException("x"); }
    static void deepMove(int[][][] m) { m[1][0] = null; m[0][1] = m[0][0]; }
    static void deepAdd(int[][][] m) { m[0][1] = m[0][0]; }
}
final class ReachDriver {
    static void run() {
        int[][] m = new int[4][1]; m[0] = m[1]; m[2] = m[3]; Reach.moveShare(m);
        int[][] a = new int[2][1]; int[][] b = new int[2][1]; b[0] = a[0]; Reach.crossArgs(a, b);
        int[][] s = new int[3][1]; s[0] = s[2]; Reach.swapRet(s);
        int[][] r = new int[2][1]; r[0] = r[1]; Reach.retRow(r);
        int[][] w = new int[2][1]; w[0] = w[1]; Reach.wrapRow(w);
        int[][] u = new int[3][1]; u[0] = u[1]; u[2] = u[0]; Reach.unshare(u);
        int[][] t = new int[4][1]; t[0] = t[1]; t[2] = t[3]; try { Reach.moveThrow(t); } catch (IllegalStateException e) { }
        int[][][] d = new int[2][2][1]; d[1][0] = d[0][0]; Reach.deepMove(d);
        int[][][] e = new int[2][2][1]; e[1][0] = e[0][0]; Reach.deepAdd(e);
    }
}
