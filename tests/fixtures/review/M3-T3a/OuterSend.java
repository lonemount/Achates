// achates-fixture
// source: promoted:review-M3-T3a
// feature: OuterSend
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:merge-paths, rule:access-paths
// method: breakBlockOk([[III)V
// bound: k in -2..6
// method: contOuterOk([[III)V
// bound: k in -2..6
// method: breakBlock([[I[[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: breakBlockNested([[I[[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: contOuter([[I[[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: preAndLoop([[I[[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: loopExit([[I[[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M3-T3a, round 3; docs/ownership.md section 5, "The iteration", the two sentences of round 3). The text now says that every statement of a loop's body sends what it sends in the last pass and in no other, a `break` or `continue` whose target is outside the loop included, and that the states an earlier pass sent to a block or to an (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// outer loop are dropped before the next pass starts. LoopPass.java showed it through the structurer's hoisted
// `return`; this file presses the sentence directly, with the shape of round 2's finding (the head's `s` is a
// parameter's own array in the first pass and two paths after it, so the move into s[0], which kills t = (P(0), 0),
// happens in the first pass only, and the store is AMBIGUOUS_PATH at the fixpoint) and a send whose target is a block
// or a loop outside the loop that the source writes itself: a labeled `break` to an enclosing block (`breakBlock`), the
// same inside an outer loop, where the inner loop's last pass is inside every pass of the outer one and the outer
// loop's passes must not keep the inner loop's earlier sends either (`breakBlockNested`), and a labeled `continue` to
// the outer loop with a statement after the inner loop, so that the structurer cannot make it the inner loop's own exit
// (`contOuter`). In each the first pass sends a stale `t` and the fixpoint sends t = (P(0), 0), the same path the
// target's other incoming state has; the text's reading is AMBIGUOUS_PATH at the store and nothing else, and an
// implementation that keeps an earlier pass's send reports a second AMBIGUOUS_PATH at the use of t after the target
// (the author's prototype before round 3 does, on `breakBlock` and `breakBlockNested`). `preAndLoop` is the other
// edge: a send to the same block from before the loop is not an earlier pass's and is kept, so the use after the block
// joins (P(0), 1) with (P(0), 0) and is reported; an implementation that clears the target's states instead of dropping
// the loop's earlier passes misses it. `loopExit` is a labeled `continue` with no statement after the inner loop: the
// structurer makes it the inner loop's own exit (`break` to the inner loop), so the join at the exit is of the last
// pass alone, as the paragraph already said in round 2. `breakBlockOk` and `contOuterOk` are the accepts of the two
// shapes, with the JVM run against the model.
public class OuterSend {
    // REJECT AMBIGUOUS_PATH at s[0] = g only. The IR is `block 0 { loop 1 { …; s[0] = g; if (c > i) break 0; t = m[0];
    // s = n; … } t = m[0]; } t[0] = 1;`. In the first pass the move kills t and `break 0` sends it stale; at the
    // fixpoint it sends t = (P(0), 0), as the block's end does, so the store after the block is a use of one path.
    static void breakBlock(int[][] m, int[][] n, int c, int k) {
        int[] t = m[0];
        int[][] s = m;
        lbl: {
            for (int i = 0; i < k; i++) {
                int[] g = new int[2];
                s[0] = g;
                if (c > i) {
                    break lbl;
                }
                t = m[0];
                s = n;
            }
            t = m[0];
        }
        t[0] = 1;
    }

    // REJECT AMBIGUOUS_PATH at s[0] = g only: the same block inside an outer loop. The inner loop is iterated again in
    // each pass of the outer one; its first pass's send to the block is dropped in every one of them.
    static void breakBlockNested(int[][] m, int[][] n, int c, int k) {
        int[] t = m[0];
        for (int j = 0; j < k; j++) {
            int[][] s = m;
            lbl: {
                for (int i = 0; i < k; i++) {
                    int[] g = new int[2];
                    s[0] = g;
                    if (c > i) {
                        break lbl;
                    }
                    t = m[0];
                    s = n;
                }
                t = m[0];
            }
            t[0] = j;
        }
    }

    // REJECT AMBIGUOUS_PATH at s[0] = g only. `continue outer` jumps past `t[1] = j`, so its target is outside the
    // inner loop (a block around it or the outer loop's head); the first pass sends t stale, the fixpoint (P(0), 0),
    // which is what the outer head has from before the loop and from the end of its body.
    static void contOuter(int[][] m, int[][] n, int c, int k) {
        int[] t = m[0];
        outer:
        for (int j = 0; j < k; j++) {
            t[0] = j;
            int[][] s = m;
            for (int i = 0; i < k; i++) {
                int[] g = new int[2];
                s[0] = g;
                if (c > i) {
                    continue outer;
                }
                t = m[0];
                s = n;
            }
            t[1] = j;
        }
    }

    // REJECT AMBIGUOUS_PATH at s[0] = g and at t[0] = 1: the send from before the loop (t = (P(0), 1)) is kept and joins
    // the loop's last-pass send and the block's end (both (P(0), 0)), so t is two paths after the block.
    static void preAndLoop(int[][] m, int[][] n, int c, int k) {
        int[] t = m[0];
        int[][] s = m;
        lbl: {
            if (c < 0) {
                t = m[1];
                break lbl;
            }
            for (int i = 0; i < k; i++) {
                int[] g = new int[2];
                s[0] = g;
                if (c > i) {
                    break lbl;
                }
                t = m[0];
                s = n;
            }
            t = m[0];
        }
        t[0] = 1;
    }

    // REJECT AMBIGUOUS_PATH at s[0] = g only. With nothing after the inner loop the structurer makes `continue outer`
    // a break to the inner loop itself: the loop's own exit, the join of its breaks in the last pass.
    static void loopExit(int[][] m, int[][] n, int c, int k) {
        int[] t = m[0];
        outer:
        for (int j = 0; j < k; j++) {
            t[0] = j;
            int[][] s = m;
            for (int i = 0; i < k; i++) {
                int[] g = new int[2];
                s[0] = g;
                if (c > i) {
                    continue outer;
                }
                t = m[0];
                s = n;
            }
        }
    }

    // ACCEPT, writes m: the break to the block sends t = (P(0), 1), as the block's end does
    static void breakBlockOk(int[][] m, int c, int k) {
        int[] t = m[0];
        lbl: {
            for (int i = 0; i < k; i++) {
                if (c > i) {
                    t = m[1];
                    break lbl;
                }
                t[0] = i;
            }
            t = m[1];
        }
        t[0] = k;
    }

    // ACCEPT, writes m: the labeled continue sends t = (P(0), 1) past `t[1] = j`, as the end of the outer body and the
    // state before the outer loop do
    static void contOuterOk(int[][] m, int c, int k) {
        int[] t = m[1];
        outer:
        for (int j = 0; j < k; j++) {
            t[0] = j;
            for (int i = 0; i < k; i++) {
                if (c > i) {
                    t = m[1];
                    continue outer;
                }
                t[0] += i;
            }
            t[1] = j;
            t = m[1];
        }
    }
}
