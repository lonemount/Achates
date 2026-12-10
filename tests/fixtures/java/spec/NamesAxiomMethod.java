// achates-fixture
// source: jvm-spec
// feature: NamesAxiomMethod
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Method names that hold `axiom` or `implemented_by` (two of the four words that generated Lean may not hold, any
// capitalization; `docs/naming.md`, "Names", rule 1). `axiom` is also a keyword of Lean. `implementedBy` has no underscore and
// is not the word, so its name is written as it is. No branch, no call.
public final class NamesAxiomMethod {
    static int axiom(int a) { return a + 1; }
    static int Axiom(int a) { return a + 2; }
    static int AXIOM(int a) { return a + 3; }
    static int anAxiomOf(int a, int b) { return a - b; }
    static int implemented_by(int a) { return a * 7; }
    static int Implemented_By(int a) { return a * 11; }
    static int implementedBy(int a) { return a * 13; }
    static int axiomDiv(int a, int b) { return a / b; }
    static long implemented_by_rem(long a, long b) { return a % b; }
}
