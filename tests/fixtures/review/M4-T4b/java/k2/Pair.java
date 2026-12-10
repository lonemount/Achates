package k2;

/** Constructors that write declared parameters (docs/ownership.md section 8), and static callers that read them after the construction. */
public final class Pair {
    int a;
    public Pair(int[] arr, Box box, int n) { arr[0] = n; box.v = n + 1; this.a = n + 2; }
    public Pair(Box box, int[] arr) { this(arr, box, 5); box.v = box.v + 10; }
    public Pair(Box box, int n, int m) { for (int i = 0; i < n; i++) { box.v = box.v + m; } this.a = box.v; }
    public Pair(Box box, boolean f) { if (f) { box.v = 1; } this.a = 3; }
    public Pair(int[] arr, Box box) { for (int i = 0; i < arr.length; i++) { if (arr[i] < 0) { box.v = i; return; } arr[i] = arr[i] + 1; } this.a = arr.length; }
    public Pair(Box box) { int t = box.v; box.v = t * 2; this.a = t; }
    public static int early(int[] x, Box b) { Pair p = new Pair(x, b); return p.a * 100 + b.v + x.length; }
    public static int outl(Box b) { Pair p = new Pair(b); return p.a + b.v; }
    public static int viaDeep(Deep d) { Pair p = new Pair(d.m[1], d.h.b, 2); return p.a + d.h.b.v + d.m[1][0]; }
    public static int viaPaths(Holder h) { Pair p = new Pair(h.xs, h.b, 7); return p.a + h.b.v + h.xs[0]; }
    public static int viaRows(int[][] m, Box b) { Pair p = new Pair(m[1], b, 3); return m[1][0] + b.v + p.a; }
    public static int chain(Box b, int[] x) { Pair p = new Pair(b, x); return b.v + x[0] + p.a; }
    public static int dropped(Box b, int[] x) { new Pair(x, b, 9); return b.v + x[0]; }
    public static int loop(Box b, int n) { Pair p = new Pair(b, n, 4); return p.a + b.v; }
    public static int join(Box b, boolean f) { Pair p = new Pair(b, f); return b.v * 100 + p.a; }
}
