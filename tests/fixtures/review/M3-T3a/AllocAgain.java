// achates-fixture
// source: promoted:review-M3-T3a
// feature: AllocAgain
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:access-paths
// method: perIter(I)I
// bound: n in -2..6
// method: moveEach([[II)V
// bound: n in -2..6
// method: rereadRow([[II)V
// bound: n in -2..6
// method: innerFresh(II)I
// bound: n in -2..5, k in -2..5
// method: keepFirst([II)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: keepNull(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..6
// method: copyBefore([II)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: outerHold([II)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: withContinue([II)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: keptAfterBreak([II)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: holdFreshOfOther(I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M3-T3a, question 3 of the request, and the "third event" of docs/ownership.md section 4). The text says a second run of an allocation statement s needs no rule: a local that still holds the object of the first run has met, at the head of the loop, a binding not rooted at A(s) (or was unassigned, and V-USE-2 forbids the use), so the join makes it unusable. Every way this reviewer found to carry the old object into the second run is a reject, as the text says (all but the null one, since M6-T1a's text): the pre-loop binding is a parameter (`keepFirst`, `copyBefore`, `withContinue`, `keptAfterBreak`), null (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// (`keepNull`: accepted since M6-T1a's text, whose test refines `M((A(s)))` to the last run's array), another allocation (`holdFreshOfOther`), or the inner allocation held across an outer iteration
// (`outerHold`, where the inner head joins the outer body's binding with the back edge's). The accepts are the shapes in
// which every use is of the latest run (`perIter`, `innerFresh`), or the old object is reached only through the slot it
// was moved into (`moveEach`, `rereadRow`). run.sh also judges this file with the prototype's extra kill switched off
// (OWN_MUT=noallockill), which is the text's reading: the verdicts and the manifest lines must be the same.
public class AllocAgain {
    // ACCEPT: a fresh array each iteration, used in its own iteration
    static int perIter(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            int[] t = new int[2];
            t[0] = i;
            s += t[0];
        }
        return s;
    }

    // ACCEPT, writes m: the previous iteration's array sits in m[0] and is reached only through the slot
    static void moveEach(int[][] m, int n) {
        for (int i = 0; i < n; i++) {
            int[] t = new int[1];
            m[0] = t;
            t[0] = i;
        }
    }

    // ACCEPT, writes m: the row is re-read each iteration before the slot is replaced
    static void rereadRow(int[][] m, int n) {
        for (int i = 0; i < n; i++) {
            int[] r = m[0];
            r[0] = i;
            m[0] = new int[1];
        }
    }

    // ACCEPT: the inner allocation is used in its own inner iteration only
    static int innerFresh(int n, int k) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < k; j++) {
                int[] t = new int[2];
                t[1] = i + j;
                s += t[1];
            }
        }
        return s;
    }

    // REJECT AMBIGUOUS_PATH: u is {P(0), A(s)} at the head; on the JVM u keeps the first iteration's array
    static int keepFirst(int[] a, int n) {
        int[] u = a;
        int s = 0;
        for (int i = 0; i < n; i++) {
            int[] t = new int[2];
            if (i == 0) {
                u = t;
            }
            t[0] = i;
            s += u[0];
        }
        return s;
    }

    // ACCEPT (M6-T1a's text): u is M((A(s))) at the null test; the test refines it to the last run's array, before the next run (event 3)
    static int keepNull(int n) {
        int[] u = null;
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (u != null) {
                s += u[0];
            }
            u = new int[2];
            u[0] = i;
        }
        return s;
    }

    // REJECT AMBIGUOUS_PATH: the copy u is made before the allocation, from a t that is {P(0), A(s)} at the head
    static int copyBefore(int[] a, int n) {
        int[] t = a;
        int s = 0;
        for (int i = 0; i < n; i++) {
            int[] u = t;
            t = new int[2];
            t[0] = i;
            s += u[0];
        }
        return s;
    }

    // REJECT AMBIGUOUS_PATH: u holds the inner allocation across the outer iteration
    static int outerHold(int[] a, int n) {
        int[] u = a;
        int s = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < 2; j++) {
                int[] t = new int[2];
                t[0] = i + j;
                if (j == 0) {
                    u = t;
                }
            }
            s += u[0];
        }
        return s;
    }

    // REJECT AMBIGUOUS_PATH: the continue carries u = t to the head
    static int withContinue(int[] a, int n) {
        int[] u = a;
        int s = 0;
        for (int i = 0; i < n; i++) {
            int[] t = new int[2];
            t[0] = i;
            if ((i & 1) == 0) {
                u = t;
                continue;
            }
            s += u[0];
        }
        return s;
    }

    // REJECT AMBIGUOUS_PATH: after the loop u is {P(0), A(s)} (the break joins the states)
    static int keptAfterBreak(int[] a, int n) {
        int[] u = a;
        for (int i = 0; i < n; i++) {
            int[] t = new int[2];
            t[0] = i;
            u = t;
            if (i == 2) {
                break;
            }
        }
        return u[0];
    }

    // REJECT AMBIGUOUS_PATH: u is rooted at another allocation before the loop
    static int holdFreshOfOther(int n) {
        int[] u = new int[1];
        int s = 0;
        for (int i = 0; i < n; i++) {
            int[] t = new int[2];
            if (i == 1) {
                u = t;
            }
            t[0] = i;
            s += u[0];
        }
        return s;
    }
}
