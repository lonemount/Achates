// Reviewer probe of review/M6-T1e, round 1 (no fixture marker): KN4's copy groups, the two null refinements, the universal write and
// event 3 under javac, on the flagless documents that every Java method gives (docs/ownership.md sections 4, 5 and 5.0). Each method's
// verdict, reads and writes are derived from the text in README.md ("Tried, no finding") and pinned in expected/verdicts.txt;
// `run.sh --deep` runs every accepted one against the JVM under the heap-shape monitor (tools/inputs.tsv).
package review;

public class Kn4a {
    public static final class Box {
        int[] w;
        Box() { w = new int[2]; }
    }

    public static final class Two {
        int[] a;
        int[] b;
        Two() { a = new int[1]; b = new int[1]; }
    }

    public static int copyTest(int[] a, boolean c) {
        int[] x = c ? a : null;
        int[] y = x;
        if (y != null) {
            y[0] = 7;
            return x[0];
        }
        return -1;
    }

    public static int heldSlot(int[][] m, boolean c) {
        int[] r = m[0];
        int[] x = c ? m[0] : null;
        if (x != null) {
            x[0] = 9;
            return r[0];
        }
        return r.length;
    }

    public static int loopAlloc(int n) {
        int[] prev = null;
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (prev != null) {
                s += prev[0];
            }
            prev = new int[] {i + 1};
        }
        return s;
    }

    public static int twoRuns(int n) {
        int[] a = null;
        int[] b = null;
        for (int i = 0; i < n; i++) {
            b = a;
            a = new int[] {i + 1};
        }
        if (b != null) {
            return b[0];
        }
        return -1;
    }

    public static int writeOther(int[] a, boolean c) {
        int[] x = c ? a : null;
        if (x != null) {
            a[0] = 3;
            return x[0];
        }
        return 0;
    }

    public static int fieldStale(Box b, boolean c) {
        int[] x = c ? b.w : null;
        if (x != null) {
            b.w = new int[] {5};
            return x[0];
        }
        return 0;
    }

    public static int otherField(Two t, boolean c) {
        int[] x = c ? t.a : null;
        if (x != null) {
            t.b = new int[] {4};
            int[] y = t.a;
            return x[0] + y[0] + t.b[0];
        }
        return 0;
    }

    public static int indexStale(int[][] m, int i, boolean c) {
        int[] x = c ? m[i] : null;
        if (x != null) {
            i = 0;
            return x[0] + i;
        }
        return 0;
    }

    public static int leaveGroup(int[] a, int[] b, boolean c) {
        int[] x = c ? a : null;
        int[] y = x;
        if (x != null) {
            x = b;
        }
        if (y != null) {
            return y[0] + (x == null ? 0 : 1);
        }
        return -1;
    }

    public static int reread(int[][] m, int n) {
        int s = 0;
        int[] x = m[0];
        for (int i = 0; i < n; i++) {
            if (x != null) {
                s += x[0];
            }
            x = (i % 2 == 0) ? null : m[0];
        }
        return s;
    }

    public static int sameNull(int[] a, boolean c) {
        int[] x;
        int[] y;
        if (c) {
            x = a;
            y = x;
        } else {
            x = null;
            y = x;
        }
        if (x != null) {
            y[0] = 11;
            return a[0];
        }
        return 0;
    }

    public static int swapRef(int[][] m, boolean c) {
        int[] x = c ? m[0] : null;
        if (x != null) {
            int[] t = m[1];
            m[1] = m[0];
            return x[0] + t[0];
        }
        return 0;
    }
}
