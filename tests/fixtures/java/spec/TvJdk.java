// achates-fixture
// source: jvm-spec
// feature: TvJdk
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-jdk-rows, tricky:jdk-model
// method: arraycopyI
// method: arraycopyJ
// method: arraycopyB
// method: arraycopyS
// method: arraycopyC
// method: arraycopyZ
// method: absI
// method: absJ
// method: minI
// method: maxI
// method: minJ
// method: maxJ
// method: nlzI
// method: ntzI
// method: bitCountI
// method: rotlI
// method: rotrI
// method: nlzJ
// method: ntzJ
// method: bitCountJ
// method: rotlJ
// method: rotrJ
// method: fillAllI
// method: copyOfI
// bound: n in -3..40
// method: copyOfAtI
// bound: n in -3..40
// method: fillAllJ
// method: copyOfJ
// bound: n in -3..40
// method: copyOfAtJ
// bound: n in -3..40
// method: fillAllB
// method: copyOfB
// bound: n in -3..40
// method: copyOfAtB
// bound: n in -3..40
// method: fillAllS
// method: copyOfS
// bound: n in -3..40
// method: copyOfAtS
// bound: n in -3..40
// method: fillAllC
// method: copyOfC
// bound: n in -3..40
// method: copyOfAtC
// bound: n in -3..40
// method: fillAllZ
// method: copyOfZ
// bound: n in -3..40
// method: copyOfAtZ
// bound: n in -3..40
// method: fillRangeI
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([IIII)V
// evidence: none
// method: fillRangeJ
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([JIIJ)V
// evidence: none
// method: fillRangeB
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([BIIB)V
// evidence: none
// method: fillRangeS
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([SIIS)V
// evidence: none
// method: fillRangeC
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([CIIC)V
// evidence: none
// method: fillRangeZ
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([ZIIZ)V
// evidence: none

package spec;

// Translation validation (M12-F1): every admitted row of the JDK table of docs/ir-spec.md 7.2 (E1, E3), at the edge values the differential run generates:
// System.arraycopy on each array type (overlapping, out of range, a negative count), Math.abs, min and max on int and long, the bit counts and
// rotations of Integer and Long (a rotation count above the width), and Arrays.fill (whole array) and Arrays.copyOf for each of the six
// element types (a length above and below the array's). `copyOfAt*` reads the first element of the copy, which is 0 or `false` past the old length.
// The six range forms of Arrays.fill are blocked by E3 (`rangeCheck` throws an exception that has no model): REJECT UNKNOWN_EXTERNAL, one part each.
public final class TvJdk {
    static void arraycopyI(int[] s, int sp, int[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
    static void arraycopyJ(long[] s, int sp, long[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
    static void arraycopyB(byte[] s, int sp, byte[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
    static void arraycopyS(short[] s, int sp, short[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
    static void arraycopyC(char[] s, int sp, char[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
    static void arraycopyZ(boolean[] s, int sp, boolean[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
    static int absI(int x) { return Math.abs(x); }
    static long absJ(long x) { return Math.abs(x); }
    static int minI(int a, int b) { return Math.min(a, b); }
    static int maxI(int a, int b) { return Math.max(a, b); }
    static long minJ(long a, long b) { return Math.min(a, b); }
    static long maxJ(long a, long b) { return Math.max(a, b); }
    static int nlzI(int x) { return Integer.numberOfLeadingZeros(x); }
    static int ntzI(int x) { return Integer.numberOfTrailingZeros(x); }
    static int bitCountI(int x) { return Integer.bitCount(x); }
    static int rotlI(int x, int d) { return Integer.rotateLeft(x, d); }
    static int rotrI(int x, int d) { return Integer.rotateRight(x, d); }
    static int nlzJ(long x) { return Long.numberOfLeadingZeros(x); }
    static int ntzJ(long x) { return Long.numberOfTrailingZeros(x); }
    static int bitCountJ(long x) { return Long.bitCount(x); }
    static long rotlJ(long x, int d) { return Long.rotateLeft(x, d); }
    static long rotrJ(long x, int d) { return Long.rotateRight(x, d); }
    static void fillAllI(int[] a, int v) { java.util.Arrays.fill(a, v); }
    static void fillRangeI(int[] a, int from, int to, int v) { java.util.Arrays.fill(a, from, to, v); }
    static int copyOfI(int[] a, int n) { int[] r = java.util.Arrays.copyOf(a, n); return r.length; }
    static int copyOfAtI(int[] a, int n) { int[] r = java.util.Arrays.copyOf(a, n); return r[0]; }
    static void fillAllJ(long[] a, long v) { java.util.Arrays.fill(a, v); }
    static void fillRangeJ(long[] a, int from, int to, long v) { java.util.Arrays.fill(a, from, to, v); }
    static int copyOfJ(long[] a, int n) { long[] r = java.util.Arrays.copyOf(a, n); return r.length; }
    static long copyOfAtJ(long[] a, int n) { long[] r = java.util.Arrays.copyOf(a, n); return r[0]; }
    static void fillAllB(byte[] a, byte v) { java.util.Arrays.fill(a, v); }
    static void fillRangeB(byte[] a, int from, int to, byte v) { java.util.Arrays.fill(a, from, to, v); }
    static int copyOfB(byte[] a, int n) { byte[] r = java.util.Arrays.copyOf(a, n); return r.length; }
    static byte copyOfAtB(byte[] a, int n) { byte[] r = java.util.Arrays.copyOf(a, n); return r[0]; }
    static void fillAllS(short[] a, short v) { java.util.Arrays.fill(a, v); }
    static void fillRangeS(short[] a, int from, int to, short v) { java.util.Arrays.fill(a, from, to, v); }
    static int copyOfS(short[] a, int n) { short[] r = java.util.Arrays.copyOf(a, n); return r.length; }
    static short copyOfAtS(short[] a, int n) { short[] r = java.util.Arrays.copyOf(a, n); return r[0]; }
    static void fillAllC(char[] a, char v) { java.util.Arrays.fill(a, v); }
    static void fillRangeC(char[] a, int from, int to, char v) { java.util.Arrays.fill(a, from, to, v); }
    static int copyOfC(char[] a, int n) { char[] r = java.util.Arrays.copyOf(a, n); return r.length; }
    static char copyOfAtC(char[] a, int n) { char[] r = java.util.Arrays.copyOf(a, n); return r[0]; }
    static void fillAllZ(boolean[] a, boolean v) { java.util.Arrays.fill(a, v); }
    static void fillRangeZ(boolean[] a, int from, int to, boolean v) { java.util.Arrays.fill(a, from, to, v); }
    static int copyOfZ(boolean[] a, int n) { boolean[] r = java.util.Arrays.copyOf(a, n); return r.length; }
    static boolean copyOfAtZ(boolean[] a, int n) { boolean[] r = java.util.Arrays.copyOf(a, n); return r[0]; }
}
