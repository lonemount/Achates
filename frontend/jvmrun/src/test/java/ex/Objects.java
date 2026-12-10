package ex;

/** Builder-owned JVM programs; these are module tests, not verdict fixtures. */
public class Objects {
  public static Box saved;
  public static final class Box {
    public int x;
    public int[] data;
    public Box() { data = new int[1]; }
    public Box(int x) { this.x = x; data = new int[] {x}; }
    public int bump(int n) { x += n; data[0] += n; return x; }
    public int fail(int n) { x = n; throw new IllegalArgumentException(); }
    public static Box gen(int seed) { return new Box(seed); }
  }
  // A mutable non-final leaf is tracked with the same monitor as a final class.
  public static class Leaf {
    public int x;
    public Leaf() {}
    public int bump(int n) { x += n; return x; }
  }
  public record Value(int x) {
    public static Value gen(int seed) { return new Value(seed); }
    public int read() { return x; }
  }
  public static final class Pair {
    public Value left, right;
    public Pair() {}
    public static Pair gen(int seed) { var p = new Pair(); p.left = p.right = new Value(seed); return p; }
  }
  public static Box identity(Box box) { return box; }
  public static void leak(Box box) { saved = box; }
  public static int read(Box box) { return box.x; }
  public static void join(Box a, Box b) { a.data = b.data; }
  public static Value valueIdentity(Value value) { return value; }
  public static final class Shared {
    public int x;
    private static final Shared cached = new Shared();
    public static Shared gen(int seed) { return cached; }
  }
}
