package achates.emit;

/** Static methods that tools/Review15a.java calls through ArrayHarness.jvm: every primitive and array type, writes, nulls and throws. */
final class Review15aSubjects {
    private Review15aSubjects() {}

    static int sum(int[] a) {
        int s = 0;
        for (int x : a) {
            s += x;
        }
        return s;
    }

    static void fill(long[][] g, long v) {
        for (long[] row : g) {
            for (int i = 0; i < row.length; i++) {
                row[i] = v + i;
            }
        }
    }

    static char[] rev(char[] a) {
        char[] out = new char[a.length];
        for (int i = 0; i < a.length; i++) {
            out[i] = a[a.length - 1 - i];
        }
        return out;
    }

    static byte at(byte[] a, int i) {
        return a[i & 3];
    }

    static boolean flip(boolean[] a) {
        boolean old = a[0];
        a[0] = !old;
        return old;
    }

    static short neg(short s) {
        return (short) -s;
    }

    static int[][] grid(byte n) {
        int[][] g = new int[n & 0x83][];
        for (int i = 0; i < g.length; i += 2) {
            g[i] = new int[] {i, -i};
        }
        return g;
    }

    static long div(long a, long b) {
        return a / b;
    }

    static void swap(int[] a, int[] b) {
        int t = a[0];
        a[0] = b[0];
        b[0] = t;
    }

    static long[] widen(short[] s, char[] c) {
        long[] out = new long[s.length + c.length];
        for (int i = 0; i < s.length; i++) {
            out[i] = s[i];
            s[i] = (short) (s[i] * 3);
        }
        for (int i = 0; i < c.length; i++) {
            out[s.length + i] = c[i];
            c[i] = (char) (c[i] + 1);
        }
        return out;
    }

    static int rows(boolean[][][] z) {
        int n = 0;
        for (int i = 0; i < z.length; i++) {
            if (z[i] == null) {
                z[i] = new boolean[][] {{true}};
                n++;
            } else if (z[i].length > 0 && z[i][0] != null && z[i][0].length > 0) {
                z[i][0][0] = !z[i][0][0];
            }
        }
        return n;
    }

    /** An object class, for the checks that the harness refuses objects. */
    static final class Box {
        int x;
    }

    static Box box(int x) {
        Box b = new Box();
        b.x = x;
        return b;
    }

    static int boxX(Box b) {
        return b.x;
    }

    static void touch(Box b, int[] a) {
        b.x++;
    }
}
