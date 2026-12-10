package adv;

public class Adv1 {
    static void chain(int[][] m, int n) {
        for (int i = 0; i < m.length; i++) {
            int[] r = new int[n];
            r[0] = i;
            m[i] = r;
            r[1] = 7;
        }
    }

    static int alias(int[][] m) {
        int[] t = m[0];
        int[] u = t;
        u[0] = 5;
        return t[0] + u[0];
    }

    static void deep3(int[][][] g, int i, int j, int k, int v) {
        g[i][j][k] = v;
    }

    static int readDeep3(int[][][] g, int i, int j, int k) {
        return g[i][j][k];
    }

    static int[][][] mk3(int a, int b, int c) {
        int[][][] g = new int[a][b][c];
        g[0][0][0] = 1;
        return g;
    }

    static boolean[] flags(int n) {
        boolean[] f = new boolean[n];
        for (int i = 0; i < n; i++) {
            f[i] = (i & 1) == 0;
        }
        return f;
    }

    static void narrowStores(byte[] b, char[] c, short[] s, int v) {
        b[0] = (byte) v;
        c[0] = (char) (v + 1);
        s[0] = (short) (v * 3);
    }

    static int narrowReads(byte[] b, char[] c, short[] s) {
        return b[0] + c[0] + s[0];
    }

    static int[] rowOfFresh(int n) {
        int[][] m = new int[2][n];
        m[1][0] = 4;
        return m[1];
    }

    static int find(int[] a, int x) {
        for (int i = 0; i < a.length; i++) {
            if (a[i] == x) {
                return i;
            }
            a[i] = -1;
        }
        return -1;
    }

    static void earlyVoid(int[] a, int stop) {
        for (int i = 0; i < a.length; i++) {
            if (i == stop) {
                return;
            }
            a[i] = i;
        }
        a[0] = 99;
    }

    static int helper(int x) {
        return x * 2 + 1;
    }

    static void callsInLoop(int[] a) {
        for (int i = 0; i < a.length; i++) {
            a[i] = helper(i);
        }
    }

    static long sumLong(long[] a) {
        long s = 0;
        for (int i = 0; i < a.length; i++) {
            s += a[i];
        }
        return s;
    }

    static void switchWrite(int[] a, int k) {
        switch (k) {
            case 0: a[0] = 1; break;
            case 1: a[1] = 2;
            case 2: a[2] = 3; break;
            default: a[0] = -1;
        }
    }

    static int twoParamsWrite(int[] a, int[] b, int i) {
        a[i] = b[i] + 1;
        b[i] = a[i] * 2;
        return a[i] + b[i];
    }

    static int swapRows(int[][] m, int i, int j) {
        int[] t = m[i];
        m[i] = m[j];
        m[j] = t;
        return m.length;
    }

    static int lenOfFresh(int n) {
        int[] a = new int[n];
        int[][] m = new int[n][];
        return a.length;
    }

    static int nestedLoops(int[][] m) {
        int s = 0;
        for (int i = 0; i < m.length; i++) {
            for (int j = 0; j < m[i].length; j++) {
                s += m[i][j];
                m[i][j] = s;
            }
        }
        return s;
    }

    static void fillNested(int[][] m, int v) {
        for (int i = 0; i < m.length; i++) {
            int[] r = m[i];
            for (int j = 0; j < r.length; j++) {
                r[j] = v + i + j;
            }
        }
    }

    static int[] copyOfFresh(int[] a) {
        int[] r = new int[a.length];
        for (int i = 0; i < a.length; i++) {
            r[i] = a[i];
        }
        return r;
    }

    static int ternaryIndex(int[] a, int i) {
        return a[i < 0 ? 0 : i];
    }

    static void compound(int[] a, int i, int v) {
        a[i] += v;
        a[i] <<= 1;
        a[i]++;
    }

    static int boolArr(boolean[] f, int i) {
        f[i] = !f[i];
        return f[i] ? 1 : 0;
    }
}
