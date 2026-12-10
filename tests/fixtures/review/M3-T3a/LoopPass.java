// achates-fixture
// source: promoted:review-M3-T3a
// feature: LoopPass
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:merge-paths, rule:access-paths
// method: contSame([[II)V
// bound: k in -2..6
// method: stableRebind([[II)V
// bound: k in -2..6
// method: retInLoop([[I[[III)[I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: storeInLoop([[I[[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: nested([[I[[III)[I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: killInLoop([[I[[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: contRebind([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: breakJoin([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M3-T3a, round 2; docs/ownership.md section 5, "The iteration"). The text pins the order of the analysis: a loop is iterated from the state before it until the head is stable, "the body is then judged once more in that h, and only that pass makes reports", and a nested loop is "iterated again in each pass of the outer one, with the (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// same rule". The step at a store of a fresh array whose slot's array has no usable binding ("nothing") is not monotone,
// so an earlier pass can see a state that the fixpoint does not: here the head's `s` is a parameter's own array in the
// first pass and two paths after it, so the move into s[0] happens in the first pass only. What the first pass sees and
// the fixpoint does not is a reason of another code (`retInLoop`: ALIAS_RETURN of the rewritten g; `storeInLoop`:
// ALIAS_STORE of it) or at another line (`killInLoop`: the kill of t at the move, repaired by the end of the body). The
// text's reading gives AMBIGUOUS_PATH alone, at the store through s; an implementation that reports in every pass gives
// the other code too, and one that iterates an inner loop to its own fixpoint with reports on, inside a pass of the
// outer loop that makes none, gives it for `nested`. This fixture takes the reading in which a report comes only from a
// pass in which every enclosing loop is at its fixpoint (the only one under which "only that pass makes reports" holds
// for the outer loop), and the pins under expected/ carry the lines. `contRebind`, `breakJoin`, `contSame` and
// `stableRebind` pin the rest of the paragraph: the states that a `continue` sends to the head are joined into it, the
// state after a loop is the join of its `break`s, and a local rebound to the same path at the end of every pass is one
// path at the head.
//
// The finding of round 2 (the pins of `retInLoop` and `nested`). The structurer hoists `return g` out of the loop: the
// IR is `block 0 { loop 1 { …; s[0] = g; if (c > i) break 0; s = n; … } return new int[0]; } return g;`, so `return g`
// is judged in the state that the `break 0` sends to the block. By section 5 the `break`, a statement in the loop, "is
// judged with the state that the fixpoint gives it, never with an earlier one", so it sends g = Ref((A(s))) and the
// return is a fresh array: the reasons are AMBIGUOUS_PATH at the store and nothing else. The author's prototype clears
// the states sent to the loop's *own* head and exit before each pass, but accumulates the states sent to a target
// outside the loop over every pass of the iteration, so the first pass's g = Ref((P(0), 0)) reaches the hoisted return
// joined with the fixpoint's, and the prototype reports a second AMBIGUOUS_PATH at the `return`. The pins carry the
// text's lines; the prototype with the sends to an outer target taken from the final pass only gives them (a patched
// copy, docs/reviews/M3-T3a.md, round 2), and on 7,200 random methods of the author's generator the two never differ in
// verdict, only in the reasons of a rejected method, which is what the text's "two implementations that follow it write
// the same set" is about.
public class LoopPass {
    // REJECT AMBIGUOUS_PATH at s[0] = g (s is {P(0), P(1)} at the head). In the first pass s is Ref((P(0))), the store
    // is a move and g becomes Ref((P(0), 0)), so `return g` is ALIAS_RETURN there and nowhere else: not reported.
    static int[] retInLoop(int[][] m, int[][] n, int c, int k) {
        int[][] s = m;
        for (int i = 0; i < k; i++) {
            int[] g = new int[2];
            s[0] = g;
            if (c > i) {
                return g;
            }
            s = n;
        }
        return new int[0];
    }

    // REJECT AMBIGUOUS_PATH at s[0] = g only. In the first pass g is Ref((P(0), 0)) at n[0] = g: ALIAS_STORE there, not
    // reported; at the fixpoint g is Ref((A(s))) and the store into n[0] is a move.
    static void storeInLoop(int[][] m, int[][] n, int c, int k) {
        int[][] s = m;
        for (int i = 0; i < k; i++) {
            int[] g = new int[2];
            s[0] = g;
            n[0] = g;
            s = n;
        }
    }

    // REJECT AMBIGUOUS_PATH at s[0] = g only: the inner loop runs to its own fixpoint inside every pass of the outer one,
    // and its first run (s a parameter's own array, the move, ALIAS_RETURN of g) is inside a pass of the outer loop that
    // makes no report.
    static int[] nested(int[][] m, int[][] n, int c, int k) {
        int[][] s = m;
        for (int i = 0; i < k; i++) {
            for (int j = 0; j < k; j++) {
                int[] g = new int[2];
                s[0] = g;
                if (c > j) {
                    return g;
                }
            }
            s = n;
        }
        return new int[0];
    }

    // REJECT AMBIGUOUS_PATH at s[0] = g only. In the first pass the move covers t's path (P(0), 0) and t is stale at
    // t[0] = 1; t = m[0] at the end of the body gives the head the same path again, so at the fixpoint t is usable there.
    static void killInLoop(int[][] m, int[][] n, int c, int k) {
        int[][] s = m;
        int[] t = m[0];
        for (int i = 0; i < k; i++) {
            int[] g = new int[2];
            s[0] = g;
            t[0] = 1;
            t = m[0];
            s = n;
        }
    }

    // REJECT AMBIGUOUS_PATH: the continue sends t = (P(0), 1) to the head, the end of the body sends (P(0), 0): two paths
    static void contRebind(int[][] m, int k) {
        int[] t = m[0];
        for (int i = 0; i < k; i++) {
            if ((i & 1) == 0) {
                t = m[1];
                continue;
            }
            t[0] = i;
            t = m[0];
        }
    }

    // REJECT AMBIGUOUS_PATH: the state after the loop is the join of its breaks, t = (P(0), 1) and t = (P(0), 0)
    static void breakJoin(int[][] m, int k) {
        int[] t = m[0];
        for (int i = 0; ; i++) {
            if (i > k) {
                t = m[1];
                break;
            }
            if (i == k) {
                break;
            }
        }
        t[0] = k;
    }

    // ACCEPT, writes m: the continue sends t = (P(0), 0) to the head, as the end of the body does
    static void contSame(int[][] m, int k) {
        int[] t = m[0];
        for (int i = 0; i < k; i++) {
            if ((i & 1) == 0) {
                t = m[0];
                continue;
            }
            t[0] = i;
            t = m[0];
        }
    }

    // ACCEPT, writes m: t is rebound to the same path at the end of every pass, so the head has one path
    static void stableRebind(int[][] m, int k) {
        int[] t = m[0];
        for (int i = 0; i < k; i++) {
            t[0] += i;
            t = m[0];
        }
    }
}
