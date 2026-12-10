// achates-fixture
// source: promoted:review-M4-T3a
// feature: WriteBackIndex
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:access-paths
// method: fill9([I)I
// method: viaIndexLocal([[II)V
// bound: len(m) in 2..4
// method: moveThenCall([[II)V
// bound: len(m) in 2..4
// method: twoLevels([[[III)V
// bound: len(z) in 2..3
// method: resetRow([[I)V
// method: usedAfter([[II)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: callKills([[I)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M4-T3a, round 1; question 1 and 6 of the request: the write-back at the arguments' paths, docs/ownership.md
// section 2 "The call" and section 9 "A call hands over copies and writes back"). The write-back goes to the tree "at pₖ,
// taken in the caller's state at that moment", and section 9 says "evaluated after the call"; event 1 of section 4 says
// that the target of `assign x (call …)` is assigned *after* the statement. These accepts pin the one reading on which the
// model is the JVM: the path of each written argument is evaluated with the locals as they were when the call ran, before
// the call's result is assigned to its target. In `viaIndexLocal` the argument `t` is bound to `(P(0), [x & 1])` and the
// call's result is assigned to `x`: a write-back at `m[x & 1]` with the new `x` writes the wrong row (the JVM wrote 9 into
// the row that `t` named). `moveThenCall` is the same path made by a move; `twoLevels` has two index steps whose locals
// are both assigned after the call. `usedAfter` uses `t` after `x` changed: event 1 ends the path, AMBIGUOUS_PATH, so
// the only use of a path whose index local the call assigns is the write-back itself. `callKills` is example 12's: the
// callee's write `m[*]` covers the path of `t`, so the row that `t` names is the old one on the JVM and the new one in the
// model, and the use is AMBIGUOUS_PATH.
public class WriteBackIndex {
    static int fill9(int[] a) { a[0] = 9; return 1; }                                   // writes a; returns 1
    static void viaIndexLocal(int[][] m, int x) { int[] t = m[x & 1]; x = fill9(t); }   // ACCEPT, writes m: m[x & 1][0] = 9 with the old x
    static void moveThenCall(int[][] m, int x) { int[] t = new int[2]; m[x & 1] = t; x = fill9(t); }  // after the move t is (P(0), [x & 1])
    static void twoLevels(int[][][] z, int i, int j) { int[] t = z[i][j]; i = fill9(t); j = i; }      // (P(0), [i], [j]) with the old i and j
    static int usedAfter(int[][] m, int x) { int[] t = m[x & 1]; x = fill9(t); t[1] = 2; return x; }  // t's path reads x, which the call assigned: AMBIGUOUS_PATH
    static void resetRow(int[][] m) { m[0] = new int[2]; }                                  // writes m; summary W = {m[*]}
    static void callKills(int[][] m) { int[] t = m[0]; resetRow(m); t[0] = 1; }             // the call's write covers t's path: AMBIGUOUS_PATH
}
