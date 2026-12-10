// achates-fixture
// source: promoted:review-M1-T1a
// feature: Names
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package review;

// Reviewer fixture (M1-T1a): the naming scheme of section 2.5. `sup` has a local whose debug name
// is one supplementary-plane scalar (U+1D465, two UTF-16 units) and one named `$`: the expected
// document reads "character" as a Unicode scalar value, giving `_` and `__1` (a UTF-16 reading would
// give `__` and `_`). `clash` has a parameter named like the first temporary; `bz` has one named
// like the copy of its Z parameter. Every method is on one line.
public class Names {
    public static int sup(int a) { int 𝑥 = a + 1; int $ = 𝑥 * 2; return $; }
    public static int clash(int t1, int p_1) { return t1++ + p_1; }
    public static boolean bz(boolean p, int p_1) { return p; }
}
