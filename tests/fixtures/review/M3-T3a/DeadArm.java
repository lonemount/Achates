// achates-fixture
// source: promoted:review-M3-T3a
// feature: DeadArm
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params
// method: nullTest([I)I
// method: moveBothArms([[I[I)V
// method: deadReturnArm([I[I)I
// method: deadArmWrites([I[I)V
// method: nullOfNull(I)I
// method: moveInDeadArm([[I[I)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: nullStoreDead([[I[I)V
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements
// method: defensive([I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: nullAfterAssign([II)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// covers: rule:null-elements
// method: deadNullReturn([I)[I
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements
package review;

// Reviewer fixture (M3-T3a, question 5 of the request: the arm of a null test on a Ref parameter, analysed "as it
// stands", docs/ownership.md sections 5 and 12). The dead arm runs in no execution that satisfies A, but its statements
// keep their bindings and join the live arm's: a move in the dead arm alone gives the fresh local two paths
// (`moveInDeadArm`), the same move in both arms one (`moveBothArms`); a null stored or returned there is NULL_ELEMENTS
// (`nullStoreDead`, `deadNullReturn`); the defensive allocation is AMBIGUOUS_PATH (`defensive`); and a write in the
// dead arm is in `writes` (`deadArmWrites`: writes [b], and the differential run sees b unchanged, which the summary
// allows). The arm of a test on a `Null` binding is unreachable (`nullOfNull`: the then arm is ⊥, and the method returns n).
public class DeadArm {
    // ACCEPT: the null test of a Ref is kept; the arm that returns -1 is analysed and harmless
    static int nullTest(int[] a) {
        if (a == null) {
            return -1;
        }
        return a.length;
    }

    // REJECT AMBIGUOUS_PATH: t is {A(s), (P(0), 0)} at the join
    static void moveInDeadArm(int[][] m, int[] a) {
        int[] t = new int[2];
        if (a == null) {
            m[0] = t;
        }
        t[0] = 1;
    }

    // ACCEPT, writes m: the same move in both arms gives t one path
    static void moveBothArms(int[][] m, int[] a) {
        int[] t = new int[2];
        if (a == null) {
            m[0] = t;
        } else {
            m[0] = t;
        }
        t[0] = 1;
    }

    // REJECT NULL_ELEMENTS: a null stored in the dead arm
    static void nullStoreDead(int[][] m, int[] a) {
        if (a == null) {
            m[0] = null;
        }
    }

    // REJECT AMBIGUOUS_PATH: a is {P(0), A(s)} after the join
    static int defensive(int[] a) {
        if (a == null) {
            a = new int[1];
        }
        return a[0];
    }

    // ACCEPT: the else arm is the arm in which a is null; it reads b
    static int deadReturnArm(int[] a, int[] b) {
        if (a != null) {
            return a[0];
        }
        return b[0];
    }

    // ACCEPT, writes b: the write in the dead arm is a write of the summary
    static void deadArmWrites(int[] a, int[] b) {
        if (a == null) {
            b[0] = 1;
        }
    }

    // ACCEPT (M6-T1a's text): a is M((P(0))) at the null test, which refines it
    static int nullAfterAssign(int[] a, int n) {
        if (n > 0) {
            a = null;
        }
        if (a == null) {
            return 0;
        }
        return a[0];
    }

    // REJECT NULL_ELEMENTS: null returned in the dead arm
    static int[] deadNullReturn(int[] a) {
        if (a == null) {
            return null;
        }
        return new int[a.length];
    }

    // ACCEPT: t is Null, the then arm is ⊥
    static int nullOfNull(int n) {
        int[] t = null;
        if (t != null) {
            return t[0];
        }
        return n;
    }
}
