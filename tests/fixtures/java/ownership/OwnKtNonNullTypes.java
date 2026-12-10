// achates-fixture
// source: ownership-rule
// feature: OwnKtNonNullTypes
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:callee-models
// method: sumTwo
// method: addInto
// method: rowSum
// method: setRowCell
// method: duplicate
// method: totalOfCopy

package ownership;

// Java twin of the Kotlin file: the same code with no `null` test, since the parameters are assumed non-null (`nonnull(p)`). Java
// has no intrinsics in front of the body, and the Kotlin file has `check.nonnull` there: both are accepted, and the model of the two
// is the same up to that statement.
public final class OwnKtNonNullTypes {
    static int sumTwo(int[] a, int[] b) {
        int s = 0;
        for (int x : a) s += x;
        for (int y : b) s += y;
        return s;
    }

    static void addInto(int[] dst, int[] src) {
        int i = 0;
        while (i < dst.length && i < src.length) {
            dst[i] = dst[i] + src[i];
            i++;
        }
    }

    static int rowSum(int[][] m, int i) {
        int s = 0;
        for (int x : m[i]) s += x;
        return s;
    }

    static void setRowCell(int[][] m, int i, int j, int v) {
        m[i][j] = v;
    }

    static int[] duplicate(int[] a) {
        int[] r = new int[a.length];
        int i = 0;
        while (i < a.length) {
            r[i] = a[i];
            i++;
        }
        return r;
    }

    static int totalOfCopy(int[] a) {
        int[] c = duplicate(a);
        int s = 0;
        for (int x : c) s += x;
        return s;
    }
}
