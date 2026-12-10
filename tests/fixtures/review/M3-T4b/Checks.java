// achates-fixture
// source: promoted:review-M3-T4b
// feature: Checks
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:null-elements
// method: deadRead(I)I
// method: deadStore(I)I
// method: deadRowStore(I)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN:aastore
// evidence: none
// method: deadAllocUse(I)I
// method: deadArm([I)I
// method: deadArmStore([II)V
// method: newsize(I)I
// bound: n in -2..40
// method: newsizeTwo(II)I
// bound: n in -2..8, m in -2..8
// method: idxThenDiv([III)I
// method: divThenIdx([III)I
// method: idxOfIdx([I[II)I
// method: sizeFromElem([II)I
// bound: elem(a) in -2..40
// method: nestedChecks([[III)I
// method: storeChecks([[IIII)V
// method: lenOfNullDead(I)I

package review;
// Reviewer fixture (M3-T4b, docs/naming.md "Statements" and "An unreachable statement"; docs/ir-spec.md section 5). Every check is one
// step in the order of the array, so the exception a run throws is the first check's: two index checks then a divisor (idxThenDiv), a
// divisor then an index (divThenIdx), an index that is itself an element read (idxOfIdx), a count that is an element (sizeFromElem),
// the checks of a two-step path (nestedChecks) and of a store (storeChecks), a negative count of newarray and of the second dimension of
// multianewarray (newsize, newsizeTwo). A statement in the unreachable state has no entry in the resolution and is written over the
// local's own value: a read, a store, a store of a row and an allocation after a certain NullPointerException (deadRead, deadStore,
// deadAllocUse, lenOfNullDead), and a read and a store in the dead arm of a null test on a parameter (deadArm, deadArmStore). A store of a
// row through a local of the type `null` (deadRowStore) is the lifter's refusal, docs/ir-spec.md L22 (step 3): the element type of a
// `null` is not known, so the `aastore` is UNSUPPORTED_INSN; the emitter never sees it.
public class Checks {
    static int deadRead(int c) { int[] t = null; return t[0] + c; }
    static int deadStore(int c) { int[] t = null; t[0] = c; return c; }
    static void deadRowStore(int c) { int[][] g = null; g[0] = new int[1]; }
    static int deadAllocUse(int c) { int[] t = null; int x = t[0]; int[] u = new int[2]; u[0] = x; return u[0]; }
    static int deadArm(int[] a) { if (a == null) { return a[0]; } return a.length; }
    static void deadArmStore(int[] a, int v) { if (a == null) { a[0] = v; } else { a[0] = -v; } }
    static int newsize(int n) { int[] t = new int[n]; return t.length; }
    static int newsizeTwo(int n, int m) { int[][] g = new int[n][m]; return g.length * 10 + g[0].length; }
    static int idxThenDiv(int[] a, int i, int d) { return a[i] / d; }
    static int divThenIdx(int[] a, int i, int d) { int q = i / d; return a[q]; }
    static int idxOfIdx(int[] a, int[] b, int i) { return a[b[i]]; }
    static int sizeFromElem(int[] a, int i) { int[] t = new int[a[i]]; return t.length; }
    static int nestedChecks(int[][] m, int i, int j) { return m[i][j]; }
    static void storeChecks(int[][] m, int i, int j, int d) { m[i][j] = 7 / d; }
    static int lenOfNullDead(int c) { int[] t = null; int x = t[0]; return t.length + x + c; }
}
