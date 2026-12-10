package k;

/** A value class whose constructor writes the field of another parameter, and a caller that reads it after the construction. */
public final class Pt {
    final int x;
    public Pt(Wrap w, int v) { w.n = v; this.x = v; }
    public static int use(Wrap w, int v) { Pt p = new Pt(w, v); return w.n * 100 + p.x; }
}
