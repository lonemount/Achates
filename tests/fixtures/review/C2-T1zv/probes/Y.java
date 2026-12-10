package t;

// Round 3: an array local named like the package (`t`, spelled `t_`) that the loop reads or stores through and does
// not assign. The model passes it as a handle the loop keeps, which the walk does not look up by name: every method
// here closes on main's walk too, round 4's. (An array local that the loop assigns is finding F4, probes/X.java.)
public final class Y {
    // read
    static int y1(int[] t) { int s = 0; for (int i = 0; i < t.length; i++) { s += t[i]; } return s; }
    // stored into
    static void y2(int[] t) { for (int i = 0; i < t.length; i++) { t[i] = i; } }
    // a fresh array
    static int[] y3(int n) { int[] t = new int[n]; for (int i = 0; i < n; i++) { t[i] = i * 2; } return t; }
    // its rows read
    static int y4(int[][] t) { int s = 0; for (int i = 0; i < t.length; i++) { int[] r = t[i]; for (int j = 0; j < r.length; j++) { s += r[j]; } } return s; }
    // a row named `t`
    static int y5(int[][] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { int[] t = xs[i]; for (int j = 0; j < t.length; j++) { s += t[j]; } } return s; }
    // the destination of a copy
    static void y6(int[] xs, int[] t) { for (int i = 0; i < xs.length && i < t.length; i++) { t[i] = xs[i]; } }
    // its rows stored into
    static void y7(int[][] t, int v) { for (int i = 0; i < t.length; i++) { int[] r = t[i]; for (int j = 0; j < r.length; j++) { r[j] = v; } } }
}
