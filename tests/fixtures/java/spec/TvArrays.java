// achates-fixture
// source: jvm-spec
// feature: TvArrays
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-arrays, corner:tv-narrowing
// method: freshLen
// bound: n in -3..40
// method: zeroLen
// method: storeByte
// method: storeShort
// method: storeChar
// method: storeBool
// method: storeLong
// method: writeByte
// method: writeShort
// method: writeChar
// method: writeBool
// method: writeInt
// method: writeLong
// method: readBack
// method: twoDim
// bound: n in -2..12, m in -2..12
// method: zeroBelow
// bound: n in -2..40
// method: threeDim
// bound: a in -2..6, b in -2..6, c in -2..6
// method: rowLen
// method: sumRows
// method: nullLocal
// method: sum
// method: sumEmpty
// method: fill

package spec;

// Translation validation (M12-F1): arrays (docs/ir-spec.md 3.2, section 5 rule 8). Arrays of one and two dimensions, of length 0, multianewarray with
// a zero count below a dimension, element stores of each narrow type (Z, B, S, C keep the low bits), alen of a fresh array, the checks of an
// allocation (a negative count), and an array read through a null local.
public final class TvArrays {
    static int freshLen(int n) {
        int[] a = new int[n];
        return a.length;
    }
    static int zeroLen() {
        int[] a = new int[0];
        return a.length;
    }
    static int storeByte(int v) {
        byte[] a = new byte[2];
        a[0] = (byte) v;
        a[1] = (byte) (v >> 8);
        return a[0] * 1000 + a[1];
    }
    static int storeShort(int v) {
        short[] a = new short[1];
        a[0] = (short) v;
        return a[0];
    }
    static int storeChar(int v) {
        char[] a = new char[1];
        a[0] = (char) v;
        return a[0];
    }
    static int storeBool(int v) {
        boolean[] a = new boolean[2];
        a[1] = (v & 1) != 0;
        a[0] = a[1];
        return (a[0] ? 1 : 0) + (a[1] ? 2 : 0);
    }
    static long storeLong(long v) {
        long[] a = new long[3];
        a[2] = v;
        a[0] = v >> 32;
        return a[0] + a[2] + a[1];
    }
    static void writeByte(byte[] a, int i, int v) { a[i] = (byte) v; }
    static void writeShort(short[] a, int i, int v) { a[i] = (short) v; }
    static void writeChar(char[] a, int i, int v) { a[i] = (char) v; }
    static void writeBool(boolean[] a, int i, boolean v) { a[i] = v; }
    static void writeInt(int[] a, int i, int v) { a[i] = v; }
    static void writeLong(long[] a, int i, long v) { a[i] = v; }
    static int readBack(int[] a, int i) { return a[i]; }
    static int twoDim(int n, int m) {
        int[][] g = new int[n][m];
        int s = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < m; j++) {
                g[i][j] = i * 100 + j;
                s += g[i][j];
            }
        }
        return s + g.length;
    }
    static int zeroBelow(int n) {
        int[][] g = new int[n][0];
        return g.length;
    }
    static int threeDim(int a, int b, int c) {
        long[][][] g = new long[a][b][c];
        return g.length;
    }
    static int rowLen(int[][] g, int i) { return g[i].length; }
    static int sumRows(int[][] g) {
        int s = 0;
        for (int i = 0; i < g.length; i++) {
            s += g[i].length;
        }
        return s;
    }
    static int nullLocal(boolean z, int i) {
        int[] a = z ? null : new int[3];
        return a[i];
    }
    static int sum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int sumEmpty() { return sum(new int[0]); }
    static int fill(int n) {
        int[] a = new int[n & 15];
        for (int i = 0; i < a.length; i++) { a[i] = i * i; }
        return sum(a);
    }
}
