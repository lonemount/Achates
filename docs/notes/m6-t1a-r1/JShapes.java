package rd;
public final class JShapes {
    static int sum(int[] a) { int s = 0; for (int x : a) s += x; return s; }
    static int localTest(int n) { int[] t = null; if (n > 0) t = new int[n]; return t == null ? 0 : t[0]; }
    static int copyTest(int n) { int[] t = null; if (n > 0) t = new int[n]; int[] u = t; if (t != null) return sum(u); return 0; }
    static int ternTest(int[] a, boolean c) { int[] t = c ? a : null; if (t != null) return t.length; return -1; }
    static int prev(int n) { int[] y = null; int acc = 0; for (int i = 0; i < n; i++) { int[] t = new int[1]; if (y != null) acc += y[0]; t[0] = i + 1; y = t; } return acc; }
}
