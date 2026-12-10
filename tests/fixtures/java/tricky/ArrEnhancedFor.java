// achates-fixture
// source: tricky-source
// feature: ArrEnhancedFor
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:enhanced-for, pitfall:signed-bytes

package tricky;

// `for (T x : a)` over an array is, for the compiler, a copy of the reference, the length read once, and an index loop whose
// variable is loaded from the array at the top of each pass (JLS 14.14.2). Three consequences are the point: the variable is a
// copy, so `x = x + 1` or `x++` in the body writes nothing to the array (`noWrite`); a `byte` variable is the sign-extended
// element (`sumBytes` against `sumUnsignedBytes`); and over an `int[][]` the loop variable is a row, read from the outer array
// by index and used while the outer index is not assigned (`sumRows`, `zeroFirst`). `break` and `continue` leave the loop
// the way they do in any loop. Elements are never null (the assumption `nonnull`), so no pass throws; `zeroFirst` throws
// ArrayIndexOutOfBoundsException on an empty row.
public final class ArrEnhancedFor {
    static int sum(int[] a) { int s = 0; for (int x : a) { s += x; } return s; }
    static long sumLong(long[] a) { long s = 0; for (long x : a) { s += x; } return s; }
    static int sumBytes(byte[] a) { int s = 0; for (byte b : a) { s += b; } return s; }
    static int sumUnsignedBytes(byte[] a) { int s = 0; for (byte b : a) { s += b & 0xff; } return s; }
    static int sumChars(char[] a) { int s = 0; for (char c : a) { s += c; } return s; }
    static int sumShorts(short[] a) { int s = 0; for (short v : a) { s += v; } return s; }
    static int countTrue(boolean[] a) { int n = 0; for (boolean b : a) { if (b) { n++; } } return n; }
    static int max(int[] a) { int m = Integer.MIN_VALUE; for (int x : a) { if (x > m) { m = x; } } return m; }
    static int firstNegative(int[] a) { int i = 0; for (int x : a) { if (x < 0) { return i; } i++; } return -1; }
    static int sumUntil(int[] a, int stop) { int s = 0; for (int x : a) { if (x == stop) { break; } s += x; } return s; }
    static int sumNonNegative(int[] a) { int s = 0; for (int x : a) { if (x < 0) { continue; } s += x; } return s; }
    static void noWrite(int[] a) { for (int x : a) { x = x + 1; x++; } }
    static int dot(int[] a, int[] b) { int s = 0; for (int x : a) { for (int y : b) { s += x * y; } } return s; }
    static int sumRows(int[][] m) { int s = 0; for (int[] row : m) { for (int x : row) { s += x; } } return s; }
    static int countEmptyRows(int[][] m) { int n = 0; for (int[] row : m) { if (row.length == 0) { n++; } } return n; }
    static void zeroFirst(int[][] m) { for (int[] row : m) { row[0] = 0; } }
}
