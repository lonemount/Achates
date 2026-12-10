package adv;

public class Adv2 {
    static byte firstByte(byte[] a) {
        return a[0];
    }

    static char charAt(char[] a, int i) {
        return a[i];
    }

    static short sumShort(short[] a) {
        short s = 0;
        for (int i = 0; i < a.length; i++) {
            s += a[i];
        }
        return s;
    }

    static boolean[] negate(boolean[] a) {
        boolean[] r = new boolean[a.length];
        for (int i = 0; i < a.length; i++) {
            r[i] = !a[i];
        }
        return r;
    }

    static void bytes2d(byte[][] m, int i, int j, int v) {
        m[i][j] = (byte) v;
        m[i][0] += 3;
    }

    static int divPath(int[][] m, int i, int d, int j) {
        int[] t = m[i / d];
        t[j] = 7;
        t[0] += 1;
        return t[j] + m[0][0];
    }

    static void twoReturnsNested(int[] a, int[] b, int k) {
        for (int i = 0; i < a.length; i++) {
            for (int j = 0; j < b.length; j++) {
                if (i + j == k) {
                    a[i] = j;
                    return;
                }
                b[j] = i;
            }
            a[i] = -1;
        }
        b[0] = 42;
    }

    static int lenAfterReassign(int[] a, int[] b, boolean c) {
        int[] t = a;
        if (c) {
            t = b;
        }
        return t.length;
    }

    static int labeled(int[][] m) {
        int s = 0;
        outer:
        for (int i = 0; i < m.length; i++) {
            for (int j = 0; j < m[i].length; j++) {
                if (m[i][j] < 0) {
                    continue outer;
                }
                if (m[i][j] == 99) {
                    break outer;
                }
                s += m[i][j];
                m[i][j] = 0;
            }
        }
        return s;
    }

    static int[][] copy2(int[][] m) {
        int[][] r = new int[m.length][];
        return r.length == 0 ? r : r;
    }

    static int[] iota(int n) {
        int[] r = new int[n];
        for (int i = 0; i < n; i++) {
            r[i] = i * i;
        }
        return r;
    }

    static long[][] pascal(int n) {
        long[][] p = new long[n][n];
        for (int i = 0; i < n; i++) {
            p[i][0] = 1;
            for (int j = 1; j <= i; j++) {
                p[i][j] = p[i - 1][j - 1] + (j < i ? p[i - 1][j] : 0);
            }
        }
        return p;
    }

    static int movesInLoop(int[][] m, int n) {
        for (int i = 0; i < m.length; i++) {
            int[] r = new int[n];
            r[0] = i;
            m[i] = r;
        }
        return m.length;
    }

    static int switchOnElem(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) {
            switch (a[i]) {
                case 0: s += 1; break;
                case 1: a[i] = 5; s += 2; break;
                case 2: s += a[i]; continue;
                default: s -= 1;
            }
            a[i]++;
        }
        return s;
    }

    static void fourParams(int[] a, int[] b, long[] c, boolean[] d, int i) {
        a[i] = b[i];
        c[i] = a[i];
        d[i] = c[i] > 0;
    }

    static int sameArrayTwice(int[] a, int i, int j) {
        a[i] = 1;
        a[j] = 2;
        return a[i] + a[j];
    }

    static char[] chars(int n) {
        char[] c = new char[n];
        for (int i = 0; i < n; i++) {
            c[i] = (char) (i * 7000 + 65000);
        }
        return c;
    }

    static int narrowIndex(int[] a, byte b, short s, char c) {
        return a[b] + a[s] + a[c];
    }

    static void nullLocal(int[] a, boolean c) {
        int[] t = null;
        if (c) {
            t = a;
        }
        if (t != null) {
            t[0] = 9;
        }
    }

    static int arrayLenInIndex(int[][] m, int[] r) {
        int[] t = m[r.length & 1];
        t[0] = 5;
        return t[0];
    }
}
