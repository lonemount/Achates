// achates-fixture
// source: promoted:review-M1-S1
// feature: Mixed
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// method: add(II)I
// method: scaled(JI)J
// method: viaHelper(I)I
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: inst(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
package review;

// Reviewer fixture (M1-S1): one document with lifted and refused methods, selected by method parts (docs/fixture-format.md
// section 4): the goldens must hold the bodies and the refusal records in id order, the Lean package must build with the
// refused methods listed as comments only, and the unselected `other` must not appear anywhere. `viaHelper`: see below.
public class Mixed {
    public static int add(int a, int b) { return a + b; }
    public static long scaled(long a, int k) { return a * k; }
    public static int viaHelper(int a) { return Helper.twice(a); }
    public int inst(int a) { return a; }
    public static int other(int a) { return a / 0; }
}

final class Helper {
    static int twice(int a) { return a * 2; }
}

// `viaHelper` (since M2-T2c) is lifted (a call, L19; its part is of milestone M2) and the document holds its callee
// `Helper#twice` as a record of the closure (docs/testing.md section 3), which the M1-S1 judge reads like any
// straight-line method; before, the call was `UNSUPPORTED_INSN:invokestatic at 1` and the helper class appeared nowhere.
// This comment is below the classes so that the methods' lines, which the goldens pin, stay where they are.
