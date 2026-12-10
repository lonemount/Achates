// achates-fixture
// source: promoted:review-M4-T3a
// feature: Paths
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:access-paths, rule:null-elements, rule:params-borrowed
// method: moveThenWrite([[I)V
// bound: len(m) in 1..3
// method: retRow([[I)[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: PathsDriver#run
// method: moveTwice([[I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: PathsDriver#run
// method: may([IZ)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// method: lenRow([[I[[I)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M4-T3a, round 1): five shapes of M3's rules that the M4 text keeps unchanged (examples 2, 3, 7 and 9 of
// docs/ownership.md), so that the prototype's faults `noaliasreturn`, `norewrite`, `nomaybenull` and `noindexok` are
// seen by a fixture that passes (run.sh, check 4, under --deep). The verdicts are the text's.
public class Paths {
    static void moveThenWrite(int[][] m) { int[] t = new int[4]; m[0] = t; t[0] = 1; }   // ACCEPT: after the move t is (P(0), [0])
    static int[] retRow(int[][] m) { return m[0]; }                                       // REJECT ALIAS_RETURN
    static void moveTwice(int[][] m) { int[] t = new int[4]; m[0] = t; m[1] = t; }         // REJECT ALIAS_STORE: after the move t is a row of m
    static int may(int[] a, boolean c) { int[] t = c ? a : null; return t[0]; }           // ACCEPT (M6-T1a's text): the check refines M((P(0)))
    static void lenRow(int[][] m, int[][] n) { int[] t = m[0]; int[] u = n[t.length & 1]; u[0] = 1; }   // REJECT AMBIGUOUS_PATH: alen of a row in the index
}

final class PathsDriver {
    static void run() {
        int[][] m = new int[2][2];
        int[] r = Paths.retRow(m);        // the result is a row of the argument
        r[0] = 5;
        if (m[0][0] != 5) throw new IllegalStateException();
        int[][] n = new int[2][];
        Paths.moveTwice(n);               // n[0] and n[1] are one array
        n[0][0] = 7;
        if (n[1][0] != 7) throw new IllegalStateException();
    }
}
