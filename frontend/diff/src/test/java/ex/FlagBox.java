package ex;

/** Module-test input, independent of the verdict fixtures. */
public final class FlagBox {
  public int x;
  public int[] optional;
  public FlagBox() {}
  public static void touch(FlagBox box) { if (box != null) box.x++; }
}
