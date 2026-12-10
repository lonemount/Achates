// achates-fixture
// source: jvm-spec
// feature: NamesOverloadRefused
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: f(I)I
// method: f(F)F
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec;

// The suffix of an overload depends on the document, not on which methods are lifted: "if the document holds more than one
// method with the same class and name (lifted or not), each of the lifted ones gets the suffix" (`docs/naming.md`, "Names",
// "Overloads"). `f(F)F` is refused (`float` arithmetic, `FLOAT`), `f(I)I` is lifted and so is named `f_I_I`, not `f`. The refused
// one has no Lean function. The parts: `f(I)I` accepted, `f(F)F` rejected. No branch, no call.
public final class NamesOverloadRefused {
    static int f(int a) { return a * 9; }
    static float f(float a) { return a + 1.5f; }
}
