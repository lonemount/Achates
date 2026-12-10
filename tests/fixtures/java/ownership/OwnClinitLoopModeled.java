// achates-fixture
// source: ownership-rule
// feature: OwnClinitLoopModeled
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: read(I)I

package ownership;

// The catalog planned this as an accept ("a loop calling `Math.abs`"). L38.3 allows neither: a branch target must be after its branch,
// so a loop is outside the closed list, and so is any call, `Math.abs` too (docs/ir-spec.md L38.3; `plan/M5-tasks.md` names this entry
// among the two that the acyclic rule refuses). `read` returns a cell of the table, and the reader is judged: `CLINIT_SIDE_EFFECT`.
public final class OwnClinitLoopModeled {
    static final int[] T = new int[8];

    static {
        for (int i = 0; i < T.length; i++) {
            T[i] = Math.abs(i - 4);
        }
    }

    static int read(int i) { return T[i]; }
}
