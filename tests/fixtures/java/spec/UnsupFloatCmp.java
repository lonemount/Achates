// achates-fixture
// source: jvm-spec
// feature: UnsupFloatCmp
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec;

// `fcmpl`, `fcmpg`, `dcmpl`, `dcmpg` (JVMS 6.5): a `<` and a `>` on `float` locals, and on `double` locals. javac and ECJ write
// `fcmpg` for `<` and `fcmpl` for `>`. The signatures use `int` and `long`, so every reason is the FLOAT of an instruction.
// The `if` and `goto` are translated from M2 (docs/ir-spec.md 7, the M2 groups), so they are no reason; the verdict is FLOAT alone.
public final class UnsupFloatCmp {
    static int cmpFloat(int a, int b) {
        float x = a;
        float y = b;
        return x < y ? 1 : x > y ? 2 : 0;
    }
    static int cmpDouble(long a, long b) {
        double x = a;
        double y = b;
        return x < y ? 1 : x > y ? 2 : 0;
    }
}
