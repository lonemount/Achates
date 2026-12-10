package p;
/** An error text over the frame bound (64 MiB): the worker's own writer cannot frame it. */
public class E4 {
  static { if (Boolean.TRUE) throw new AssertionError("x".repeat(65 * 1024 * 1024) + "\n1 44\n"); }
  public static int g(int x) { return x + 1; }
}
