// achates-fixture
// source: promoted:review-M1-T2
// feature: Shared
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

// L1 and 2.5 on javac's slot reuse across scopes. names: slot 3 holds `a` (int), then `a` (long, slots 3 and 4)
// while slot 4 held `b`: the long is a second IR local of type J, named from the LocalVariableTable entry that starts
// after its first store, `a`, taken, so `a_1`; `b` keeps its own local. twice: two variables `a` of one type in one
// slot are one IR local, assigned twice. local: a `boolean` local has `Z` in the LocalVariableTable and is an IR local
// of type I, assigned from the copy of the parameter, and the return goes through toBool. Every method is on one line,
// so every `line` is the method's line. expected/Shared.ir.json is what the lifter must give, byte for byte, with the
// three static methods as entries (the implicit entry of docs/fixture-format.md section 4).
package p;

public class Shared {
    public static long names(int x, long y) { { int a = x; int b = a; x = b; } { long a = y; y = a; } return y + x; }
    public static int twice(int x) { { int a = x; x = a; } { int a = x + 1; x = a; } return x; }
    public static boolean local(boolean p) { boolean b = p; return b; }
}
