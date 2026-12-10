// achates-fixture
// source: promoted:review-M3-T3b
// feature: Assigned
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths, rule:merge-paths
// method: viaSwitch([[II)V
// method: viaLoopBreak([[II)V
// bound: k in -6..6
// method: viaBothArms([[II)V
// method: viaLoopReturn([[II)I
// bound: k in -2..6
// method: assignedAfterNpe([[I)V
// method: assignedInDeadArm([I[[I)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: loopVarOnlyInLoop([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M3-T3b, question 4 of the request). The checker stops with an IllegalStateException, and no manifest, when a use meets a local with no binding, on the ground that docs/ir-spec.md V-USE-2 forbids it. These methods assign a reference local on every path to its use through the shapes where the analysis's own state is thinner than (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// V-USE-2's paths: a switch whose arms all assign (`viaSwitch`), a `while (true)` left by a `break` after the
// assignment (`viaLoopBreak`), two arms (`viaBothArms`), a loop whose exits are a `return` and a `break` after the
// assignment (`viaLoopReturn`), the state ⊥ after a certain NullPointerException on one arm (`assignedAfterNpe`: the
// local is assigned on that arm too, in ⊥, and the join takes the live arm's binding), and the dead arm of a null test on
// a Ref parameter (`assignedInDeadArm`: both arms are analysed, two paths). `loopVarOnlyInLoop` is the join at the head
// of a reborrow made before a loop and remade in it, sent by the loop's exit to a write after it.
public class Assigned {
    // ACCEPT, writes m
    static void viaSwitch(int[][] m, int k) {
        int[] t;
        switch (k & 1) {
            case 0: t = m[0]; break;
            default: t = m[0];
        }
        t[0] = 1;
    }

    // ACCEPT, writes m: the loop has no exit but the break after the assignment
    static void viaLoopBreak(int[][] m, int k) {
        int[] t;
        while (true) {
            t = m[0];
            if (k > 0) {
                break;
            }
            k++;
        }
        t[0] = 1;
    }

    // ACCEPT, writes m
    static void viaBothArms(int[][] m, int k) {
        int[] t;
        if (k > 0) {
            t = m[0];
        } else {
            t = m[0];
            t[1] = 2;
        }
        t[0] = 1;
    }

    // ACCEPT, reads m: the loop is left by a return before the assignment or a break after it; the read after the loop sees (P(0), i & 1) from the break alone
    static int viaLoopReturn(int[][] m, int k) {
        int[] t;
        for (int i = 0; ; i++) {
            if (i >= k) {
                return 0;
            }
            t = m[i & 1];
            if (t.length > 1) {
                break;
            }
        }
        return t[0];
    }

    // REJECT AMBIGUOUS_PATH: the dead arm of the null test binds m[1], the live one m[0]
    static void assignedInDeadArm(int[] a, int[][] m) {
        int[] t;
        if (a == null) {
            t = m[1];
        } else {
            t = m[0];
        }
        t[0] = 1;
    }

    // ACCEPT, writes m: the then arm throws at r[0] (r is Null), so its assignment of t is in ⊥ and the join is the else arm's (P(0), 0)
    static void assignedAfterNpe(int[][] m) {
        int[] r = null;
        int[] t;
        if (m.length > 3) {
            int v = r[0];
            t = m[1];
            t[0] = v;
        } else {
            t = m[0];
        }
        t[0] = 2;
    }

    // REJECT AMBIGUOUS_PATH: t is (P(0), 0) before the loop and (P(0), i & 1) at the end of the body; the exit sends the join to the write after the loop
    static void loopVarOnlyInLoop(int[][] m, int k) {
        int[] t = m[0];
        for (int i = 0; i < k; i++) {
            t = m[i & 1];
            t[0] = i;
        }
        t[1] = 1;
    }
}
