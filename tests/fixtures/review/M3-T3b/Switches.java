// achates-fixture
// source: promoted:review-M3-T3b
// feature: Switches
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:merge-paths, rule:access-paths, rule:fresh-allocations
// method: sameInEveryArm([[II)V
// method: fallThroughMove([[II)V
// method: switchInLoop([[II)V
// bound: k in -2..6
// method: lenSelector([[I[I)I
// method: freshFromArms(I)[I
// method: onlyDefaultLeaves([[II)V
// method: twoArms([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: fallThroughTwo([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: switchInLoopStale([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: maybeNullArm([II)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH, NULL_ELEMENTS
// evidence: none
// covers: rule:merge-paths, rule:null-elements
package review;

// Reviewer fixture (M3-T3b, question 1 of the request: shapes the prototype's generator does not make). The `switch` of docs/ir-spec.md 3.3 has no fall-through: the structurer writes a fall-through with `block` and `break`, and the checker (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// joins the arms at the end of the switch (docs/ownership.md section 4). The arms bind the same slot (`sameInEveryArm`,
// one path at the join) or two (`twoArms`); a fall-through arm moves a fresh array and falls into the arm that writes
// through the moved local (`fallThroughMove`: (P(0), 0) on every arm; `fallThroughTwo`: a third arm binds m[1]); a switch
// inside a loop with `continue` and `break` in its arms (`switchInLoop`, the reborrow remade each pass; `switchInLoopStale`,
// the reborrow made before the loop and covered by an arm's move); the selector reads the length of a parameter's own array
// (`lenSelector`); every arm returns a fresh array (`freshFromArms`); a maybe-null join over three arms is both codes
// (`maybeNullArm`); the arms that return leave only the default's binding at the join (`onlyDefaultLeaves`).
public class Switches {
    // ACCEPT, writes m: every arm binds t to (P(0), 0)
    static void sameInEveryArm(int[][] m, int k) {
        int[] t;
        switch (k & 3) {
            case 0: t = m[0]; break;
            case 1: t = m[0]; break;
            case 2: t = m[0]; break;
            default: t = m[0];
        }
        t[0] = k;
    }

    // REJECT AMBIGUOUS_PATH: the arms bind two slots
    static void twoArms(int[][] m, int k) {
        int[] t;
        switch (k & 1) {
            case 0: t = m[0]; break;
            default: t = m[1];
        }
        t[0] = k;
    }

    // ACCEPT, writes m: case 0 moves a fresh array into m[0] and falls into case 1, which writes through t = (P(0), 0); the default rebinds t to the same slot
    static void fallThroughMove(int[][] m, int k) {
        int[] t = m[0];
        switch (k & 3) {
            case 0:
                t = new int[3];
                m[0] = t;
            case 1:
                t[0] = 7;
                break;
            default:
                t = m[0];
        }
        t[1] = k;
    }

    // REJECT AMBIGUOUS_PATH: case 2 binds m[1], the other arms (P(0), 0)
    static void fallThroughTwo(int[][] m, int k) {
        int[] t = m[0];
        switch (k & 3) {
            case 0:
                t = new int[3];
                m[0] = t;
            case 1:
                t[0] = 7;
                break;
            case 2:
                t = m[1];
                break;
            default:
        }
        t[1] = k;
    }

    // ACCEPT, writes m: a switch inside a loop, a continue from one arm, a break from another; the reborrow is remade each pass
    static void switchInLoop(int[][] m, int k) {
        for (int i = 0; i < k; i++) {
            int[] t = m[i & 1];
            switch (i & 3) {
                case 0:
                    t[0] = i;
                    continue;
                case 1:
                    t = new int[2];
                    m[i & 1] = t;
                    break;
                case 2:
                    break;
                default:
                    t[0] = 3;
            }
            t[1] = i;
        }
    }

    // REJECT AMBIGUOUS_PATH: the reborrow made before the loop is covered by the move in case 0 (m[0] is t's slot) and used in the default arm and after the switch
    static void switchInLoopStale(int[][] m, int k) {
        int[] t = m[0];
        for (int i = 0; i < k; i++) {
            switch (i & 3) {
                case 0:
                    m[0] = new int[2];
                    break;
                default:
                    t[0] = 3;
            }
            t[1] = i;
        }
    }

    // ACCEPT, reads m and a, writes m: the selector reads the length of a parameter's own array
    static int lenSelector(int[][] m, int[] a) {
        switch (a.length & 3) {
            case 0: m[0][0] = 1; return 0;
            case 1: m[1][0] = 1; return 1;
            default: return a.length;
        }
    }

    // ACCEPT, returns fresh: every arm returns a fresh array
    static int[] freshFromArms(int k) {
        switch (k) {
            case 0: return new int[1];
            case 1: return new int[2];
            default: return new int[3];
        }
    }

    // REJECT AMBIGUOUS_PATH and NULL_ELEMENTS: Null, P(0) and A(s) meet at the join
    static int maybeNullArm(int[] a, int k) {
        int[] t = null;
        switch (k) {
            case 0: t = a; break;
            case 1: t = new int[2]; break;
            default:
        }
        return t[0];
    }

    // ACCEPT, writes m: the arms that return send nothing to the join; only the default's t = (P(0), 1) reaches the write
    static void onlyDefaultLeaves(int[][] m, int k) {
        int[] t = m[1];
        switch (k) {
            case 0: m[0][0] = 1; return;
            case 1: t = m[0]; return;
            default: t = m[1];
        }
        t[0] = k;
    }
}
