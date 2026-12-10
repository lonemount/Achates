// achates-fixture
// source: promoted:review-M3-T3b
// feature: OutlineLoop
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths, rule:fresh-allocations
// method: writeInOutline([[III)V
// bound: k in -2..6
// method: continueInOutline([[III)V
// bound: k in -2..6
// method: allocInOutline([[III)V
// bound: k in -2..6
// method: loopInOutline([[III)V
// bound: k in -2..6
// method: moveInOutline([[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M3-T3b, question 1 of the request: an outline in the middle of a loop). Each method nests 34 `if`s inside a `for`, more than the 32 levels of docs/ir-spec.md V-NEST-1, so the structurer cuts the inner part into an outline whose `outlined` statement stands in the loop's body. The checker judges the outline's body in place (docs/ownership.md section 5), inside every pass of the loop: a write through the reborrow inside the outline (`writeInOutline`); a move inside the outline that covers the reborrow's slot, so the write after the nest is (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// AMBIGUOUS_PATH (`moveInOutline`); a `continue` to the loop from inside the outline after an index increment, whose
// arm does not reach the write after the nest (`continueInOutline`); a fresh array allocated and moved inside the
// outline, the local rewritten and written after the nest (`allocInOutline`); an inner loop inside the outline with a
// labeled `continue` to the outer loop (`loopInOutline`).
public class OutlineLoop {
    // ACCEPT, writes m: the innermost statement writes through the reborrow made at the top of the pass
    static void writeInOutline(int[][] m, int k, int c) {
        for (int i = 0; i < k; i++) {
            int[] t = m[i & 1];
            if (c > 0) { if (c > 1) { if (c > 2) { if (c > 3) { if (c > 4) { if (c > 5) { if (c > 6) { if (c > 7) {
            if (c > 8) { if (c > 9) { if (c > 10) { if (c > 11) { if (c > 12) { if (c > 13) { if (c > 14) { if (c > 15) {
            if (c > 16) { if (c > 17) { if (c > 18) { if (c > 19) { if (c > 20) { if (c > 21) { if (c > 22) { if (c > 23) {
            if (c > 24) { if (c > 25) { if (c > 26) { if (c > 27) { if (c > 28) { if (c > 29) { if (c > 30) { if (c > 31) {
            if (c > 32) { if (c > 33) {
                t[0] = i;
            } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } }
            t[1] = i;
        }
    }

    // REJECT AMBIGUOUS_PATH: the move inside the outline covers t = (P(0), i & 1) (i & 1 may equal 0); the write after the nest is stale
    static void moveInOutline(int[][] m, int k, int c) {
        for (int i = 0; i < k; i++) {
            int[] t = m[i & 1];
            if (c > 0) { if (c > 1) { if (c > 2) { if (c > 3) { if (c > 4) { if (c > 5) { if (c > 6) { if (c > 7) {
            if (c > 8) { if (c > 9) { if (c > 10) { if (c > 11) { if (c > 12) { if (c > 13) { if (c > 14) { if (c > 15) {
            if (c > 16) { if (c > 17) { if (c > 18) { if (c > 19) { if (c > 20) { if (c > 21) { if (c > 22) { if (c > 23) {
            if (c > 24) { if (c > 25) { if (c > 26) { if (c > 27) { if (c > 28) { if (c > 29) { if (c > 30) { if (c > 31) {
            if (c > 32) { if (c > 33) {
                m[0] = new int[2];
            } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } }
            t[1] = i;
        }
    }

    // ACCEPT, writes m: the increment of i ends t's path on the continue arm only, and that arm does not reach the write after the nest
    static void continueInOutline(int[][] m, int k, int c) {
        for (int i = 0; i < k; i++) {
            int[] t = m[i & 1];
            if (c > 0) { if (c > 1) { if (c > 2) { if (c > 3) { if (c > 4) { if (c > 5) { if (c > 6) { if (c > 7) {
            if (c > 8) { if (c > 9) { if (c > 10) { if (c > 11) { if (c > 12) { if (c > 13) { if (c > 14) { if (c > 15) {
            if (c > 16) { if (c > 17) { if (c > 18) { if (c > 19) { if (c > 20) { if (c > 21) { if (c > 22) { if (c > 23) {
            if (c > 24) { if (c > 25) { if (c > 26) { if (c > 27) { if (c > 28) { if (c > 29) { if (c > 30) { if (c > 31) {
            if (c > 32) { if (c > 33) {
                i = i + 1;
                continue;
            } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } }
            t[1] = i;
        }
    }

    // ACCEPT, writes m: the fresh array allocated and moved inside the outline is (P(0), 1) after it, as t = m[1] is on the other arm
    static void allocInOutline(int[][] m, int k, int c) {
        for (int i = 0; i < k; i++) {
            int[] t = m[1];
            if (c > 0) { if (c > 1) { if (c > 2) { if (c > 3) { if (c > 4) { if (c > 5) { if (c > 6) { if (c > 7) {
            if (c > 8) { if (c > 9) { if (c > 10) { if (c > 11) { if (c > 12) { if (c > 13) { if (c > 14) { if (c > 15) {
            if (c > 16) { if (c > 17) { if (c > 18) { if (c > 19) { if (c > 20) { if (c > 21) { if (c > 22) { if (c > 23) {
            if (c > 24) { if (c > 25) { if (c > 26) { if (c > 27) { if (c > 28) { if (c > 29) { if (c > 30) { if (c > 31) {
            if (c > 32) { if (c > 33) {
                t = new int[3];
                m[1] = t;
            } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } }
            t[0] = i;
        }
    }

    // ACCEPT, writes m: an inner loop inside the outline, its own reborrow, and a labeled continue to the outer loop
    static void loopInOutline(int[][] m, int k, int c) {
        outer:
        for (int i = 0; i < k; i++) {
            int[] t = m[1];
            if (c > 0) { if (c > 1) { if (c > 2) { if (c > 3) { if (c > 4) { if (c > 5) { if (c > 6) { if (c > 7) {
            if (c > 8) { if (c > 9) { if (c > 10) { if (c > 11) { if (c > 12) { if (c > 13) { if (c > 14) { if (c > 15) {
            if (c > 16) { if (c > 17) { if (c > 18) { if (c > 19) { if (c > 20) { if (c > 21) { if (c > 22) { if (c > 23) {
            if (c > 24) { if (c > 25) { if (c > 26) { if (c > 27) { if (c > 28) { if (c > 29) { if (c > 30) { if (c > 31) {
            if (c > 32) { if (c > 33) {
                for (int j = 0; j < k; j++) {
                    int[] u = m[0];
                    u[0] = j;
                    if (j > c) {
                        t = m[1];
                        continue outer;
                    }
                }
            } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } }
            t[0] = i;
        }
    }
}
