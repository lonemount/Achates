package review2;
// Round 2 of step 0: the same shapes under javac and ECJ, with no flag (KN4 reads no flag). No fixture marker.
public final class JGroups {
    public static int sum(int[] a) { int s = 0; for (int x : a) s += x; return s; }
    public int[] v;
    // Java fields are never nullable: the store of null stays NULLABLE_FIELD under KN5
    public int nullStore() { int[] t = v; if (t != null) { v = null; return t[0]; } return 0; }
    public static int prevTestFirst(int n) { int[] y = null; int acc = 0; for (int i = 0; i < n; i++) { if (y != null) acc += y[0]; int[] t = new int[1]; t[0] = i + 1; y = t; } return acc; }
    public static int condAlloc(int n) { int[] y = null; int acc = 0; for (int i = 0; i < n; i++) { if (i % 2 == 0) { int[] t = new int[1]; t[0] = i; y = t; } if (y != null) acc += y[0]; } return acc; }
    public static int staleAssign(int n) { int[] y = null; int acc = 0; for (int i = 0; i < n; i++) { int[] t = new int[1]; t[0] = i; if (i % 2 == 0) y = t; if (y != null) acc += y[0]; } return acc; }
    public static int twoLocals(int n) { int[] y = null, z = null; int acc = 0; for (int i = 0; i < n; i++) { if (z != null) acc += y[0]; int[] t = new int[1]; t[0] = i + 1; y = t; z = t; } return acc; }
    public static int reassign(int[] a, boolean c) { int[] p = c ? a : null; int[] b = p; p = null; if (b != null) return b.length + (p == null ? 0 : p.length); return -1; }
    public static int usual(int n) { int[] t = null; if (n > 0) t = new int[n]; return t == null ? 0 : t[0]; }
    public static int caller(int n) { return usual(n) + 1; }
}
