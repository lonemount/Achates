// achates-fixture
// source: promoted:review-M3-T3b
// feature: Lengths
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths, rule:fresh-allocations, rule:nonnull-params
// method: lenThenReassign([[I[I[I)V
// method: rowOfFresh(I)[I
// bound: n in -2..6
// method: movedIntoFreshThenReturned(I)[I
// bound: n in -2..6
// method: deadArmWrite([I[I)V
// method: onlyTested([II)I
// method: copy([I)[I
// method: moveOnly([[III)V
// method: lenReassignedDead([[I[I[I)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: ownLenRebound([[I[[I)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: moveSlotLen([[I)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: nullThenFill([[I)V
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements
// method: retNull(I)[I
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements
// method: aliasStore([[I[I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: LengthsDriver#run
// covers: rule:params-borrowed
package review;

// Reviewer fixture (M3-T3b, docs/ownership.md section 4 "Index expressions", section 8 "reads and writes", section 5's
// returns). The length of a parameter's own array in the index of a path: the parameter reassigned after the last use
// (`lenThenReassign`, ACCEPT; the write through the reassigned local is a write of b), reassigned in the dead arm of a
// null test before the use (`lenReassignedDead`, event 1 on an arm the checker analyses as it stands), the array's own
// length with the array rebound to another parameter (`ownLenRebound`), the slot's index reading the length of the array
// that moves (`moveSlotLen`). A row of a fresh matrix returned (`rowOfFresh`) and a fresh array moved into a fresh matrix
// and returned (`movedIntoFreshThenReturned`) are "fresh" results that share nothing with an argument. A write in the dead
// arm of a null test on a Ref parameter is in `writes` though no execution under A does it (`deadArmWrite`); a parameter
// that is only null-tested is in neither list (`onlyTested`); the copy of section 11, example 3 (`copy`); a null stored
// and the slot refilled (`nullThenFill`). Three plain cases make the set see the prototype's planted faults that the
// other files do not: a parameter written by a move alone (`moveOnly`: the move is the write), a returned `null`
// (`retNull`) and a parameter's array stored into a slot (`aliasStore`, with the driver as the monitor's witness).
public class Lengths {
    // ACCEPT, reads m, a, b, writes m, b: a is reassigned after the last use of t
    static void lenThenReassign(int[][] m, int[] a, int[] b) {
        int[] t = m[a.length & 1];
        t[0] = 1;
        a = b;
        a[0] = 2;
    }

    // REJECT AMBIGUOUS_PATH: the dead arm assigns a, which t's path reads
    static void lenReassignedDead(int[][] m, int[] a, int[] b) {
        int[] t = m[a.length & 1];
        if (a == null) {
            a = b;
        }
        t[0] = 1;
    }

    // REJECT AMBIGUOUS_PATH: m's own length in the index, m rebound before the use
    static void ownLenRebound(int[][] m, int[][] n) {
        int[] t = m[m.length - 1];
        m = n;
        t[0] = 1;
    }

    // ACCEPT, returns fresh: a row of a fresh matrix
    static int[] rowOfFresh(int n) {
        int[][] q = new int[2][n];
        q[1][0] = 5;
        return q[1];
    }

    // ACCEPT, returns fresh: the fresh array is moved into a fresh matrix that nothing else holds, then returned
    static int[] movedIntoFreshThenReturned(int n) {
        int[][] q = new int[2][2];
        int[] g = new int[n];
        q[0] = g;
        g[0] = 1;
        return g;
    }

    // ACCEPT, reads b, writes b: the write is in the dead arm of the null test on a Ref parameter
    static void deadArmWrite(int[] a, int[] b) {
        if (a == null) {
            b[0] = 1;
        }
    }

    // ACCEPT, reads none, writes none: a is only null-tested
    static int onlyTested(int[] a, int k) {
        if (a == null) {
            return 0;
        }
        return k;
    }

    // REJECT NULL_ELEMENTS: the first store puts null into a slot
    static void nullThenFill(int[][] m) {
        m[0] = null;
        m[0] = new int[2];
    }

    // REJECT AMBIGUOUS_PATH: the slot's index reads the length of the moved array; the rewritten binding is stale
    static void moveSlotLen(int[][] m) {
        int[] t = new int[2];
        m[t.length & 1] = t;
        t[0] = 1;
    }

    // ACCEPT, reads a, returns fresh: every store is a scalar store into the fresh array
    static int[] copy(int[] a) {
        int[] c = new int[a.length];
        for (int i = 0; i < a.length; i++) {
            c[i] = a[i];
        }
        return c;
    }

    // ACCEPT, writes m: the move is the only write of m
    static void moveOnly(int[][] m, int i, int k) {
        m[i & 1] = new int[k & 3];
    }

    // REJECT NULL_ELEMENTS: a returned null
    static int[] retNull(int k) {
        if (k > 0) {
            return new int[k];
        }
        return null;
    }

    // REJECT ALIAS_STORE: a parameter's array stored into a slot of another
    static void aliasStore(int[][] m, int[] a) {
        m[0] = a;
    }
}

final class LengthsDriver {
    static void run() {
        int[][] m = {{1, 2}, {3, 4}};
        int[] a = {5, 6};
        Lengths.aliasStore(m, a);
        a[0] = 7;
        if (m[0][0] != 7) {
            throw new IllegalStateException("m[0] is not a");
        }
    }
}
