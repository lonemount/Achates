package c;

/** The deep part's receiver: a constructor, a reader and a writer of one final class. */
public final class K {
  public int x;
  public int[] w;

  public K(int x) {
    this.x = x;
    this.w = new int[2];
  }

  public int get() { return x; }

  public void bump() { x = x + 1; }
}
