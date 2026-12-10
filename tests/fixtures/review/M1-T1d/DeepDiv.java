// achates-fixture
// source: promoted:review-M1-T1d
// feature: DeepDiv
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

// L13 against L4 and V-DIV-1 on javac shapes: the stores of L13 come at the instruction that pops the operand,
// before that instruction's `check.divisor`, and the check tests the divisor as it then stands. divDeep: the
// divisor is depth 64, so `t1 := d; check.divisor(load t1); idiv(a, load t1)`. deepDiv: only the dividend is deep,
// so `t1 := a; check.divisor(b); idiv(load t1, b)` (stores first, always). bothDeep: both stored, left first, the
// check on `load t2`. innerDiv: a division inside the deep divisor was checked when it was lifted, and the store
// of the whole tree passes V-DIV-1. dupDiv: `(y = d) / y` stores the same tree twice (y by `istore`, t1 by L13).
// remDeep: the same for `lrem` on `long`. divPost: after L13 the quotient reads `t1`, not `b`, so `b++` forces no
// L3 store of it; divDeepDividendPost: L3 stores the quotient `idiv(load t1, load b)` before `b++`, after L13
// stored its dividend. expected/DeepDiv.ir.json is derived from the spec by tools/Depth.java.
package p;

public class DeepDiv {
    public static int divDeep(int a, int b) { return a / (- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - b); }
    public static int deepDiv(int a, int b) { return (- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - a) / b; }
    public static int bothDeep(int a, int b) { return (- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - a) / (- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - b); }
    public static int innerDiv(int a, int b, int c) { return c / (- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - (a / b)); }
    public static int dupDiv(int x) { int y; return (y = - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - x) / y; }
    public static long remDeep(long a, long b) { return a % (- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - b); }
    public static int divPost(int a, int b) { return a / (- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - b) + b++; }
    public static int divDeepDividendPost(int a, int b) { return (- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - a) / b + b++; }
}
