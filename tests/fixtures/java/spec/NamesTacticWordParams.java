// achates-fixture
// source: jvm-spec
// feature: NamesTacticWordParams
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// The tactic words of Lean (`simp`, `exact`, `omega`, ...) are in the token table too, not only the words of terms
// (`docs/naming.md`, "Names", rule 2: the table is `lean-reserved.txt`, compared with the installed Lean). Parameters and locals
// with these names must be quoted like `end` and `fun`. No branch, no call.
public final class NamesTacticWordParams {
    static int simpExact(int simp, int exact) { return simp - 3 * exact; }
    static int introOmega(int intro, int omega) { return intro * 5 + omega; }
    static int decideRfl(int decide, int rfl) { return (decide ^ rfl) - rfl; }
    static long applyTrivial(long apply, long trivial) { return apply - trivial * 7L; }
    static int rwCases(int rw, int cases) { return rw + 2 * cases; }
    static int inductionSplit(int induction, int split) {
        int skip = induction * 2;
        return skip - split;
    }
    static int divSimp(int simp, int omega) { return simp / omega; }
    static long remDecide(long decide, long exact) { return decide % exact; }
}
