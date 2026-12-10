// achates-fixture
// source: jvm-spec
// feature: NamesFourWordRepeat
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// More than one occurrence of the four words in one name, side by side or with other words between. "A `_` goes after the second
// character of each occurrence" (`docs/naming.md`, "Names", rule 1), so `unsafeunsafe` is `un_safeun_safe`, and
// `unsafeSorryAxiom` has three. A name that holds all four is `sorryAxiomUnsafeImplemented_by`. No branch, no call.
public final class NamesFourWordRepeat {
    static int unsafeunsafe(int a) { return a + 1; }
    static int sorrysorry(int a) { return a + 2; }
    static int axiomaxiom(int a) { return a + 3; }
    static int unsafeSorryAxiom(int a, int b) { return a - b; }
    static int sorryAxiomUnsafeImplemented_by(int a, int b) { return a * b; }
    static int UnsafeUNSAFEunsafe(int a) { return a ^ 6; }
    static long implemented_byImplemented_by(long a) { return a * 3L; }
}
