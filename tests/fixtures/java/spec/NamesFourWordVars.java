// achates-fixture
// source: jvm-spec
// feature: NamesFourWordVars
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Parameters and locals that hold one of the four words (`docs/naming.md`, "Names", rule 1 applies to variables too). The
// divisions and the locals make the names appear in the text of the model. No branch, no call.
public final class NamesFourWordVars {
    static int divSorry(int sorry, int unsafe) { return sorry / unsafe; }
    static int remAxiom(int axiom, int implemented_by) { return axiom % implemented_by; }
    static int fourParams(int sorry, int unsafe, int axiom, int implemented_by) {
        return sorry - 2 * unsafe + 3 * axiom - 4 * implemented_by;
    }
    static long locals(long a, long b) {
        long sorry = a * 3L;
        long unsafe = b - sorry;
        long Axiom = sorry ^ unsafe;
        return Axiom + a;
    }
    static int camel(int unsafeSorry, int getUnsafe) { return unsafeSorry * 5 - getUnsafe; }
    static int upper(int SORRY, int UNSAFE) { return SORRY + UNSAFE * 2; }
}
