// achates-fixture
// source: jvm-spec
// feature: ExitReturn
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// ireturn and lreturn: the returned value comes from a parameter, a constant, a local and an expression, for int, long and
// boolean (a boolean is returned with ireturn).
public final class ExitReturn {
    static int retParam(int x) { return x; }
    static int retConst() { return 42; }
    static int retExpr(int x, int y) { return x * y + 1; }
    static int retLocal(int x) { int t = x + 1; return t; }
    static long retParamL(long x) { return x; }
    static long retConstL() { return 42L; }
    static long retExprL(long x, long y) { return x * y + 1L; }
    static long retLocalL(long x) { long t = x + 1; return t; }
    static boolean retBool(boolean b) { return b; }
    static int retSecond(int x, int y) { return y; }
    static long retSecondL(long x, long y) { return y; }
    static int retIntOfLong(long x, int y) { return y; }
    static long retLongOfInt(int x, long y) { return y; }
}
