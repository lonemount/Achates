// achates-fixture
// source: promoted:review-M3-T3a
// feature: JoinLen
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths
// method: twoParams([[I[I[II)V
// method: threeWay([[I[I[II)V
// method: sameParam([[I[I[II)V
// method: lenOfParamInLoop([[I[II)V
// bound: n in -2..6
// method: loopRebind([[I[I[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: rowArm([[I[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: usedAfter([[I[I[II)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: deadRebind([[I[I[I)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: swapBefore([[I[I[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: freshArm([[I[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M3-T3a, question 2 of the request: "another way for a path's meaning to change that no statement of the method names"). The rule of docs/ownership.md section 4, "Index expressions", admits `alen(x)` in the index of a (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// path when x is `Ref((P(k)))` *where the path is made*, and event 1 ends the path when x is assigned *afterwards*. A join
// changes x's binding without an assignment after the path was made: in `twoParams`, both arms make t = m[x.length & 1]
// with x a parameter's own array, so t is the one path (P(0), alen(x) & 1) at the join and the method is ACCEPTED, while x
// is {P(1), P(2)} there. The value model is right (x holds a or b, and alen(x) is read where t is used), so this is an
// accept; what it pins is section 9's "A path is read where it is used": the emitter must take alen(x) from the local x's
// value at the store, although x has no usable binding and no resolution entry there (x is not a use of that statement).
// An emitter that resolves alen(x) through a static binding, or drops `x = b` because x is never used again, writes
// m[a.length & 1] in both arms and fails this fixture on any input with a.length & 1 != b.length & 1.
// The rejects show the rule's edge: the same rebinding before the path (`swapBefore`, `deadRebind`), in a loop
// (`loopRebind`), to a row or a fresh array (`rowArm`, `freshArm`), or a use of x after the join (`usedAfter`), is
// AMBIGUOUS_PATH, because x is unusable where the path is made or x itself is used.
public class JoinLen {
    // ACCEPT, writes m: at the join t is one path and x is two
    static void twoParams(int[][] m, int[] a, int[] b, int c) {
        int[] x = a;
        int[] t;
        if ((c & 1) == 0) {
            t = m[x.length & 1];
        } else {
            x = b;
            t = m[x.length & 1];
        }
        t[0] = 7;
    }

    // ACCEPT, writes m: the same through a switch with three arms
    static void threeWay(int[][] m, int[] a, int[] b, int c) {
        int[] x = a;
        int[] t;
        switch (c & 3) {
            case 0:
                t = m[x.length & 1];
                break;
            case 1:
                x = b;
                t = m[x.length & 1];
                break;
            default:
                x = b;
                t = m[(x.length & 1)];
                break;
        }
        t[0] = 7;
    }

    // ACCEPT, writes m: x is rebound to the same parameter in both arms (one path for x too)
    static void sameParam(int[][] m, int[] a, int[] b, int c) {
        int[] x = b;
        int[] t;
        if ((c & 1) == 0) {
            x = a;
            t = m[x.length & 1];
        } else {
            x = a;
            t = m[x.length & 1];
        }
        t[0] = 7;
    }

    // ACCEPT, writes m: alen of a parameter's own array in a loop-carried path, the parameter never assigned
    static void lenOfParamInLoop(int[][] m, int[] a, int n) {
        for (int k = 0; k < n; k++) {
            int[] t = m[a.length & 1];
            t[0] = k;
        }
    }

    // REJECT AMBIGUOUS_PATH: at the head x is {P(1), P(2)}, so t is stale from the start
    static void loopRebind(int[][] m, int[] a, int[] b, int n) {
        int[] x = a;
        for (int k = 0; k < n; k++) {
            int[] t = m[x.length & 1];
            t[0] = k;
            x = b;
        }
    }

    // REJECT AMBIGUOUS_PATH: in one arm x is a row, not a parameter's own array
    static void rowArm(int[][] m, int[] a, int c) {
        int[] x = a;
        int[] t;
        if ((c & 1) == 0) {
            t = m[x.length & 1];
        } else {
            x = m[0];
            t = m[x.length & 1];
        }
        t[0] = 7;
    }

    // REJECT AMBIGUOUS_PATH: x is used (alen) after the join, where it has two paths
    static int usedAfter(int[][] m, int[] a, int[] b, int c) {
        int[] x = a;
        int[] t;
        if ((c & 1) == 0) {
            t = m[x.length & 1];
        } else {
            x = b;
            t = m[x.length & 1];
        }
        t[0] = 7;
        return x.length;
    }

    // REJECT AMBIGUOUS_PATH: the defensive rebinding joins before the path is made
    static void deadRebind(int[][] m, int[] a, int[] b) {
        if (a == null) {
            a = b;
        }
        int[] t = m[a.length & 1];
        t[0] = 7;
    }

    // REJECT AMBIGUOUS_PATH: the swap joins before the path is made
    static void swapBefore(int[][] m, int[] a, int[] b, int c) {
        if ((c & 1) == 0) {
            int[] s = a;
            a = b;
            b = s;
        }
        int[] t = m[a.length & 1];
        t[0] = 1;
    }

    // REJECT AMBIGUOUS_PATH: in one arm x is a fresh array
    static void freshArm(int[][] m, int[] a, int c) {
        int[] x = a;
        int[] t;
        if ((c & 1) == 0) {
            t = m[x.length & 1];
        } else {
            x = new int[3];
            t = m[x.length & 1];
        }
        t[0] = 7;
    }
}
