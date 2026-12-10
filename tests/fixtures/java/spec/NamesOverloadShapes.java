// achates-fixture
// source: jvm-spec
// feature: NamesOverloadShapes
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Overloads that differ in the number and the types of their parameters and in their return type: `add()I` (no parameters:
// the suffix is `__I`), `add(I)I`, `add(II)I`, `add(IJ)J`, `add(JI)J`, `add(JJ)J` (`docs/naming.md`, "Names", "Overloads": the
// letters `I`, `J`, `Z`). `swap(II)I` and `swap(JJ)I` differ in the parameters only, with the same return type. No branch, no call.
public final class NamesOverloadShapes {
    static int add() { return 42; }
    static int add(int a) { return a + 1; }
    static int add(int a, int b) { return a + b; }
    static long add(int a, long b) { return a - b; }
    static long add(long a, int b) { return a * b; }
    static long add(long a, long b) { return a ^ b; }
    static int swap(int a, int b) { return a - b; }
    static int swap(long a, long b) { return (int) (a - b); }
}
