// achates-fixture
// source: jvm-spec
// feature: NamesOverloadKeyword
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Overloads of names that are special in Lean (`docs/naming.md`, "Names", "Overloads" with rules 1 and 2). `end(I)I` and
// `end(J)J` get a suffix, and the name they end up with must build, answer and keep the registry id `spec.NamesOverloadKeyword#end(I)I`;
// `match(I)I` has no overload and is written between guillemets. The same for the four words: `unsafe` and `sorry` overloaded.
// What the emitter writes for the combination (the suffix, the quoting, the `_` of rule 1) is its own business; the
// fixture asks that the model agrees with the JVM. No branch, no call.
public final class NamesOverloadKeyword {
    static int end(int a) { return a + 1; }
    static long end(long a) { return a + 2L; }
    static int fun(int a) { return a * 2; }
    static long fun(long a, int b) { return a * b; }
    static int match(int a) { return a - 1; }
    static int unsafe(int a) { return a * 3; }
    static long unsafe(long a) { return a * 5L; }
    static int sorry(int a) { return a ^ 1; }
    static long sorry(long a, int b) { return a ^ b; }
}
