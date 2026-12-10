// achates-fixture
// source: jvm-spec
// feature: BoolParamReturn
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// boolean parameters and returns at the descriptor boundary (D10): a boolean is an int 0 or 1 inside the method and a Lean Bool
// outside. The methods only pass booleans through; no branch is needed for that. Z sits beside int and long parameters.
public final class BoolParamReturn {
    static boolean id(boolean b) { return b; }
    static boolean second(boolean a, boolean b) { return b; }
    static boolean viaLocal(boolean b) { boolean c = b; return c; }
    static boolean constTrue() { return true; }
    static boolean constFalse() { return false; }
    static boolean pick(int x, boolean b, long y) { return b; }
    static int ignoreBool(boolean b, int x) { return x; }
    static long ignoreBoolL(long x, boolean b) { return x; }
    static boolean overwrite(boolean a, boolean b) { a = b; b = true; return a; }
}
