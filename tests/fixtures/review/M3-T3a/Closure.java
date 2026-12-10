// achates-fixture
// source: promoted:review-M3-T3a
// feature: Closure
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models
// method: good(I)I
// method: nullArmGood(I)I
// method: fact(I)I
// bound: n in -3..20
// method: bad(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// covers: rule:null-elements
// method: badRet(I)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// covers: rule:null-elements
// method: cycB(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in 1..40
// covers: rule:null-elements
// method: ownAndDead([[II)I
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: ClosureDriver#run
// covers: rule:params-borrowed
// method: twoDead(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// method: cycA(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in 2..40
// method: nullArmCall(I)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// method: callerOfNullArm(I)I
// verdict: ACCEPT
// evidence: diff+monitor
//
package review;

// Reviewer fixture (M3-T3a, round 2; docs/ownership.md section 8, "Callees", as round 1 changed it). The edges of the closure: a method with a reason of its own is not in S, so a rejected callee adds nothing to its reasons (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// (`ownAndDead` is ALIAS_STORE alone). Since M6-T1a's text (section 4) the tests of `M((A(s)))` in `bad` and `cycB` and the check before `badRet`'s
// `alen` refine their maybe-null locals, so the three callees with a reason of their own are accepted, and with them every caller here
// that was cut through them (`twoDead`, `cycA`, `nullArmCall`, `callerOfNullArm`); the edges now show in `callees` alone: a call in the arm
// of a null test on a `Null` binding (⊥ by a certain branch, not by a throw as in DeadCall.java) is a callee all the same (`nullArmCall` lists `bad`,
// `nullArmGood` lists `good`); a recursive method lists itself. The bounds keep the recursion of the cycle finite (cycB from 1, cycA from 2).
public class Closure {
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

    // ACCEPT (M6-T1a's text): the check.nonnull before the alen refines t; n <= 0 throws on both sides
    static int badRet(int n) {
        int[] t = n > 0 ? new int[1] : null;
        return t.length;
    }

    // REJECT ALIAS_STORE, and nothing else: a reason of its own puts it outside S, so the closure does not look at bad
    static int ownAndDead(int[][] m, int n) {
        m[0] = m[1];
        return bad(n);
    }

    // ACCEPT, callees [bad, badRet] (both accepted since M6-T1a's text)
    static int twoDead(int n) {
        return bad(n) + badRet(n);
    }

    // ACCEPT, callees [cycB]: the cycle is in S* since cycB is accepted
    static int cycA(int n) {
        return n == 0 ? 1 : cycB(n - 1);
    }

    // ACCEPT (M6-T1a's text), callees [cycA]: t is M((A(s))) at the null test, which refines it
    static int cycB(int n) {
        int[] t = null;
        if (n > 1) {
            t = new int[n];
        }
        return t == null ? cycA(n - 1) : t[0];
    }

    // ACCEPT, callees [bad]: the arm is ⊥ (r is Null), the call is a callee all the same
    static int nullArmCall(int n) {
        int[] r = null;
        if (r != null) {
            return bad(n);
        }
        return n;
    }

    // ACCEPT, callees [good], though the call runs in no execution
    static int nullArmGood(int n) {
        int[] r = null;
        if (r != null) {
            return good(n);
        }
        return n;
    }

    // ACCEPT, callees [nullArmCall]
    static int callerOfNullArm(int n) {
        return nullArmCall(n) + 1;
    }

    // ACCEPT, callees [fact]: a recursive call lists the method itself
    static int fact(int n) {
        return n <= 1 ? 1 : n * fact(n - 1);
    }
}

final class ClosureDriver {
    static void run() {
        int[][] m = {{1, 2}, {3, 4}};
        int x = Closure.ownAndDead(m, 0);
        m[1][0] = 7;
        x += m[0][0];
        if (x == 42) {
            System.out.print("");
        }
    }
}
