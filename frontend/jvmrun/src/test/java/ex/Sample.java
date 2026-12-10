package ex;

/** Classes the jvm-run tests run: compiled with the tests, found through their code source. */
public final class Sample {
  private Sample() {}

  public static int add(int a, int b) {
    return a + b;
  }

  public static int q(int a, int b) {
    return a / b;
  }

  public static long mul(long a, long b) {
    return a * b;
  }

  public static boolean lt(int a, int b) {
    return a < b;
  }

  public static boolean not(boolean a) {
    return !a;
  }

  public static void nothing(int a) {}

  public static int spin(int a) {
    while (a != -1) {
      a = a ^ 1 ^ 1;
    }
    return a;
  }

  /** Runs forever for a positive argument, returns at once otherwise. */
  public static int maybeSpin(int a) {
    if (a > 0) {
      return spin(a);
    }
    return a;
  }

  public static int recurse(int a) {
    return recurse(a + 1) + 1;
  }

  public static int boom(int a) {
    throw new Custom();
  }

  public static int chatty(int a) {
    System.out.println("not a protocol line");
    System.err.println("nor this");
    return a;
  }

  public int instance(int a) {
    return a;
  }

  /** An exception class that the format cannot spell (a non-ASCII name). */
  public static int weird(int a) {
    throw new Wéird();
  }

  public static final class Custom extends RuntimeException {
    private static final long serialVersionUID = 1L;
  }

  public static final class Wéird extends RuntimeException {
    private static final long serialVersionUID = 1L;
  }

  // ---- arrays and narrow types (M3-T16a) ----

  public static byte addB(byte a, byte b) {
    return (byte) (a + b);
  }

  public static short negS(short a) {
    return (short) -a;
  }

  public static char nextC(char a) {
    return (char) (a + 1);
  }

  public static int sum(int[] a) {
    int s = 0;
    for (int x : a) {
      s += x;
    }
    return s;
  }

  public static int first(int[] a) {
    return a[0];
  }

  /** Writes the array it is given. */
  public static void fill(int[] a, int v) {
    for (int k = 0; k < a.length; k++) {
      a[k] = v;
    }
  }

  public static long[] widen(int[] a) {
    long[] r = new long[a.length];
    for (int k = 0; k < a.length; k++) {
      r[k] = a[k];
    }
    return r;
  }

  public static int[] nothingAtAll() {
    return null;
  }

  public static boolean[] flags(int n) {
    boolean[] r = new boolean[n];
    for (int k = 0; k < n; k++) {
      r[k] = k % 2 == 0;
    }
    return r;
  }

  public static byte[] bytes(int n) {
    byte[] r = new byte[n];
    for (int k = 0; k < n; k++) {
      r[k] = (byte) (k * 100);
    }
    return r;
  }

  public static char[] chars(int a) {
    return new char[] {(char) a, (char) (a + 1)};
  }

  public static short[] shorts(short a) {
    return new short[] {a, (short) (a * 2)};
  }

  /** Writes a row and the array of rows, returns a number. */
  public static int rows(int[][] m, long[] w) {
    if (m.length > 0 && m[0] != null && m[0].length > 0) {
      m[0][0] = 99;
    }
    w[0] = 7;
    return m.length;
  }

  /** The rows of a grid: a null row stays null. */
  public static int[][] grid(int n) {
    int[][] g = new int[n][];
    for (int k = 0; k < n; k += 2) {
      g[k] = new int[k];
    }
    return g;
  }

  /** 1 when the two arguments are the same object. */
  public static int same(int[] a, int[] b) {
    return a == b ? 1 : 0;
  }

  /** Writes both arguments and the first one twice, then returns. */
  public static void both(int[] a, long[] b) {
    a[0] = 1;
    b[0] = 2;
  }

  public static void throwsAfterWriting(int[] a) {
    a[0] = 5;
    throw new IllegalStateException();
  }
}
