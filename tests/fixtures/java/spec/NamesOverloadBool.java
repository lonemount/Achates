// achates-fixture
// source: jvm-spec
// feature: NamesOverloadBool
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Overloads whose descriptors hold `Z`: `p(Z)Z`, `p(ZZ)Z`, `p(I)I`, `p(ZI)I` and `r(ZJ)J`, `r(JZ)J` (`docs/naming.md`, "Names",
// "Overloads": the letters `Z`, `I`, `J`; `Bool` is the Lean type of a `Z`, decision D10). The suffix of `p(Z)Z` is `_Z_Z`, of
// `p(ZI)I` it is `_ZI_I`. No branch, no call: the booleans go through `^` and `&`, which javac and ECJ compile without a jump
// (`!a` would be one, `a ^ true` is not).
public final class NamesOverloadBool {
    static boolean p(boolean a) { return a ^ true; }
    static boolean p(boolean a, boolean b) { return a & b; }
    static int p(int a) { return a + 5; }
    static int p(boolean a, int b) { return b * 2; }
    static long r(boolean a, long b) { return b + 1L; }
    static long r(long a, boolean b) { return a - 1L; }
}
