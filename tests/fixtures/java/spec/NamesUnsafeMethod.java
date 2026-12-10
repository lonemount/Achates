// achates-fixture
// source: jvm-spec
// feature: NamesUnsafeMethod
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Method names that hold `unsafe` in some capitalization. Generated Lean holds none of the four words (`sorry`, `axiom`,
// `implemented_by`, `unsafe`) in any capitalization, so a `_` goes after the second character of each occurrence in the Lean
// name (`docs/naming.md`, "Names", rule 1): `unsafe` is `un_safe`, `getUnsafe` is `getUn_safe`. The id in the registry keeps the
// exact name (written with `\x75`). No branch, no call.
public final class NamesUnsafeMethod {
    static int unsafe(int a) { return a * 3; }
    static int unsafeAdd(int a, int b) { return a + b; }
    static int getUnsafe(int a) { return a - 9; }
    static int Unsafe(int a) { return a ^ 0x2A; }
    static long UNSAFE(long a) { return a << 3; }
    static int isUnsafe(int a, int b) { return a / b; }
    static int myUnsafeHelper(int a, int b) { return a % b; }
    static int unsafeUnsafe(int a) { return -a; }
}
