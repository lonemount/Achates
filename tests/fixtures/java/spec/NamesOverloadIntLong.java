// achates-fixture
// source: jvm-spec
// feature: NamesOverloadIntLong
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Two overloads of one name, `f(int)` and `f(long)`. When a document holds more than one method with the same class and name,
// each gets the suffix `_<parameters>_<return>` from its descriptor (`docs/naming.md`, "Names", "Overloads"): `f(I)I` is
// `f_I_I`, `f(J)J` is `f_J_J`. `g` and `h` have no overload and keep their plain names. The two `f` answer differently on
// the same small values (the long one does not wrap at 2^31), so a registry entry that called the other would show. No branch, no call.
public final class NamesOverloadIntLong {
    static int f(int a) { return a * 65536; }
    static long f(long a) { return a * 65536L; }
    static int g(int a) { return a + 1; }
    static long h(long a) { return a - 1L; }
}
