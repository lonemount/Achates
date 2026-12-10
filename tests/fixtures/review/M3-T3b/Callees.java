// achates-fixture
// source: promoted:review-M3-T3b
// feature: Callees
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models
// method: callerOk(I)I
// method: callee(JI)J
// method: callerInLoop([II)I
// bound: k in -2..6
// method: caller(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: k in -3..40
// method: rejectedCallee(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: k in -3..40
// covers: rule:null-elements
// method: callerOfCaller(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: k in -3..40
package review;

// Reviewer fixture (M3-T3b, docs/ownership.md section 8, "Callees", through the product's closure). `rejectedCallee` had a reason of its own (until M6-T1a's text); `caller` had none and was cut from S* with the callee's id as the detail, at the line of the call; (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// `callerOfCaller` followed with `caller`'s id. Since M6-T1a's text (section 4) the test refines `rejectedCallee`'s `M((A(s)))`, so all three are
// accepted and the edges show in `callees`; `callerOk` lists an accepted callee; `callerInLoop` calls one from inside a loop and lists it once.
public class Callees {
    // ACCEPT, callees [rejectedCallee] (accepted since M6-T1a's text)
    static int caller(int k) {
        return rejectedCallee(k) + 1;
    }

    // ACCEPT (M6-T1a's text): t is M((A(s))) at the null test, which refines it
    static int rejectedCallee(int k) {
        int[] t = null;
        if (k > 0) {
            t = new int[k];
        }
        return t == null ? 0 : t[0];
    }

    // ACCEPT, callees [caller]
    static int callerOfCaller(int k) {
        return caller(k) * 2;
    }

    // ACCEPT, callees: callee
    static int callerOk(int k) {
        return callee(k, 3) > 0 ? 1 : 0;
    }

    // ACCEPT, hazards division
    static long callee(long l, int k) {
        return l % 7 + k / 2;
    }

    // ACCEPT, reads a, callees: callee, once
    static int callerInLoop(int[] a, int k) {
        int s = 0;
        for (int i = 0; i < k; i++) {
            s += (int) callee(a[0], i) + (int) callee(i, 1);
        }
        return s;
    }
}
