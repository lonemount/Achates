// achates-fixture
// source: jvm-spec
// feature: UnsupFloatParam
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec;

// A `float` or `double` that is only passed through, ignored or returned: no arithmetic. The type of a parameter or of the
// return is what docs/ir-spec.md 7 refuses (`FLOAT:F`, `FLOAT:D`), as well as the `fload` / `freturn` of the body. `ignoreFloat`
// returns an `int` it computed without the `float`, so its one reason is the type of the parameter.
public final class UnsupFloatParam {
    static float passFloat(float x) { return x; }
    static double passDouble(double x) { return x; }
    static int ignoreFloat(int a, float f) { return a; }
    static long ignoreDouble(double d, long b) { return b; }
    static float secondFloat(int a, float f) { return f; }
}
