package w;

/**
 * The deep part's document since C2-T1n: src/w's four methods and, for the plants that put a record below or above another,
 * the classes those plants need, each named by a method of its own (a record no method reaches is no valid document, V-CLS-2,
 * and the library's preparation lines are written for the document's own class list). As written every class here is a
 * plain class, a leaf class, a variant or a node, and every method is accepted.
 */
public final class M {
  public static int onlyFinal(Fin f) { return f.x; }
  public static int viaField(H h) { return h.k; }
  public static int variantOnly(V1 v) { return v.a; }
  public static int nodeParam(N n) { return n == null ? 0 : 1; }
  public static int leafParam(Leaf l) { return l.v; }
  public static int sinkBase(Base b) { return b == null ? 0 : 1; }
  public static int sinkSub(Sub s) { return s == null ? 0 : 1; }
  public static int sinkV3(V3 v) { return v == null ? 0 : 1; }
  public static int sinkUnknown(other.Unknown u) { return u == null ? 0 : 1; }
}
