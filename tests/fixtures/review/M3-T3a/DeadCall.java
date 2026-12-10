// achates-fixture
// source: promoted:review-M3-T3a
// feature: DeadCall
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models
// method: good(I)I
// method: liveCall(I)I
// method: afterNpeGood(I)I
// method: bad(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// covers: rule:null-elements
// method: deadArmCall([II)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// method: afterNpe(I)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// method: callerOfDead(I)I
// verdict: ACCEPT
// evidence: diff+monitor
//
package review;

// Reviewer fixture (M3-T3a, questions 7 and 8 of the request). A call in a statement that the analysis reaches only in the
// state ⊥ (after a certain NullPointerException). docs/ownership.md section 8 says `callees` is "the ids of the methods
// that it calls" and that a member of S is accepted only when every callee is in S*, with no word about reachability,
// while section 5 says a statement in ⊥ "contributes no read, no write and no reason" (a callee is none of those) and
// section 9 says the emitter "need not" translate it. The two readings gave `afterNpe` two verdicts while `bad` was rejected: REJECTED with
// UNKNOWN_EXTERNAL (the callees are the calls of the text, as the lifter's closure of docs/ir-spec.md 7.1 counts every
// invokestatic) or ACCEPTED with callees [] (the callees are the reachable calls), and `afterNpeGood` two manifests
// (callees ["review.DeadCall#good(I)I"] or []). This fixture takes the first reading, the text's words and the one under which an emitter
// that does translate a dead statement always has a function to call (the prototype takes the second). Since M6-T1a's text `bad` is accepted (its test refines
// `M((A(s)))`), so `afterNpe`, `deadArmCall` and `callerOfDead` are accepted under both readings, and the reading shows in `callees` alone
// (`afterNpe` lists `bad`; `deadArmCall` makes the call in the dead arm of a null test on a Ref parameter, analysed as it stands).
public class DeadCall {
    // ACCEPT
    static int good(int n) {
        return n + 1;
    }

    // ACCEPT (M6-T1a's text): t is M((A(s))) at the null test, which refines it
    static int bad(int n) {
        int[] t = null;
        if (n > 0) {
            t = new int[n];
        }
        return t == null ? 0 : t[0];
    }

    // ACCEPT, callees [good]
    static int liveCall(int n) {
        return good(n) * 2;
    }

    // ACCEPT, callees [bad]: the call is in the dead arm, which is analysed as it stands
    static int deadArmCall(int[] a, int n) {
        if (a == null) {
            return bad(n);
        }
        return a[0];
    }

    // ACCEPT, callees [bad] under the reading this fixture takes: the call follows a certain
    // NullPointerException (the state ⊥). The prototype gives callees [].
    static int afterNpe(int n) {
        int[] r = null;
        int v = r[0];
        return bad(n) + v;
    }

    // ACCEPT under both readings; the manifests differ in `callees` ([good] or [])
    static int afterNpeGood(int n) {
        int[] r = null;
        int v = r[0];
        return good(n) + v;
    }

    // ACCEPT, callees [afterNpe], under both readings since M6-T1a's text (afterNpe's callee bad is accepted)
    // (the prototype's reading gives afterNpe callees [])
    static int callerOfDead(int n) {
        return afterNpe(n) + 1;
    }
}
