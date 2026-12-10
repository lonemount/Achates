// achates-fixture
// source: jvm-spec
// feature: NamesUnicode
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Letters and digits of Unicode in names. "What is written at all": ASCII 0x21 to 0x7E and other letters and digits of Unicode
// are written as they are, except the four that a case-insensitive `grep` may take for an ASCII letter (U+0130, U+0131, U+017F,
// U+212A), which are not used here (`docs/naming.md`, "Names", rule 3). Method names hold non-ASCII letters (the parts of the header cannot name them: a selector is ASCII, so the implicit entry judges them, `docs/fixture-format.md` section 4); two
// parameters hold only non-ASCII letters, so the IR's sanitising of variable names (`docs/ir-spec.md` 2.5) gives both `_` and
// it must keep them apart. The source is UTF-8 (`-encoding UTF-8`, `docs/fixture-format.md` section 5). No branch, no call.
public final class NamesUnicode {
    static int größe(int a) { return a + 1000; }
    static long π(long a) { return a * 314L; }
    static int 変換(int a, int b) { return a / b; }
    static int params(int π, int ρ) { return π - 2 * ρ; }
}
