// achates-fixture
// source: jvm-spec
// feature: NamesSorryMethod
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// A method named `sorry`, and others that hold the word in some capitalization. `sorry` is a tactic and a term in Lean, and
// the generated modules may not hold it in any capitalization (`docs/naming.md`, "The package" and "Names", rule 1): `sorry` is
// written `so_rry`, `Sorry` is `So_rry`, `SORRY` is `SO_RRY`. No branch, no call.
public final class NamesSorryMethod {
    static int sorry(int a) { return a + 100; }
    static int Sorry(int a) { return a * 5; }
    static long SORRY(long a) { return a - 1L; }
    static int sorrySorry(int a, int b) { return a - b; }
    static int notSorry(int a) { return ~a; }
    static int sorryDiv(int a, int b) { return a / b; }
    static long sorryRem(long a, long b) { return a % b; }
    static int sorry2(int a) { return a >> 2; }
}
