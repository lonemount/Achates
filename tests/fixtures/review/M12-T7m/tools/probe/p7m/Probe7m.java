package p7m;

/** The methods M12-T7m's review driver (tools/Wrk7m.java) runs in the real worker. A helper, not a judged fixture. */
public final class Probe7m {
  private Probe7m() {}

  public static int add(int a, int b) {
    return a + b;
  }

  /** Never returns for a positive argument. */
  public static int spin(int a) {
    while (a > 0) {
      a |= 1;
    }
    return a;
  }

  /** A reply of about 11 characters an element. */
  public static int[] big(int n) {
    int[] r = new int[n];
    for (int i = 0; i < n; i++) {
      r[i] = i * 31 - 1_000_000_007;
    }
    return r;
  }
}
