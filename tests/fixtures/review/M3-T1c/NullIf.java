// achates-fixture
// source: promoted:review-M3-T1c
// feature: NullIf
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: emptyTaken([I)I
// method: emptyFall([I)I
// method: bothReturn([II)I
// bound: n in -3..12
// method: takenReturns([II)I
// bound: n in -3..12
// method: fallReturns([II)I
// bound: n in -3..12
// method: bothGoOn([II)I
// bound: n in -3..12
// method: loopExitNull([I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: len(a) in 1..8
// method: guardChain([I[I[I)I
// method: nullOrEmpty([I)Z
// method: whileNotNull([II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: len(a) in 1..8, n in -3..12
// method: nestedNull([[II)I
// bound: n in -3..12
// method: voidEarlyReturn([II)V
// bound: n in -3..12
// method: voidBothArms([IZ)V
// method: voidLoop([I)V

package review;
// Reviewer fixture (M3-T1c, item 6 of the request: the structurer's negation of a nullcmp, 13.5, and a block that ends with a return without a value). An `if (a == null)` with an empty taken arm (rule 2 negates: the if says notnull), an empty fall arm (rule 3), both arms returning (rule 4: the smaller arm stays inside), one arm returning (rules 5 and 6: the other follows the if), both going on (rule 7), a loop whose exit is a null test, a chain of null guards, a boolean of a null test, a while on a null test, nested null tests on rows, and void methods with early returns, two returning arms and a loop (L8, L20: `return` with no value ends the block, and 13.5's rules read it as not completing normally). The bound is on the parts with an `n` (M3-T4b review).
// Verdicts (from docs/ownership.md, M6-T1a's text; M6-T1e's reviewer step): the lifter lifts all fourteen and the checker accepts them all: `loopExitNull` and `whileNotNull` assign `null` to `a` in the body, so at the loop head `a` is `M((P(0)))`, and the `nullcmp` of the exit refines it before the `alen` of the body (section 4). Their bounds keep the array non-empty, since an empty one never ends the loop. The line numbers moved with this header: expected/*/NullIf.ir.json was written again from the product.
public class NullIf {
    public static int emptyTaken(int[] a) { if (a == null) { } else { return 1; } return 0; }
    public static int emptyFall(int[] a) { if (a != null) { return a.length; } return -1; }
    public static int bothReturn(int[] a, int n) { if (a == null) { return n; } else { return a.length + n; } }
    public static int takenReturns(int[] a, int n) { int r = n; if (a == null) { return -1; } r += a.length; return r; }
    public static int fallReturns(int[] a, int n) { int r = n; if (a != null) { r += a.length; } else { return -2; } return r; }
    public static int bothGoOn(int[] a, int n) { int r; if (a == null) { r = n; } else { r = a.length; } return r + 1; }
    public static int loopExitNull(int[] a) { int k = 0; while (true) { if (a == null) { break; } k += a.length; a = k > 3 ? null : a; } return k; }
    public static int guardChain(int[] a, int[] b, int[] c) { if (a == null) return 1; if (b == null) return 2; if (c == null) return 3; return a.length + b.length + c.length; }
    public static boolean nullOrEmpty(int[] a) { return a == null || a.length == 0; }
    public static int whileNotNull(int[] a, int n) { int k = 0; while (a != null && k < n) { k += a.length; if (k > 5) { a = null; } } return k; }
    public static int nestedNull(int[][] m, int n) { if (m != null) { if (m.length > 0 && m[0] != null) { return m[0].length; } return n; } return -n; }
    public static void voidEarlyReturn(int[] a, int n) { if (a == null) { return; } if (a.length > 0) { a[0] = n; } }
    public static void voidBothArms(int[] a, boolean c) { if (a == null) { return; } else { a[0] = c ? 1 : 2; return; } }
    public static void voidLoop(int[] a) { int i = 0; while (a != null && i < a.length) { a[i] = i; i++; } }
}
