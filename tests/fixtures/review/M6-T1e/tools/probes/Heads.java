// Reviewer probe of review/M6-T1e, round 2 (no fixture marker: run.sh judges it with tools/Check1e.java): F1's repair, the accumulated
// loop head of docs/ownership.md section 5 ("The iteration": h(n+1) = h(n) join h0 join the end of the body and its continues, until
// equal). Each method is a document of its own (tools/docs1e.py one), under javac and ECJ. The lines of expected/heads.txt were derived
// from the text before they were read off; each says why. Round 1's head (h0 join body) alternates on all but keepsArm and contSpin.
package review;

public class Heads {
    // The null arm of a test of a Ref keeps the state (section 5's table), so the first pass, from Ref((P(0))), runs b = d there; the
    // head keeps that pass (b is {P(1), P(2)}) although in the settled head M((P(0))) the arm ends at the check of a Null. So the use of
    // b at the top is AMBIGUOUS_PATH. (Round 1's head drops the first pass and reads ACCEPTED, reads=c; on the JVM the arm never runs:
    // the first pass has a non-null a, and every later one throws at a.length first.)
    public static int keepsArm(int[] a, int[] c, int[] d, int n) {
        int[] b = c;
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += b[0];
            b = c;
            if (a == null) {
                s += a.length;
                b = d;
            }
            if (s > 5) {
                a = null;
            }
        }
        return s;
    }

    // F1's loop inside F1's loop: the inner head settles at M((P(1))) and leaves b Ref((P(1))) by its non-null arm; the outer head
    // settles at M((P(0))). In the judged pass both null arms end at a check of a Null: ACCEPTED, nothing read.
    public static int nestedSpin(int[] a, int[] b) {
        int s = 0;
        while (a == null) {
            while (b == null) {
                s += b.length;
                if (s > 5) {
                    b = null;
                }
            }
            s += a.length;
            if (s > 7) {
                a = null;
            }
        }
        return s;
    }

    // The only back edge is an explicit continue (the end of the body is reached too): from Ref the back edge is M, from M it is
    // unreachable. The head keeps M: ACCEPTED, nothing read.
    public static int spinCont(int[] a) {
        int s = 0;
        while (true) {
            if (a != null) {
                break;
            }
            s += a.length;
            if (s > 5) {
                a = null;
                continue;
            }
            s++;
        }
        return s;
    }

    // A continue of the outer loop from inside an inner loop sends a Null to the outer head (the inner loop's judged pass alone sends
    // it). From M the inner body ends at the check, its exit keeps the Null. ACCEPTED, nothing read. (This one settles under both heads.)
    public static int contSpin(int[] a, int n) {
        int s = 0;
        outer:
        while (a == null) {
            for (int i = 0; i < n; i++) {
                s += a.length;
                if (s > 5) {
                    a = null;
                    continue outer;
                }
            }
            s++;
        }
        return s;
    }

    // Two locals: the first pass refines nothing (both Ref), and its null arms make both M; from there the outer null arm ends at the
    // check. ACCEPTED, nothing read.
    public static int spin2(int[] a, int[] b) {
        int s = 0;
        while (a == null) {
            s += a.length;
            if (b == null) {
                s += b.length;
                a = null;
            }
            if (s > 5) {
                b = null;
            }
        }
        return s;
    }

    // F1's loop in a method that calls itself (section 5.1: its component's rounds use the accumulated heads too): the loop leaves
    // a Ref((P(0))) by its non-null arm, the call passes it, and the method's own Σ is empty. ACCEPTED, nothing read or written.
    public static int recSpin(int[] a, int n) {
        int s = 0;
        while (a == null) {
            s += a.length;
            if (s > 5) {
                a = null;
            }
        }
        if (n > 0) {
            s += recSpin(a, n - 1);
        }
        return s;
    }
}
