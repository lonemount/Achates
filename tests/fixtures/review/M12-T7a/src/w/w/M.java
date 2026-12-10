package w;

/** The deep part's document: a final class, a final class with a field of a leaf class, a variant and a node. */
public final class M {
  public static int onlyFinal(Fin f) { return f.x; }
  public static int viaField(H h) { return h.k; }
  public static int variantOnly(V1 v) { return v.a; }
  public static int nodeParam(N n) { return n == null ? 0 : 1; }
}
