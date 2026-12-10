package review;

// Reviewer helper program (M3-T1a; no fixture marker: the ownership verdict of these methods is M3-T3a's, not this text's).
// Rows that are stored into other rows' places, rows aliased through locals, references returned, a null row stored, and a
// row of a parameter stored into an `Object[]` view of it. Judged by run.sh only: the document the text gives (expected/),
// and the JVM against the interpreter of section 4 with aliased arguments.
public class Alias {
    public static int rows(int[][] g) {
        g[0] = g[1];
        g[0][0] = 5;
        return g[1][0];
    }

    public static int rowAlias(int n) {
        int[][] g = new int[2][2];
        int[] r = g[0];
        r[0] = n;
        return g[0][0] + g[1][0];
    }

    public static int selfRow(int[][] g) {
        g[0][0] = g[1][0];
        g[1] = g[0];
        g[1][0] = 9;
        return g[0][0];
    }

    public static int[] swapRows(int[][] g, int i, int j) {
        int[] t = g[i];
        g[i] = g[j];
        g[j] = t;
        return g[i];
    }

    public static void rowNull(int[][] g, int i, int[] r, boolean c) {
        g[i] = c ? null : r;
    }

    public static int[] retParam(int[] a) {
        return a;
    }

    public static int[] joinRet(boolean c, int[] a) {
        return c ? null : a;
    }

    public static int upcastStore(int[][] m) {
        Object[] o = m;
        o[0] = m[1];
        return o.length;
    }

    public static int[] rowOut(int[][] g, int i, int[] r) {
        return g[i] = r;
    }

    public static int viaView(int[][] m, int i) {
        Object[] o = m;
        Object x = o[i];
        return x == null ? 0 : 1;
    }
}
