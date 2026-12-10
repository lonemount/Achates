package k;

/** The same through a loop: the constructor's loop writes the other parameter, and the constructor reads it after the loop. */
public final class Q {
    final int x;
    public Q(Wrap w, int n) { for (int i = 0; i < n; i++) { w.n = i; } this.x = w.n; }
    public static int q(Wrap w, int n) { Q t = new Q(w, n); return t.x; }
}
