package ex;

public final class DiffBox {
  public int x;
  public int[] data;
  public DiffBox() { data = new int[1]; }
  public DiffBox(int x) {
    if (x < 0) throw new IllegalArgumentException();
    this.x = x;
    data = new int[] {x};
  }
  public static DiffBox gen(int seed) {
    var out = new DiffBox();
    out.x = seed;
    out.data = new int[] {seed};
    return out;
  }
  public DiffBox bump(int n) {
    x += n;
    data[0] += n;
    var out = new DiffBox();
    out.x = x;
    out.data = data.clone();
    return out;
  }
}
