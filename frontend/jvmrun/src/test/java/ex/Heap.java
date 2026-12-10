package ex;

/**
 * Programs for the heap-shape monitor's tests, one for each way a call can leave the heap in a shape the model does not describe (PLAN §9.2). The
 * statics are the monitor's statics: it reads the declared static fields of this class.
 */
public final class Heap {
  private Heap() {}

  public static int[] table = {1, 2, 3};
  public static int[][] grid;
  public static int[] leaked;

  // What the model describes
  public static int sum(int[] a) {
    int s = 0;
    for (int x : a) {
      s += x;
    }
    return s;
  }

  public static void fill(int[] a) {
    for (int k = 0; k < a.length; k++) {
      a[k] = k;
    }
  }

  public static int[] fresh(int n) {
    return new int[n];
  }

  public static int[][] copyRows(int[][] a) {
    int[][] r = new int[a.length][];
    for (int k = 0; k < a.length; k++) {
      r[k] = a[k].clone();
    }
    return r;
  }

  public static void copyRowInto(int[][] a, int[][] b) {
    a[0] = b[0].clone();
  }

  public static void writeRow(int[][] a) {
    a[0][0] = 7;
  }

  public static int nullable(int[] a) {
    return a == null ? -1 : a.length;
  }

  // Rule 1: forest
  public static void aliasRows(int[][] a, int[][] b) {
    a[0] = b[0];
  }

  public static void sameRowTwice(int[][] a) {
    a[1] = a[0];
  }

  public static int[][] sameRowTwiceResult(int n) {
    int[] row = new int[n];
    return new int[][] {row, row};
  }

  public static int[] identity(int[] a) {
    return a;
  }

  public static int[] row(int[][] a) {
    return a[0];
  }

  public static void aliasThenThrow(int[][] a, int[][] b) {
    a[0] = b[0];
    throw new IllegalStateException();
  }

  // Rule 2: statics
  public static void stash(int[] a) {
    leaked = a;
  }

  public static void stashRow(int[][] a) {
    leaked = a[0];
  }

  public static void stashThenReplaceRow(int[][] a) {
    leaked = a[0];
    a[0] = new int[1];
  }

  public static int[] leakResult(int n) {
    int[] r = new int[n];
    leaked = r;
    return r;
  }

  public static void restructureStatics(int[] a) {
    grid = new int[][] {table};
  }

  // Rule 3: the result is fresh
  public static int[] theTable() {
    return table;
  }

  public static int[] rowOfTheGrid() {
    return grid[0];
  }

  public static void setGrid(int[][] g) {
    grid = g;
  }

  public static int[] cloneOf(int[] a) {
    return a.clone();
  }

  // Rule 4: unwritten parameters
  public static int bump(int[] a) {
    a[0]++;
    return a[0];
  }

  public static int bumpDeep(int[][] a) {
    a[1][0]++;
    return 0;
  }

  public static int regrow(int[][] a) {
    a[0] = new int[a[0].length];
    return 0;
  }

  public static int dropRows(int[][] a) {
    a[0] = null;
    return 0;
  }
}
